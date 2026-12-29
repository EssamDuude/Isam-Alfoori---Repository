use support_ticket_system;

SET IDENTITY_INSERT dbo.role ON;
INSERT dbo.role (role_id, role_name, description) VALUES
    (1,'Admin','System administrator'),
    (2,'Agent','Support agent'),
    (3,'Customer','Customer / requester');
SET IDENTITY_INSERT dbo.role OFF;

SET IDENTITY_INSERT dbo.users ON;
INSERT dbo.users (user_id, role_id, first_name, last_name, email, password_hash) VALUES
    (1,2,'Ana','Reyes', 'ana@support.local', 'hash'),
    (2,2,'Ben','Carter','ben@support.local', 'hash'),
    (3,3,'Cara','Diaz', 'cara@support.local','hash'),
    (4,3,'Dan','Wells', 'dan@support.local', 'hash');
SET IDENTITY_INSERT dbo.users OFF;

SET IDENTITY_INSERT dbo.customer_profile ON;
INSERT dbo.customer_profile (profile_id, user_id, company_name, country) VALUES
    (10,3,'Acme','Oman'),
    (11,4,'Globex','UAE');
SET IDENTITY_INSERT dbo.customer_profile OFF;


SET IDENTITY_INSERT dbo.ticket_category ON;
INSERT dbo.ticket_category (category_id, category_name, parent_category_id) VALUES
    (1,'Billing',  NULL),
    (2,'Invoice',  1),     -- child of Billing
    (3,'Technical',NULL);
SET IDENTITY_INSERT dbo.ticket_category OFF;


SET IDENTITY_INSERT dbo.tag ON;
INSERT dbo.tag (tag_id, tag_name) VALUES (1,'urgent'),(2,'billing'),(3,'vip');
SET IDENTITY_INSERT dbo.tag OFF;


SET IDENTITY_INSERT dbo.ticket ON;
INSERT dbo.ticket (ticket_id, ticket_number, requester_id, category_id, subject, channel, status, closed_at) VALUES
    (100,'T-100',3,2,'Invoice discrepancy','Email','Open',  NULL),
    (101,'T-101',4,3,'Login not working',   'Web',  'Closed',SYSUTCDATETIME()); -- Closed => closed_at set
SET IDENTITY_INSERT dbo.ticket OFF;

INSERT dbo.ticket_assignment (ticket_id, agent_id, assigned_by, responsibility) VALUES
    (100,1,1,'Primary'),    -- sample "Owner"
    (101,2,1,'Primary');

INSERT dbo.ticket_tag (ticket_id, tag_id, tagged_by) VALUES
    (100,1,1),(100,2,1),(101,3,1);

    SET IDENTITY_INSERT dbo.ticket_message ON;
INSERT dbo.ticket_message (message_id, ticket_id, author_id, message_body, is_internal) VALUES
    (1,100,3,'My invoice total looks wrong.',0),      -- public
    (2,100,1,'Internal: checking billing system.',1); -- internal
SET IDENTITY_INSERT dbo.ticket_message OFF;


SET IDENTITY_INSERT dbo.ticket_attachment ON;
INSERT dbo.ticket_attachment (attachment_id, message_id, uploaded_by, file_name, file_path, file_type) VALUES
    (1,1,3,'invoice.pdf','/files/invoice.pdf','pdf'),
    (2,2,1,'notes.txt',  '/files/notes.txt',  'txt');
SET IDENTITY_INSERT dbo.ticket_attachment OFF;


TAsk 1 

INSERT dbo.users (role_id, first_name, last_name, email, password_hash)
    VALUES (3,'Eve','Moran','eve@support.local','hash');
DECLARE @u INT = SCOPE_IDENTITY();
INSERT dbo.customer_profile (user_id, company_name, country) VALUES (@u,'Initech','Qatar');
PRINT 'Task 1: customer user + profile inserted.';


TAsk 2 


INSERT dbo.ticket_category (category_name, parent_category_id) VALUES ('Network',NULL);
DECLARE @parent INT = SCOPE_IDENTITY();
INSERT dbo.ticket_category (category_name, parent_category_id) VALUES ('VPN',@parent);
PRINT 'Task 2: parent + child category inserted.';

Task 3

INSERT dbo.ticket (ticket_number, requester_id, category_id, subject, channel, priority, status)
    VALUES ('T-102',3,2,'Duplicate charge','Portal','High','Open');
PRINT 'Task 3: ticket inserted.';

Task 4

DECLARE @t INT = (SELECT ticket_id FROM dbo.ticket WHERE ticket_number='T-102');
INSERT dbo.ticket_assignment (ticket_id, agent_id, assigned_by, responsibility) VALUES
    (@t,1,1,'Primary'),
    (@t,2,1,'Secondary');
PRINT 'Task 4: two assignments (distinct agents) inserted.';

Task 5 

INSERT dbo.tag (tag_name) VALUES ('refund');
DECLARE @tag INT = SCOPE_IDENTITY();
INSERT dbo.ticket_tag (ticket_id, tag_id, tagged_by) VALUES
    (100,@tag,1),
    (101,@tag,1);
PRINT 'Task 5: tag created and linked to two tickets.';


task 6 

INSERT dbo.ticket_message (ticket_id, author_id, message_body, is_internal) VALUES
    (100,1,'Public: we are investigating your invoice.',0),
    (100,1,'Internal: escalated to finance.',1);
PRINT 'Task 6: public (0) + internal (1) messages inserted.';


DECLARE @msg INT = (SELECT TOP 1 message_id FROM dbo.ticket_message
                    WHERE ticket_id=100 AND is_internal=0 ORDER BY message_id DESC);
INSERT dbo.ticket_attachment (message_id, uploaded_by, file_name, file_path, file_type)
    VALUES (@msg,1,'corrected_invoice.pdf','/files/corrected_invoice.pdf','pdf');
PRINT 'Task 7: attachment inserted.';

SELECT t.ticket_id, t.ticket_number, t.subject, t.status,
       u.email          AS requester_email,
       c.category_name,
       COUNT(a.assignment_id) AS agent_count
FROM dbo.ticket t
JOIN dbo.users u            ON u.user_id     = t.requester_id
JOIN dbo.ticket_category c  ON c.category_id = t.category_id
LEFT JOIN dbo.ticket_assignment a ON a.ticket_id = t.ticket_id
GROUP BY t.ticket_id, t.ticket_number, t.subject, t.status, u.email, c.category_name
ORDER BY t.ticket_id;


task 9

SELECT t.ticket_id, t.ticket_number, COUNT(tt.ticket_tag_id) AS tag_count
FROM dbo.ticket t
LEFT JOIN dbo.ticket_tag tt ON tt.ticket_id = t.ticket_id
GROUP BY t.ticket_id, t.ticket_number
ORDER BY tag_count DESC;

task 10

SELECT m.message_id, m.ticket_id,
       (u.first_name + ' ' + u.last_name) AS author,
       CASE WHEN m.is_internal = 1 THEN 'Internal' ELSE 'Public' END AS visibility,
       m.message_body, m.created_at
FROM dbo.ticket_message m
JOIN dbo.users u ON u.user_id = m.author_id
WHERE m.ticket_id = 100
ORDER BY m.created_at, m.message_id;