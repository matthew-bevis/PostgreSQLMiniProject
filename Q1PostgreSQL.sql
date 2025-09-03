EXPLAIN ANALYZE
SELECT p.booktitle AS conference_name, p.year, COUNT(i."inproceedingsID") AS paper_count
FROM proceedings p
JOIN inproceedings i ON p.booktitle = i.booktitle AND p.year = i.year
WHERE p.year = '2018'
GROUP BY p.booktitle, p.year
HAVING COUNT(i."inproceedingsID") >= 200
ORDER BY paper_count DESC;
