SELECT address, formula, average,
    CASE
        WHEN formula > average THEN 'true' 
        ELSE 'false' 
    END AS comparison
FROM (
    SELECT address,
        ROUND(MAX(age) - (MIN(age) / MAX(age)::numeric), 2) AS formula,
        ROUND(AVG(age), 2) AS average
    FROM person
    GROUP BY address
) AS pod
ORDER BY address ASC;