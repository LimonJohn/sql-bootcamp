SELECT object_name
FROM (
    SELECT p.name AS object_name, 1 AS ord
    FROM person AS p
    UNION ALL
    SELECT m.pizza_name AS object_name, 2 AS ord
    FROM menu AS m
)
ORDER BY ord, object_name;