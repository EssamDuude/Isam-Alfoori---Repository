USE HelpDesk;


SET IDENTITY_INSERT dbo.role ON;

INSERT dbo.role (role_id, role_name, description) VALUES
    (1,'Admin','System administrator'),
    (2,'Manager','Support manager'),
    (3,'Technician','Support technician'),
    (4,'Requester','End user / requester');
    SET IDENTITY_INSERT dbo.role OFF;

    SET IDENTITY_INSERT dbo.department ON;
INSERT dbo.department (department_id, department_name, location) VALUES
    (1,'IT','HQ'),(2,'Finance','HQ'),(3,'HR','HQ');
SET IDENTITY_INSERT dbo.department OFF;

SET IDENTITY_INSERT dbo.users ON;
INSERT dbo.users (user_id, role_id, department_id, first_name, last_name, email, password_hash) VALUES
    (1,2,1,'Ana','Reyes','ana@helpdesk.local','hash'),
    (2,3,1,'Ben','Carter','ben@helpdesk.local','hash'),
    (3,4,2,'Cara','Diaz','cara@helpdesk.local','hash');
SET IDENTITY_INSERT dbo.users OFF;

SET IDENTITY_INSERT dbo.team ON;
INSERT dbo.team (team_id, department_id, team_name, description) VALUES
    (10,1,'Network','Network support team'),
    (11,1,'Applications','App support team');
SET IDENTITY_INSERT dbo.team OFF;

INSERT dbo.team_member (team_id, user_id, team_role) VALUES
    (10,2,'Lead'),(11,1,'Member');

    SET IDENTITY_INSERT dbo.asset ON;
INSERT dbo.asset (asset_id, asset_tag, asset_type, status, assigned_to) VALUES
    (200,'LAP-01','Laptop','Assigned',3),
    (201,'MON-02','Monitor','In Stock',NULL);
SET IDENTITY_INSERT dbo.asset OFF;

SET IDENTITY_INSERT dbo.ticket ON;
INSERT dbo.ticket (ticket_id, ticket_number, requester_id, team_id, asset_id, title, priority, status, closed_at) VALUES
    (300,'INC-100',3,10,200,'Laptop will not boot','High','Open',   NULL),
    (301,'REQ-101',1,11,NULL,'Access request',      'Low','Closed', SYSUTCDATETIME()); -- Closed => closed_at set
SET IDENTITY_INSERT dbo.ticket OFF;

SET IDENTITY_INSERT dbo.ticket_sla ON;
INSERT dbo.ticket_sla (sla_id, ticket_id, target_response_min, target_resolution_min, breached) VALUES
    (400,300,60,480,0),
    (401,301,120,960,0);   -- sample gave no targets; supplied valid defaults (CHECK > 0)
SET IDENTITY_INSERT dbo.ticket_sla OFF;

INSERT dbo.ticket_assignment (ticket_id, technician_id, assigned_by, responsibility) VALUES
    (300,2,1,'Primary'),    -- sample "Owner"
    (301,2,1,'Secondary');  -- sample "Helper"

INSERT dbo.ticket_comment (ticket_id, user_id, content, is_internal) VALUES
    (300,2,'Investigating the boot issue.',1),  -- internal
    (300,3,'Please fix ASAP, I need my laptop.',0);