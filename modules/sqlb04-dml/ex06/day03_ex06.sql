SELECT m1.pizza_name,
       pz1.name AS pizzeria_name_1,
       pz2.name AS pizzeria_name_2,
       m1.price
FROM menu AS m1
INNER JOIN menu AS m2 ON m1.price = m2.price
INNER JOIN pizzeria AS pz1 ON m1.pizzeria_id = pz1.id
INNER JOIN pizzeria AS pz2 ON m2.pizzeria_id = pz2.id
    AND m1.pizzeria_id > m2.pizzeria_id
    AND m1.pizza_name = m2.pizza_name
ORDER BY pizza_name ASC;