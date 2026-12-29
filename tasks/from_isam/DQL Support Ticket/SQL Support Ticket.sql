USE support_ticket_system;

SELECT * FROM dbo.ticket;

SELECT company_name AS company_name
FROM dbo.customer_profile
ORDER BY company_name ASC;

SELECT ticket_number, status
FROM dbo.ticket
WHERE status = 'Open'
ORDER BY ticket_number ASC;

SELECT ticket_number, channel
FROM dbo.ticket
WHERE channel IN ('Email', 'Chat')
ORDER BY ticket_number ASC;

SELECT category_name
FROM dbo.ticket_category
WHERE parent_category_id IS NULL
ORDER BY category_id;

SELECT message_id, ticket_id, created_at
FROM dbo.ticket_message
WHERE ticket_id = 100
ORDER BY created_at ASC;

SELECT message_id, ticket_id, is_internal
FROM dbo.ticket_message
WHERE is_internal = 1;

SELECT category_name
FROM dbo.ticket_category
WHERE category_name LIKE 'L%';

SELECT company_name
FROM dbo.customer_profile
WHERE company_name LIKE '%e%'
ORDER BY company_name ASC;

SELECT file_name
FROM dbo.ticket_attachment
WHERE file_name LIKE '%.png';

SELECT TOP 2 ticket_number
FROM dbo.ticket
ORDER BY ticket_number DESC;

SELECT TOP 3 first_name
FROM dbo.users
ORDER BY first_name ASC;
