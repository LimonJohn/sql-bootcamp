CREATE VIEW v_symmetric_union AS
WITH 
    R AS (
        SELECT person_id FROM person_visits
        WHERE visit_date = '2022-01-02'
    ),
    S AS (
        SELECT person_id FROM person_visits
        WHERE visit_date = '2022-01-06'
    ),
    R_minus_S AS (
        SELECT person_id FROM R 
        EXCEPT ALL
        SELECT person_id FROM S
    ),
    S_minus_R AS (
        SELECT person_id FROM S 
        EXCEPT ALL
        SELECT person_id FROM R
    )
SELECT person_id FROM R_minus_S 
UNION ALL
SELECT person_id FROM S_minus_R
ORDER BY person_id ASC;

-- SELECT * FROM v_symmetric_union;