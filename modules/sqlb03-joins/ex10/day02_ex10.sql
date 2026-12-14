SELECT p1.name AS person_name1,
       p2.name AS person_name2,
       p1.address AS common_address
FROM person AS p1
CROSS JOIN person AS p2
WHERE p1.id > p2.id
  AND p1.address = p2.address
ORDER BY person_name1 ASC, person_name2 ASC, common_address ASC;