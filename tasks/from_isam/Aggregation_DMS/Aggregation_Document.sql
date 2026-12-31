USE DocumentManagement;

select * from document;


Task 1
Select count(document_id) as document_count from document;

Task 2
select count(document_id) from document
where current_version_no > 0 ;

Task 3

select distinct(count(created_by)) from document;

task 4

select folder_id , count(*) as dcount from document
group by folder_id
order by dcount,folder_id;

task 5

SELECT
    (SELECT MIN(current_version_no) FROM document)                       AS min_version_no,
    (SELECT MAX(current_version_no) FROM document)                       AS max_version_no,
    (SELECT AVG(CAST(version_number AS DECIMAL(10,2)))
       FROM document_version)                                           AS average_version;


SELECT dv.document_id,
       AVG(CAST(dv.version_number AS DECIMAL(10,2))) AS average_version
FROM document_version dv
GROUP BY dv.document_id
ORDER BY dv.document_id;

Task 6

SELECT dv.document_id,
       AVG(CAST(dv.version_number AS DECIMAL(10,2))) AS average_version
FROM document_version dv
GROUP BY dv.document_id
HAVING AVG(CAST(dv.version_number AS DECIMAL(10,2))) > 1;


Task 7

SELECT dv.document_id,
       COUNT(*) AS version_count
FROM document_version dv
WHERE dv.version_number >= 2
GROUP BY dv.document_id
ORDER BY dv.document_id;

Task 8

SELECT dv.document_id,
       COUNT(*) AS version_count
FROM document_version dv
GROUP BY dv.document_id
HAVING COUNT(*) > 1;

Task 9

SELECT d.folder_id,
       COUNT(*) AS document_count
FROM document d
GROUP BY d.folder_id
ORDER BY document_count DESC, d.folder_id;


Task 10

SELECT f.folder_id,
       f.folder_name,
       COUNT(d.document_id) AS matching_document_count
FROM folder f
LEFT JOIN document d ON d.folder_id = f.folder_id
WHERE d.title LIKE 'A%'
GROUP BY f.folder_id, f.folder_name
ORDER BY f.folder_id;


Task 10b

SELECT f.folder_id,
       f.folder_name,
       COUNT(d.document_id) AS matching_document_count
FROM folder f
LEFT JOIN document d
       ON d.folder_id = f.folder_id
      AND d.title LIKE 'A%'
GROUP BY f.folder_id, f.folder_name
ORDER BY f.folder_id;

SELECT TOP (2)
       d.folder_id,
       COUNT(*) AS document_count
FROM document d
GROUP BY d.folder_id
ORDER BY document_count DESC, d.folder_id ASC;

SELECT d.folder_id,
       COUNT(*) AS document_count
FROM document d
GROUP BY d.folder_id
HAVING COUNT(*) > 0
ORDER BY d.folder_id;
