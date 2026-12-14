SELECT p.address, pz.name, COUNT(*) AS count_of_orders
FROM person_order po
JOIN person p ON po.person_id = p.id
JOIN menu m ON po.menu_id = m.id
JOIN pizzeria pz ON m.pizzeria_id = pz.id
GROUP BY p.address, pz.name
ORDER BY p.address ASC, pz.name ASC;

-- Агрегация город-пиццерия, а не человек-пиццерия

-- Человек-пиццерия:
-- SELECT p.name, p.address, pz.name, COUNT(*) AS count_of_orders
-- FROM person_order po
-- JOIN person p ON po.person_id = p.id
-- JOIN menu m ON po.menu_id = m.id
-- JOIN pizzeria pz ON m.pizzeria_id = pz.id
-- GROUP BY p.address, pz.name, p.name
-- ORDER BY p.address ASC, pz.name ASC;