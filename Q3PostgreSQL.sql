EXPLAIN ANALYZE
SELECT (CAST(SUBSTRING(year, 1, 3) || '0' AS INT)) AS decade,
       COUNT("inproceedingsID") AS total_papers
FROM inproceedings
WHERE year BETWEEN '1970' AND '2019'
GROUP BY decade
ORDER BY decade;
