 USE support_ticket_system;

SELECT t.ticket_number, c.category_name
FROM dbo.ticket AS t
INNER JOIN dbo.ticket_category AS c ON t.category_id = c.category_id
ORDER BY t.ticket_number;

SELECT t.ticket_number, u.email AS agent_email, ta.responsibility
FROM dbo.ticket AS t
INNER JOIN dbo.ticket_assignment AS ta ON ta.ticket_id = t.ticket_id
INNER JOIN dbo.users             AS u  ON ta.agent_id = u.user_id
ORDER BY t.ticket_number, u.email;

SELECT c.category_name, t.ticket_number
FROM dbo.ticket_category AS c
LEFT JOIN dbo.ticket AS t ON t.category_id = c.category_id
ORDER BY c.category_name, t.ticket_number;

SELECT c.category_name
FROM dbo.ticket_category AS c
LEFT JOIN dbo.ticket AS t ON t.category_id = c.category_id
WHERE t.ticket_id IS NULL
ORDER BY c.category_name;

SELECT c.category_name, t.ticket_number
FROM dbo.ticket_category AS c
FULL OUTER JOIN dbo.ticket AS t ON t.category_id = c.category_id
ORDER BY c.category_name, t.ticket_number;

SELECT tg.tag_name, r.role_name
FROM dbo.tag AS tg
CROSS JOIN dbo.role AS r
ORDER BY tg.tag_name, r.role_name;

SELECT child.category_name  AS child_category,
       parent.category_name AS parent_category
FROM dbo.ticket_category AS child
INNER JOIN dbo.ticket_category AS parent
        ON child.parent_category_id = parent.category_id
ORDER BY parent.category_name, child.category_name;

SELECT t.ticket_number, tg.tag_name
FROM dbo.ticket_tag AS tt
INNER JOIN dbo.ticket AS t  ON tt.ticket_id = t.ticket_id
INNER JOIN dbo.tag    AS tg ON tt.tag_id = tg.tag_id
ORDER BY t.ticket_number, tg.tag_name;

SELECT t.ticket_number, u.email AS customer_email, cp.company_name, c.category_name
FROM dbo.ticket AS t
INNER JOIN dbo.users            AS u  ON t.requester_id = u.user_id
INNER JOIN dbo.customer_profile AS cp ON cp.user_id = u.user_id
INNER JOIN dbo.ticket_category  AS c  ON t.category_id = c.category_id
ORDER BY t.ticket_number;

SELECT t.ticket_number, u.email AS author_email, a.file_name
FROM dbo.ticket_message AS m
INNER JOIN dbo.ticket AS t ON m.ticket_id = t.ticket_id
INNER JOIN dbo.users  AS u ON m.author_id = u.user_id
LEFT  JOIN dbo.ticket_attachment AS a ON a.message_id = m.message_id
ORDER BY t.ticket_number, u.email;

SELECT t.ticket_number, m.message_body, u.email AS author_email
FROM dbo.ticket AS t
LEFT JOIN dbo.ticket_message AS m
       ON m.ticket_id = t.ticket_id
      AND m.is_internal = 0          -- SQL Server BIT: 0 = FALSE; kept in ON, not WHERE
LEFT JOIN dbo.users AS u ON m.author_id = u.user_id
ORDER BY t.ticket_number;


