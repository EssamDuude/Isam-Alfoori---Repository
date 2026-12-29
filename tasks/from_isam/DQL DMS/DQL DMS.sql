USE DocumentManagement;

SELECT * FROM dbo.users;

SELECT folder_name AS folder_name
FROM dbo.folder
ORDER BY folder_name ASC;

SELECT folder_name
FROM dbo.folder
WHERE parent_folder_id IS NULL
ORDER BY folder_id;

SELECT folder_name
FROM dbo.folder
WHERE department_id = 1
ORDER BY folder_id;

SELECT title
FROM dbo.document
WHERE created_by = 2
ORDER BY title ASC;

SELECT title, current_version_no
FROM dbo.document
WHERE current_version_no > 0
ORDER BY title ASC;

SELECT title
FROM dbo.document
WHERE title LIKE 'A%';

SELECT title
FROM dbo.document
WHERE title LIKE '%o%'
ORDER BY title ASC;


SELECT first_name
FROM dbo.users
WHERE first_name LIKE '%n'
ORDER BY first_name ASC;


SELECT document_id, user_id, permission_level
FROM dbo.document_share
WHERE permission_level = 'Viewer'
ORDER BY document_id ASC;

SELECT TOP 2 title, current_version_no
FROM dbo.document
ORDER BY current_version_no DESC;

SELECT TOP 1 version_id, document_id, version_number
FROM dbo.document_version
WHERE document_id = 200
ORDER BY version_number DESC;

