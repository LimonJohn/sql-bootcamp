CREATE UNIQUE INDEX idx_menu_unique ON menu(pizzeria_id, pizza_name);

EXPLAIN ANALYZE
SELECT pizzeria_id, pizza_name
FROM menu
WHERE pizzeria_id = 1 AND pizza_name = 'cheese pizza'

-- "QUERY PLAN"
-- "Index Only Scan using idx_menu_unique on menu  (cost=0.14..8.16 rows=1 width=40) (actual time=0.021..0.022 rows=1 loops=1)"
-- "  Index Cond: ((pizzeria_id = 1) AND (pizza_name = 'cheese pizza'::text))"
-- "  Heap Fetches: 1"
-- "Planning Time: 0.281 ms"
-- "Execution Time: 0.033 ms"