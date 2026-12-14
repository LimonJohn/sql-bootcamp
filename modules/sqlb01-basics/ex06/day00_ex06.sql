SELECT (
    SELECT pn.name
	FROM person AS pn
	WHERE pn.id = po.person_id
) AS name,
(
    SELECT pn.name
    FROM person AS pn
    WHERE pn.id = po.person_id
) = 'Denis' AS check_name
FROM person_order AS po
WHERE (
    po.menu_id = 13 
	OR po.menu_id = 14 
	OR po.menu_id = 18
) AND po.order_date = '2022-01-07';