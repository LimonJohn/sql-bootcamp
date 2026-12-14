WITH 
    male_orders AS (
        SELECT pz.name AS pizzeria_name
        FROM person_order AS po
        INNER JOIN person AS p ON po.person_id = p.id 
            AND p.gender = 'male'
        INNER JOIN menu AS m ON po.menu_id = m.id
        INNER JOIN pizzeria AS pz ON m.pizzeria_id = pz.id
    ),
    female_orders AS (
        SELECT pz.name AS pizzeria_name
        FROM person_order AS po
        INNER JOIN person AS p ON po.person_id = p.id 
            AND p.gender = 'female'
        INNER JOIN menu AS m ON po.menu_id = m.id
        INNER JOIN pizzeria AS pz ON m.pizzeria_id = pz.id
    ),
    male_only AS (
        SELECT pizzeria_name FROM male_orders
        EXCEPT
        SELECT pizzeria_name FROM female_orders
    ),
    female_only AS (
        SELECT pizzeria_name FROM female_orders
        EXCEPT
        SELECT pizzeria_name FROM male_orders
    )
SELECT pizzeria_name FROM male_only
UNION
SELECT pizzeria_name FROM female_only
ORDER BY pizzeria_name ASC;