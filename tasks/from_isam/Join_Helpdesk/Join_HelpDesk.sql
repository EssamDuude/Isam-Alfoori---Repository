USE HelpDesk;

select t.ticket_number, tm.team_name
from ticket as t
inner join team as tm on t.team_id = tm.team_id
order by t.ticket_number;

select t.ticket_number, tm.team_name, d.department_name
from ticket as t
inner join team as tm on t.team_id = tm.team_id
inner join department as d on tm.department_id = d.department_id
order by t.ticket_number;

SELECT tm.team_name, t.ticket_number
FROM dbo.team AS tm
LEFT JOIN dbo.ticket AS t ON t.team_id = tm.team_id
ORDER BY tm.team_name, t.ticket_number;

SELECT tm.team_name
FROM dbo.team AS tm
LEFT JOIN dbo.ticket AS t ON t.team_id = tm.team_id
WHERE t.ticket_id IS NULL
ORDER BY tm.team_name;

SELECT u.email AS technician_email, ta.ticket_id
FROM dbo.ticket_assignment AS ta
RIGHT JOIN dbo.users AS u ON ta.technician_id = u.user_id
ORDER BY u.email, ta.ticket_id;

SELECT tm.team_name, t.ticket_number
FROM dbo.team AS tm
FULL OUTER JOIN dbo.ticket AS t ON t.team_id = tm.team_id
ORDER BY tm.team_name, t.ticket_number;

SELECT tm.team_name, r.role_name
FROM dbo.team AS tm
CROSS JOIN dbo.role AS r
ORDER BY tm.team_name, r.role_name;

SELECT u1.email AS user1_email, u2.email AS user2_email, u1.role_id
FROM dbo.users AS u1
INNER JOIN dbo.users AS u2
       ON u1.role_id = u2.role_id
      AND u1.user_id < u2.user_id
ORDER BY u1.role_id, u1.email, u2.email;

SELECT tm.team_name, u.email AS member_email, mbr.team_role
FROM dbo.team_member AS mbr
INNER JOIN dbo.team  AS tm ON mbr.team_id = tm.team_id
INNER JOIN dbo.users AS u  ON mbr.user_id = u.user_id
ORDER BY tm.team_name, u.email;

SELECT t.ticket_number, tm.team_name, u.email AS technician_email, ta.responsibility
FROM dbo.ticket            AS t
INNER JOIN dbo.team              AS tm ON t.team_id = tm.team_id
INNER JOIN dbo.ticket_assignment AS ta ON ta.ticket_id = t.ticket_id
INNER JOIN dbo.users             AS u  ON ta.technician_id = u.user_id
ORDER BY t.ticket_number, u.email;

SELECT t.ticket_number, a.asset_tag, s.breached
FROM dbo.ticket AS t
LEFT JOIN dbo.asset      AS a ON t.asset_id = a.asset_id
LEFT JOIN dbo.ticket_sla AS s ON s.ticket_id = t.ticket_id
ORDER BY t.ticket_number;


SELECT t.ticket_number, c.content, u.email AS author_email
FROM dbo.ticket AS t
LEFT JOIN dbo.ticket_comment AS c
       ON c.ticket_id = t.ticket_id
      AND c.is_internal = 1          -- SQL Server BIT: 1 = TRUE; kept in ON, not WHERE
LEFT JOIN dbo.users AS u ON c.user_id = u.user_id
ORDER BY t.ticket_number;

