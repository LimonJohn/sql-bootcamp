CREATE TABLE IF NOT EXISTS road(
    point1 VARCHAR NOT NULL,
    point2 VARCHAR NOT NULL,
    cost INTEGER
);

INSERT INTO road(point1, point2, cost)
VALUES
    ('a', 'b', 10),
    ('b', 'a', 10),
    ('a', 'c', 15),
    ('c', 'a', 15),
    ('a', 'd', 20),
    ('d', 'a', 20),
    ('b', 'c', 35),
    ('c', 'b', 35),
    ('b', 'd', 25),
    ('d', 'b', 25),
    ('c', 'd', 30),
    ('d', 'c', 30);

WITH RECURSIVE all_paths(tour, last_city, total_cost, count_cities) AS (
    SELECT CONCAT(r.point1, ',', r.point2) AS tour, 
           r.point2 AS last_city, 
           r.cost AS total_cost,
           2 AS count_cities
    FROM road r
    WHERE r.point1 = 'a'

    UNION

    SELECT CONCAT(ap.tour, ',', r.point2) AS tour,
           r.point2,
           ap.total_cost + r.cost  AS total_cost,
           ap.count_cities + 1 AS count_cities
    FROM all_paths ap
    JOIN road r ON ap.last_city = r.point1
    WHERE (POSITION(r.point2 IN ap.tour) = 0)
       OR (ap.count_cities = 4 AND r.point2 = 'a')
)
SELECT total_cost, 
       CONCAT('{', tour, '}') AS tour
FROM all_paths
WHERE count_cities = 5
  AND total_cost = (SELECT MIN(total_cost) 
                       FROM all_paths
                       WHERE count_cities = 5)
ORDER BY total_cost ASC, tour ASC;