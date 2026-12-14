SELECT DISTINCT p.name
FROM person_order AS po
INNER JOIN person AS p
    ON po.person_id = p.id
    AND p.address IN ('Moscow', 'Samara')
    AND p.gender = 'male'
INNER JOIN menu AS m 
    ON po.menu_id = m.id
    AND m.pizza_name IN ('mushroom pizza', 'pepperoni pizza')
ORDER BY p.name DESC;