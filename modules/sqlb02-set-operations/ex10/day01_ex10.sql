SELECT p.name AS person_name,
       m.pizza_name,
       pz.name AS pizzeria_name
FROM person_order AS po
INNER JOIN person AS p ON p.id = po.person_id
INNER JOIN menu AS m ON m.id = po.menu_id
INNER JOIN pizzeria AS pz ON pz.id = m.pizzeria_id
ORDER BY person_name, m.pizza_name, pizzeria_name;