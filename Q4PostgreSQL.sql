EXPLAIN ANALYZE
SELECT i.author, COUNT(*) AS pub_count
FROM inproceedings i
JOIN proceedings p ON i.booktitle = p.booktitle
WHERE LOWER(i.title) LIKE '%data%'
  AND i.author IS NOT NULL
GROUP BY i.author

UNION ALL

SELECT i.author, COUNT(*) AS pub_count
FROM inproceedings i
JOIN proceedings p ON i.booktitle = p.booktitle
WHERE LOWER(p.title) LIKE '%data%'
  AND i.author IS NOT NULL
GROUP BY i.author
ORDER BY pub_count DESC
LIMIT 10;


--The SQL query below needed to be refactored into the above
--so that both queries run their indexes independently
/*
SELECT i.author, COUNT(*) AS pub_count
FROM inproceedings i
JOIN proceedings p ON i.booktitle = p.booktitle
WHERE (LOWER(i.title) LIKE '%data%' OR LOWER(p.title) LIKE '%data%')
  AND i.author IS NOT NULL
  GROUP BY i.author
ORDER BY pub_count DESC
LIMIT 10;
*/
