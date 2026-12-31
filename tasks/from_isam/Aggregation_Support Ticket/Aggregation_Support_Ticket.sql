USE support_ticket_system;

SELECT COUNT(*) AS ticket_count
FROM ticket;

SELECT COUNT(*) AS ticket_count
FROM ticket
WHERE status = 'Open';

SELECT COUNT(DISTINCT requester_id) AS distinct_requester_count
FROM ticket;

SELECT t.category_id,
       COUNT(*) AS ticket_count
FROM ticket t
GROUP BY t.category_id
ORDER BY ticket_count, t.category_id;


SELECT MIN(tag_id) AS min_tag_id,
       MAX(tag_id) AS max_tag_id
FROM ticket_tag;

SELECT tt.ticket_id,
       COUNT(*) AS tag_count
FROM ticket_tag tt
GROUP BY tt.ticket_id
HAVING COUNT(*) > 1;

SELECT t.category_id,
       COUNT(*) AS ticket_count
FROM ticket t
WHERE t.status = 'Open'
GROUP BY t.category_id
ORDER BY t.category_id;

SELECT t.category_id,
       COUNT(*) AS ticket_count
FROM ticket t
GROUP BY t.category_id
HAVING COUNT(*) > 1;

SELECT t.category_id,
       COUNT(*) AS ticket_count
FROM ticket t
GROUP BY t.category_id
ORDER BY ticket_count DESC, t.category_id;

SELECT c.category_id,
       c.category_name,
       COUNT(t.ticket_id) AS open_ticket_count
FROM ticket_category c
LEFT JOIN ticket t ON t.category_id = c.category_id
WHERE t.status = 'Open'
GROUP BY c.category_id, c.category_name
ORDER BY c.category_id;

SELECT c.category_id,
       c.category_name,
       COUNT(t.ticket_id) AS open_ticket_count
FROM ticket_category c
LEFT JOIN ticket t
       ON t.category_id = c.category_id
      AND t.status = 'Open'
GROUP BY c.category_id, c.category_name
ORDER BY c.category_id;

SELECT TOP (2)
       t.category_id,
       COUNT(*) AS ticket_count
FROM ticket t
GROUP BY t.category_id
ORDER BY ticket_count DESC, t.category_id ASC;

SELECT c.category_id,
       COUNT(*) AS ticket_count
FROM ticket_category c
JOIN ticket t ON t.category_id = c.category_id
GROUP BY c.category_id
HAVING COUNT(*) > 1
ORDER BY c.category_id;




