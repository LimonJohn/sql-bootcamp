SELECT v_gd.generated_date AS missing_date
FROM person_visits AS pv
RIGHT JOIN v_generated_dates AS v_gd ON pv.visit_date = v_gd.generated_date
WHERE pv.visit_date is NULL
ORDER BY missing_date ASC;