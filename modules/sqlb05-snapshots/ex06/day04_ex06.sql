CREATE MATERIALIZED VIEW mv_dmitriy_visits_and_eats AS
SELECT DISTINCT pz.name AS pizzeria_name
FROM person_visits AS pv
INNER JOIN person AS p ON pv.person_id = p.id
INNER JOIN menu AS m ON pv.pizzeria_id = m.pizzeria_id
INNER JOIN pizzeria AS pz ON pv.pizzeria_id = pz.id
WHERE p.name = 'Dmitriy' AND pv.visit_date = '2022-01-08' AND m.price < 800;

-- SELECT * FROM mv_dmitriy_visits_and_eats;
-- REFRESH MATERIALIZED VIEW mv_dmitriy_visits_and_eats;