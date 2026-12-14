-- Session #1
SHOW TRANSACTION ISOLATION LEVEL;
BEGIN;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
SELECT CURRENT_DATE, CURRENT_TIME::time;

-- Session #2
SELECT CURRENT_DATE, CURRENT_TIME::time;
SHOW TRANSACTION ISOLATION LEVEL;
BEGIN;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- Session #1
UPDATE pizzeria SET rating = 4 WHERE name = 'Pizza Hut';
SELECT CURRENT_DATE, CURRENT_TIME::time;

-- Session #2
SELECT CURRENT_DATE, CURRENT_TIME::time;
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';

-- Session #1
COMMIT;
SELECT CURRENT_DATE, CURRENT_TIME::time;

-- Session #2
SELECT CURRENT_DATE, CURRENT_TIME::time;
COMMIT;

-- Session #1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
SELECT CURRENT_DATE, CURRENT_TIME::time;

-- Session #2
SELECT CURRENT_DATE, CURRENT_TIME::time;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';