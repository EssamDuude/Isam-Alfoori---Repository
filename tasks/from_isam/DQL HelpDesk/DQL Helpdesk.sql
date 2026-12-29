select name from HelpDesk.sys.tables order by name;

use HelpDesk;

select * from ticket;

select ticket_number as ticket_num from ticket
order by ticket_num asc;

select ticket_number , status
from ticket
where status = 'Open';

SELECT ticket_number, status, priority
FROM dbo.ticket
WHERE status = 'Open' AND priority IN ('High','Critical');


SELECT ticket_number
FROM dbo.ticket
WHERE asset_id IS NULL;

SELECT ticket_number
FROM dbo.ticket
WHERE ticket_number LIKE 'INC%';

SELECT asset_tag
FROM dbo.asset
WHERE asset_tag LIKE '%02';

SELECT first_name, last_name 
FROM dbo.users
WHERE first_name LIKE '%a%';

SELECT asset_tag, status, assigned_to
FROM dbo.asset
WHERE status NOT IN ('Retired','Lost') AND assigned_to IS NULL;

SELECT sla_id, ticket_id, target_response_min, target_resolution_min, breached
FROM dbo.ticket_sla
WHERE breached = 1;

SELECT TOP 2 ticket_id, ticket_number
FROM dbo.ticket
ORDER BY ticket_id DESC;

SELECT TOP 1 sla_id, ticket_id, target_response_min
FROM dbo.ticket_sla
WHERE target_response_min IS NOT NULL
ORDER BY target_response_min ASC;


