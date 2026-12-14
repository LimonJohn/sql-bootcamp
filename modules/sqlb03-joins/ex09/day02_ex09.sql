SELECT p.name
FROM person_order AS po
INNER JOIN person AS p
    ON po.person_id = p.id
    AND p.gender = 'female'
INNER JOIN menu AS m 
    ON po.menu_id = m.id
    AND m.pizza_name = 'pepperoni pizza'
INTERSECT
SELECT p.name
FROM person_order AS po
INNER JOIN person AS p
    ON po.person_id = p.id
    AND p.gender = 'female'
INNER JOIN menu AS m 
    ON po.menu_id = m.id
    AND m.pizza_name = 'cheese pizza'
ORDER BY name ASC;