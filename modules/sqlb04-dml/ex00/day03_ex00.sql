SELECT m.pizza_name,
       m.price,
       pz.name AS pizzeria_name,
       pv.visit_date
FROM person_visits AS pv
INNER JOIN person AS p 
    ON pv.person_id = p.id
    AND p.name = 'Kate'
--INNER JOIN person_order AS po 
--    ON pv.person_id = po.person_id 
--    AND pv.visit_date = po.order_date
INNER JOIN menu AS m 
    ON pv.pizzeria_id = m.pizzeria_id 
--    AND po.menu_id = m.id
    AND m.price BETWEEN 800 AND 1000
INNER JOIN pizzeria AS pz 
    ON m.pizzeria_id = pz.id
ORDER BY m.pizza_name ASC, m.price ASC, pizzeria_name ASC;