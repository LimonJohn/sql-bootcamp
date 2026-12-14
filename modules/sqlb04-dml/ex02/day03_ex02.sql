SELECT m.pizza_name,
       price,
       pz.name AS pizzeria_name
FROM menu AS m
INNER JOIN pizzeria AS pz ON m.pizzeria_id = pz.id
WHERE NOT EXISTS (
    SELECT 1
    FROM  person_order AS po 
    WHERE m.id = po.menu_id
)
ORDER BY m.pizza_name ASC, m.price ASC;