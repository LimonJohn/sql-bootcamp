WITH 
    male_visits AS (
        SELECT pz.name AS pizzeria_name
        FROM person_visits AS pv
        INNER JOIN person AS p ON pv.person_id = p.id 
            AND p.gender = 'male'
        INNER JOIN pizzeria AS pz ON pv.pizzeria_id = pz.id
    ),
    female_visits AS (
        SELECT pz.name AS pizzeria_name
        FROM person_visits AS pv
        INNER JOIN person AS p ON pv.person_id = p.id 
            AND p.gender = 'female'
        INNER JOIN pizzeria AS pz ON pv.pizzeria_id = pz.id
    ),
    male_more_only AS (
        SELECT pizzeria_name FROM male_visits
        EXCEPT ALL
        SELECT pizzeria_name FROM female_visits
    ),
    female_more_only AS (
        SELECT pizzeria_name FROM female_visits
        EXCEPT ALL
        SELECT pizzeria_name FROM male_visits
    )
SELECT pizzeria_name FROM male_more_only
UNION ALL
SELECT pizzeria_name FROM female_more_only
ORDER BY pizzeria_name ASC;