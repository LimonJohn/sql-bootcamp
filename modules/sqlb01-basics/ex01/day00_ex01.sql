SELECT pn.name,
       pn.age
FROM person AS pn
WHERE pn.address = 'Kazan' AND pn.gender = 'female'
ORDER BY pn.name;