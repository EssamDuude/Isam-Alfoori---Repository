USE DocumentManagement;


SET IDENTITY_INSERT dbo.role ON;
INSERT dbo.role (role_id, role_name, description) VALUES
    (1,'Admin','System administrator'),
    (2,'Manager','Department manager'),
    (3,'Viewer','Read-only user');
SET IDENTITY_INSERT dbo.role OFF;

SET IDENTITY_INSERT dbo.department ON;
INSERT dbo.department (department_id, department_name, location) VALUES
    (1,'Finance','HQ'),(2,'IT','HQ');
SET IDENTITY_INSERT dbo.department OFF;

SET IDENTITY_INSERT dbo.users ON;
INSERT dbo.users (user_id, role_id, department_id, first_name, last_name, email, password_hash) VALUES
    (1,1,2,'Ana','Reyes','ana@dms.local','hash'),
    (2,2,1,'Ben','Carter','ben@dms.local','hash'),
    (3,3,1,'Cara','Diaz','cara@dms.local','hash');
SET IDENTITY_INSERT dbo.users OFF;

SET IDENTITY_INSERT dbo.user_group ON;
INSERT dbo.user_group (group_id, group_name, department_id, description) VALUES
    (10,'Finance',1,'Finance group'),
    (11,'Auditors',1,'Audit group');
SET IDENTITY_INSERT dbo.user_group OFF;

INSERT dbo.group_member (group_id, user_id, group_role) VALUES
    (10,2,'Manager'),  -- sample "Lead"
    (11,3,'Member');

    SET IDENTITY_INSERT dbo.folder ON;
INSERT dbo.folder (folder_id, department_id, parent_folder_id, created_by, folder_name, folder_path, is_public) VALUES
    (100,1,NULL,2,'Reports','/Reports',1),       -- root
    (101,1,100 ,2,'2026',  '/Reports/2026',0),   -- child of 100
    (102,2,NULL,1,'Policies','/Policies',1);      -- root
SET IDENTITY_INSERT dbo.folder OFF;


SET IDENTITY_INSERT dbo.document ON;
INSERT dbo.document (document_id, folder_id, created_by, title, status, current_version_no) VALUES
    (200,101,2,'Annual Report','Active',2),
    (201,102,1,'IT Policy',    'Active',1);
SET IDENTITY_INSERT dbo.document OFF;

SET IDENTITY_INSERT dbo.document_version ON;
INSERT dbo.document_version (version_id, document_id, uploaded_by, version_number, file_name, file_path, checksum) VALUES
    (300,200,2,1,'annual_v1.pdf','/files/annual_v1.pdf','abc'),
    (301,200,2,2,'annual_v2.pdf','/files/annual_v2.pdf','def');
SET IDENTITY_INSERT dbo.document_version OFF;


INSERT dbo.document_share (document_id, user_id, permission_level, shared_by) VALUES
    (200,3,'Viewer',2),   -- sample "view"
    (201,2,'Editor',1); 

    
SET IDENTITY_INSERT dbo.document_lock ON;
INSERT dbo.document_lock (lock_id, document_id, locked_by, expires_at) VALUES
    (400,201,2,NULL);
SET IDENTITY_INSERT dbo.document_lock OFF;



INSERT dbo.department (department_name, location) VALUES ('Legal','HQ');
DECLARE @dept INT = SCOPE_IDENTITY();
INSERT dbo.users (role_id, department_id, first_name, last_name, email, password_hash)
    VALUES (2,@dept,'Dina','Khan','dina@dms.local','hash');
DECLARE @user INT = SCOPE_IDENTITY();
INSERT dbo.user_group (group_name, department_id, description) VALUES ('Legal-Team',@dept,'Legal reviewers');
DECLARE @grp INT = SCOPE_IDENTITY();
INSERT dbo.group_member (group_id, user_id, group_role) VALUES (@grp,@user,'Owner');
PRINT 'Task 1: dept/user/group/member inserted.';


Task 2

INSERT dbo.folder (department_id, parent_folder_id, created_by, folder_name, folder_path, is_public)
    VALUES (1,NULL,2,'Archive','/Archive',0);
DECLARE @root INT = SCOPE_IDENTITY();
INSERT dbo.folder (department_id, parent_folder_id, created_by, folder_name, folder_path, is_public)
    VALUES (1,@root,2,'Q1','/Archive/Q1',0);
PRINT 'Task 2: root + child folder (self-FK) inserted.';

Task 3

DECLARE @child INT = (SELECT folder_id FROM dbo.folder WHERE folder_path='/Archive/Q1');
INSERT dbo.document (folder_id, created_by, title, status, current_version_no)
    VALUES (@child,2,'Q1 Summary','Draft',0);
PRINT 'Task 3: document inserted into child folder.';

Task 4

DECLARE @doc INT = (SELECT document_id FROM dbo.document WHERE title='Q1 Summary');
INSERT dbo.document_version (document_id, uploaded_by, version_number, file_name, file_path, checksum) VALUES
    (@doc,2,1,'q1_v1.pdf','/files/q1_v1.pdf','c1'),
    (@doc,2,2,'q1_v2.pdf','/files/q1_v2.pdf','c2');
UPDATE dbo.document SET current_version_no=2, updated_at=SYSUTCDATETIME() WHERE document_id=@doc;
PRINT 'Task 4: two versions inserted; current_version_no synced.';

task 5 

DECLARE @doc INT = (SELECT document_id FROM dbo.document WHERE title='Q1 Summary');
INSERT dbo.document_share (document_id, user_id, permission_level, shared_by) VALUES
    (@doc,1,'Viewer',2),
    (@doc,3,'Commenter',2);
PRINT 'Task 5: two shares inserted.';

DECLARE @doc INT = (SELECT document_id FROM dbo.document WHERE title='Q1 Summary');
INSERT dbo.document_lock (document_id, locked_by, reason) VALUES (@doc,2,'Editing Q1 summary');
PRINT 'Task 6: lock inserted.';

SELECT child.folder_id,
       child.folder_name   AS folder,
       parent.folder_name  AS parent_folder,
       child.folder_path
FROM dbo.folder child
LEFT JOIN dbo.folder parent ON parent.folder_id = child.parent_folder_id
ORDER BY child.folder_path;

SELECT d.document_id, d.title, f.folder_name,
       COUNT(v.version_id) AS version_count
FROM dbo.document d
JOIN dbo.folder f ON f.folder_id = d.folder_id
LEFT JOIN dbo.document_version v ON v.document_id = d.document_id
GROUP BY d.document_id, d.title, f.folder_name
ORDER BY version_count DESC;

SELECT v.document_id, v.version_id, v.version_number, v.file_name, v.created_at
FROM dbo.document_version v
WHERE v.version_number = (SELECT MAX(v2.version_number)
                          FROM dbo.document_version v2
                          WHERE v2.document_id = v.document_id)
ORDER BY v.document_id;


DECLARE @uid INT = 3;   -- Cara
SELECT d.document_id, d.title, s.permission_level, s.shared_at, s.expires_at
FROM dbo.document_share s
JOIN dbo.document d ON d.document_id = s.document_id
WHERE s.user_id = @uid
  AND s.is_active = 1
  AND (s.expires_at IS NULL OR s.expires_at > SYSUTCDATETIME())
ORDER BY d.title;


SELECT d.document_id, d.title,
       (u.first_name + ' ' + u.last_name) AS locked_by,
       l.locked_at, l.expires_at, l.reason
FROM dbo.document_lock l
JOIN dbo.document d ON d.document_id = l.document_id
JOIN dbo.users    u ON u.user_id    = l.locked_by
ORDER BY d.title;

