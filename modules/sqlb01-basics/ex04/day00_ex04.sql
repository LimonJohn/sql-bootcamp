SELECT
    CONCAT(
        pn.name, 
        ' (age:', pn.age,
        ',gender:''', pn.gender, '''',
	    ',address:''', pn.address, ''')'
) AS person_information
FROM person AS pn
ORDER BY person_information ASC;