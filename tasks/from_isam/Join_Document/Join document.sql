USE DocumentManagement;

SELECT d.title AS document_title, f.folder_name
FROM dbo.document AS d
INNER JOIN dbo.folder AS f ON d.folder_id = f.folder_id
ORDER BY d.title;

SELECT d.title AS document_title, f.folder_name, dp.department_name
FROM dbo.document AS d
INNER JOIN dbo.folder     AS f  ON d.folder_id = f.folder_id
INNER JOIN dbo.department AS dp ON f.department_id = dp.department_id
ORDER BY d.title;

SELECT f.folder_name, d.title AS document_title
FROM dbo.folder AS f
LEFT JOIN dbo.document AS d ON d.folder_id = f.folder_id
ORDER BY f.folder_name, d.title;

SELECT f.folder_name
FROM dbo.folder AS f
LEFT JOIN dbo.document AS d ON d.folder_id = f.folder_id
WHERE d.document_id IS NULL
ORDER BY f.folder_name;

SELECT u.email, s.permission_level
FROM dbo.document_share AS s
RIGHT JOIN dbo.users AS u ON s.user_id = u.user_id
ORDER BY u.email, s.permission_level;

SELECT f.folder_name, d.title AS document_title
FROM dbo.folder AS f
FULL OUTER JOIN dbo.document AS d ON d.folder_id = f.folder_id
ORDER BY f.folder_name, d.title;

SELECT r.role_name, dp.department_name
FROM dbo.role AS r
CROSS JOIN dbo.department AS dp
ORDER BY r.role_name, dp.department_name;

SELECT child.folder_name  AS child_folder,
       parent.folder_name AS parent_folder
FROM dbo.folder AS child
INNER JOIN dbo.folder AS parent
        ON child.parent_folder_id = parent.folder_id
ORDER BY parent.folder_name, child.folder_name;

SELECT g.group_name, u.email AS member_email, gm.group_role
FROM dbo.group_member AS gm
INNER JOIN dbo.user_group AS g ON gm.group_id = g.group_id
INNER JOIN dbo.users      AS u ON gm.user_id = u.user_id
ORDER BY g.group_name, u.email;

SELECT d.title AS document_title, v.version_number,
       u.email AS uploader_email, dp.department_name AS uploader_department
FROM dbo.document_version AS v
INNER JOIN dbo.document   AS d  ON v.document_id = d.document_id
INNER JOIN dbo.users      AS u  ON v.uploaded_by = u.user_id
INNER JOIN dbo.department AS dp ON u.department_id = dp.department_id
ORDER BY d.title, v.version_number;

SELECT d.title AS document_title,
       su.email AS share_recipient_email,
       lu.email AS lock_holder_email
FROM dbo.document AS d
LEFT JOIN dbo.document_share AS s  ON s.document_id = d.document_id
LEFT JOIN dbo.users          AS su ON s.user_id = su.user_id
LEFT JOIN dbo.document_lock  AS l  ON l.document_id = d.document_id
LEFT JOIN dbo.users          AS lu ON l.locked_by = lu.user_id
ORDER BY d.title, su.email;


SELECT d.title AS document_title,
       u.email AS share_recipient_email,
       s.permission_level
FROM dbo.document AS d
LEFT JOIN dbo.document_share AS s
       ON s.document_id = d.document_id
      AND s.is_active = 1          -- SQL Server BIT: 1 = TRUE; kept in ON, not WHERE
LEFT JOIN dbo.users AS u ON s.user_id = u.user_id
ORDER BY d.title;
