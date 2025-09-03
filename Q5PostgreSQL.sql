EXPLAIN ANALYZE
SELECT p.booktitle, p.year, COUNT(i."inproceedingsID") AS paper_count
FROM proceedings p
JOIN inproceedings i ON p.booktitle = i.booktitle AND p.year = i.year
WHERE TO_CHAR(TO_DATE(p.year || '-06-01', 'YYYY-MM-DD'), 'MM') = '06'
GROUP BY p.booktitle, p.year
HAVING COUNT(i."inproceedingsID") > 100
ORDER BY paper_count DESC;
