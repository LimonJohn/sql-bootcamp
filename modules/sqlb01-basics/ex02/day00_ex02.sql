SELECT p.name AS pizzeria,
       p.rating
FROM pizzeria AS p
WHERE p.rating >= 3.5 AND p.rating <= 5
ORDER BY p.rating DESC;

SELECT p.name AS pizzeria,
       p.rating
FROM pizzeria AS p
WHERE p.rating BETWEEN 3.5 AND 5
ORDER BY p.rating DESC;