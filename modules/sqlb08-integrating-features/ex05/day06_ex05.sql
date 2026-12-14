COMMENT ON TABLE person_discounts 
    IS 'Information about personal discounts in each pizzeria';
COMMENT ON COLUMN person_discounts.id 
    IS 'Unique id of each table entry';
COMMENT ON COLUMN person_discounts.person_id 
    IS 'Identifier of the person';
COMMENT ON COLUMN person_discounts.pizzeria_id 
    IS 'Identifier of the pizzeria';
COMMENT ON COLUMN person_discounts.discount 
    IS 'Discount percentage (0-100%) for a person in a specific pizzeria';