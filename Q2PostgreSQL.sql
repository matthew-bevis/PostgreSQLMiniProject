EXPLAIN ANALYZE
SELECT a."authorName"
FROM authors a
JOIN inproceedings i 
  ON a."authorName" = i.author
JOIN proceedings p 
  ON i.booktitle = p.booktitle
WHERE p.booktitle ILIKE 'VLDB%' 
   OR p.booktitle ILIKE 'SIGMOD%'
GROUP BY a."authorName"
HAVING SUM(CASE WHEN p.booktitle ILIKE 'VLDB%' THEN 1 ELSE 0 END) >= 10
   AND SUM(CASE WHEN p.booktitle ILIKE 'SIGMOD%' THEN 1 ELSE 0 END) >= 10;
