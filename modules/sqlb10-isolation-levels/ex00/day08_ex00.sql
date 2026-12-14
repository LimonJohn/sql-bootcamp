-- Session #1
-- Transaction experiment with two sessions.
BEGIN;
UPDATE pizzeria SET rating = 5 WHERE name = 'Pizza Hut';
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
SELECT CURRENT_DATE, CURRENT_TIME::time;

-- Session #2
-- Проверь, что ты *не* видишь этих изменений в session #2.
SELECT CURRENT_DATE, CURRENT_TIME::time;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- Session #1
-- Опубликуй свои изменения для всех параллельных сеансов (сделай COMMIT).
COMMIT;
SELECT CURRENT_DATE, CURRENT_TIME::time;

-- Session #2
-- Проверь, что теперь ты видишь эти изменения в Session #2.
SELECT CURRENT_DATE, CURRENT_TIME::time;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';