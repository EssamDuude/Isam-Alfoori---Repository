use helpdesk;

select * from ticket;

select count(*) as tcount from ticket;


Task 2

SELECT COUNT(*) AS ticket_count
FROM ticket
WHERE status = 'Open';

task 3

SELECT COUNT(DISTINCT requester_id) AS distinct_requester_count
FROM ticket;

task 4

SELECT t.team_id,
       COUNT(*) AS ticket_count
FROM ticket t
GROUP BY t.team_id
ORDER BY ticket_count, t.team_id;

task 5

SELECT MIN(target_response_min) AS min_response_min,
       MAX(target_response_min) AS max_response_min
FROM ticket_sla;

task 6

SELECT ta.ticket_id,
       COUNT(*) AS assignment_count
FROM ticket_assignment ta
GROUP BY ta.ticket_id
HAVING COUNT(*) > 1;

task 7

SELECT t.team_id,
       COUNT(*) AS ticket_count
FROM ticket t
WHERE t.priority IN ('High', 'Critical')
GROUP BY t.team_id
ORDER BY t.team_id;

task 8

SELECT t.team_id,
       COUNT(*) AS ticket_count
FROM ticket t
GROUP BY t.team_id
HAVING COUNT(*) > 1;

Task 9

SELECT t.team_id,
       COUNT(*) AS ticket_count
FROM ticket t
GROUP BY t.team_id
ORDER BY ticket_count DESC, t.team_id;

task 10

SELECT tm.team_id,
       tm.team_name,
       COUNT(tk.ticket_id) AS open_ticket_count
FROM team tm
LEFT JOIN ticket tk ON tk.team_id = tm.team_id
WHERE tk.status = 'Open'
GROUP BY tm.team_id, tm.team_name
ORDER BY tm.team_id;

task 10_b

SELECT tm.team_id,
       tm.team_name,
       COUNT(tk.ticket_id) AS open_ticket_count
FROM team tm
LEFT JOIN ticket tk
       ON tk.team_id = tm.team_id
      AND tk.status = 'Open'
GROUP BY tm.team_id, tm.team_name
ORDER BY tm.team_id;

task 11

SELECT TOP (2)
       t.team_id,
       COUNT(*) AS ticket_count
FROM ticket t
GROUP BY t.team_id
ORDER BY ticket_count DESC, t.team_id ASC;

task 12

SELECT t.team_id,
       COUNT(*) AS ticket_count
FROM ticket t
GROUP BY t.team_id
HAVING COUNT(*) > 1
ORDER BY t.team_id;