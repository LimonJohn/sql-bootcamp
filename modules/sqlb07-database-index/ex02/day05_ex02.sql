CREATE INDEX idx_person_name ON person(UPPER(name));

EXPLAIN ANALYZE
SELECT name
FROM person
WHERE UPPER(name) = 'Anna';

-- "QUERY PLAN"
-- "Index Scan using idx_person_name on person  (cost=0.14..8.15 rows=1 width=32) (actual time=0.013..0.013 rows=0 loops=1)"
-- "  Index Cond: (upper((name)::text) = 'Anna'::text)"
-- "Planning Time: 0.050 ms"
-- "Execution Time: 0.026 ms"