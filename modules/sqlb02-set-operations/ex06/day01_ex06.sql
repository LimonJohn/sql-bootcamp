SELECT action_date,
(
    SELECT p.name
    FROM person AS p
    WHERE p.id = person_id
) AS person_name
FROM (
    SELECT po.order_date AS action_date,
           po.person_id
    FROM person_order AS po
    INTERSECT
    SELECT pv.visit_date AS action_date,
           pv.person_id
    FROM person_visits AS pv
)
ORDER BY action_date ASC, person_name DESC;