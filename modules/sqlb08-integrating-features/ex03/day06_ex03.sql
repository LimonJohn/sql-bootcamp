SET enable_seqscan = OFF;

CREATE UNIQUE INDEX IF NOT EXISTS idx_person_discounts_unique ON person_discounts(person_id, pizzeria_id);

EXPLAIN ANALYZE
SELECT *
FROM person_discounts
WHERE person_id = 1 AND pizzeria_id = 1;

-- "Index Scan using idx_person_discounts_unique on person_discounts  (cost=0.14..8.15 rows=1 width=36) (actual time=0.164..0.166 rows=1 loops=1)"
-- "  Index Cond: ((person_id = 1) AND (pizzeria_id = 1))"
-- "Planning Time: 0.169 ms"
-- "Execution Time: 0.179 ms"