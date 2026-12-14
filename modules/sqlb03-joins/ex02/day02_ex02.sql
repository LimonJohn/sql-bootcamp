SELECT COALESCE(p.name, '-') AS person_name,
    pv.visit_date,
    COALESCE(pz.name, '-') AS pizzeria_name
FROM generate_series(
    '2022-01-01'::date, '2022-01-03'::date, '1 day'::interval
) AS series_timestamp
LEFT JOIN person_visits AS pv ON series_timestamp = pv.visit_date
FULL JOIN pizzeria AS pz ON pv.pizzeria_id = pz.id
FULL JOIN person AS p ON pv.person_id = p.id
ORDER BY person_name ASC, pv.visit_date ASC, pizzeria_name ASC;