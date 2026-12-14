SELECT *
FROM person_order AS po
WHERE MOD(po.id, 2) = 0
ORDER BY po.id;