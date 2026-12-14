SET enable_seqscan = OFF;

EXPLAIN ANALYZE
SELECT m.pizza_name, pz.name
FROM menu m 
JOIN pizzeria pz ON m.pizzeria_id = pz.id
ORDER BY m.pizza_name ASC, pz.name DESC;

-- "QUERY PLAN"
-- "Sort  (cost=64.01..64.06 rows=19 width=64) (actual time=0.052..0.053 rows=19 loops=1)"
-- "  Sort Key: m.pizza_name, pz.name DESC"
-- "  Sort Method: quicksort  Memory: 25kB"
-- "  ->  Nested Loop  (cost=0.29..63.61 rows=19 width=64) (actual time=0.018..0.034 rows=19 loops=1)"
-- "        ->  Index Scan using idx_menu_pizzeria_id on menu m  (cost=0.14..12.42 rows=19 width=40) (actual time=0.011..0.014 rows=19 loops=1)"
-- "        ->  Index Scan using pizzeria_pkey on pizzeria pz  (cost=0.15..2.69 rows=1 width=40) (actual time=0.001..0.001 rows=1 loops=19)"
-- "              Index Cond: (id = m.pizzeria_id)"
-- "Planning Time: 0.242 ms"
-- "Execution Time: 0.072 ms"