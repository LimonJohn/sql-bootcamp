CREATE OR REPLACE FUNCTION fnc_person_visits_and_eats_on_date(
    pperson VARCHAR DEFAULT 'Dmitriy',
    pprice NUMERIC DEFAULT 500,
    pdate DATE DEFAULT '2022-01-08'
)
RETURNS TABLE(pizzeria_name VARCHAR) AS $$
BEGIN
    RETURN QUERY 
        SELECT DISTINCT pz.name
        FROM person_visits pv 
        JOIN pizzeria pz ON pv.pizzeria_id = pz.id
        JOIN menu m ON pv.pizzeria_id = m.pizzeria_id
            AND m.price < $2
        JOIN person p ON pv.person_id = p.id
            AND p.name = $1
        WHERE pv.visit_date= $3;
END;
$$ LANGUAGE plpgsql;

SELECT * FROM fnc_person_visits_and_eats_on_date(pprice := 800);
SELECT * FROM fnc_person_visits_and_eats_on_date(
    pperson := 'Anna',
    pprice := 1300,
    pdate := '2022-01-01'
);