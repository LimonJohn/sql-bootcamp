ALTER TABLE person_discounts
    ADD CONSTRAINT ch_nn_person_id CHECK (person_id IS NOT NULL),
    ADD CONSTRAINT ch_nn_pizzeria_id CHECK (pizzeria_id IS NOT NULL),
    ADD CONSTRAINT ch_nn_discount CHECK (discount IS NOT NULL),
    ALTER COLUMN discount SET DEFAULT 0,
    ADD CONSTRAINT ch_range_discount CHECK (discount >= 0 AND discount <= 100);

-- Вывод \d+ person_discounts:
--                                              Table "public.person_discounts"
--    Column    |     Type     | Collation | Nullable | Default | Storage | Compression | Stats target | Description
-- -------------+--------------+-----------+----------+---------+---------+-------------+--------------+-------------
--  id          | bigint       |           | not null |         | plain   |             |              |
--  person_id   | bigint       |           | not null |         | plain   |             |              |
--  pizzeria_id | bigint       |           | not null |         | plain   |             |              |
--  discount    | numeric(3,1) |           | not null | 0       | main    |             |              |
-- Indexes:
--     "person_discounts_pkey" PRIMARY KEY, btree (id)
--     "idx_person_discounts_unique" UNIQUE, btree (person_id, pizzeria_id)
-- Check constraints:
--     "ch_nn_discount" CHECK (discount IS NOT NULL)
--     "ch_nn_person_id" CHECK (person_id IS NOT NULL)
--     "ch_nn_pizzeria_id" CHECK (pizzeria_id IS NOT NULL)
--     "ch_range_discount" CHECK (discount >= 0::numeric AND discount <= 100::numeric)
-- Foreign-key constraints:
--     "fk_person_discounts_person_id" FOREIGN KEY (person_id) REFERENCES person(id)
--     "fk_person_discounts_pizzeria_id" FOREIGN KEY (pizzeria_id) REFERENCES pizzeria(id)