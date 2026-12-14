WITH
    andrey_visits AS (
        SELECT pz.name AS pizzeria_name
        FROM person_visits AS pv
        INNER JOIN person AS p ON pv.person_id = p.id 
            AND p.name = 'Andrey'
        INNER JOIN pizzeria AS pz ON pv.pizzeria_id = pz.id
    ),
    andrey_orders AS (
        SELECT pz.name AS pizzeria_name
        FROM person_visits AS pv
        INNER JOIN person AS p ON pv.person_id = p.id
            AND p.name = 'Andrey'
        INNER JOIN person_order AS po ON pv.person_id = po.person_id 
            AND pv.visit_date = po.order_date
        INNER JOIN menu AS m ON pv.pizzeria_id = m.pizzeria_id 
            AND po.menu_id = m.id
        INNER JOIN pizzeria AS pz ON m.pizzeria_id = pz.id
    )
SELECT pizzeria_name FROM andrey_visits
EXCEPT
SELECT pizzeria_name FROM andrey_orders
ORDER BY pizzeria_name ASC;

-- Пояснение:
-- Андрей посетил пиццерию A в день X.
-- В этот же день X он мог сделать заказ в пиццерии B (находясь в A) или из дома.
-- Если мы хотим узнать, сделал ли он заказ именно из пиццерии A, нужно смотреть:
--  * Был ли у него заказ в день посещения
--  * Совпадает ли пиццерия заказа с пиццерией посещения
-- Так как заказ мог быть сделан в любой пиццерии в день посещения, все заказы в
-- день посещения нужно проверять на совпадение пиццерии.
-- Условия задачи расплывчаты. Я считаю, что метрика, которая исключит пиццерию A,
-- если Андрей хоть раз, когда и как угодно сделал в ней заказ,
-- не имеет практического смысла. С другой стороны, если клиент периодически посещает пиццерию
-- и ничего не заказывает - сигнал к проверке процессов в филиале/пиццерии.