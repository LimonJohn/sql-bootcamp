SELECT pn.id,
       pn.name,
       CASE
           WHEN pn.age >= 10 AND pn.age <= 20 THEN 'interval #1'
           WHEN pn.age > 20 AND pn.age < 24 THEN 'interval #2'
		   ELSE 'interval #3'
       END AS interval_info
FROM person AS pn
ORDER BY interval_info ASC;