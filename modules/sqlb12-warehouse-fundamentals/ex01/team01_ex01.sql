-- Добавление тестовых данных
INSERT INTO currency VALUES (100, 'EUR', 0.85, '2022-01-01 13:29');
INSERT INTO currency VALUES (100, 'EUR', 0.79, '2022-01-08 13:29');

-- Основной запрос
WITH 
-- Балансы с пользователями
balance_with_users AS (
    SELECT 
        b.user_id,
        b.money,
        b.updated AS balance_updated,
        b.currency_id,
        COALESCE(u.name, 'not defined') AS name,
        COALESCE(u.lastname, 'not defined') AS lastname
    FROM balance b
    LEFT JOIN "user" u ON b.user_id = u.id
),
-- Ближайший курс в прошлом или будущем для каждой записи баланса
nearest_rate AS (
    SELECT 
        bwu.*,
        c.name AS currency_name,
        c.rate_to_usd,
        ROW_NUMBER() OVER (
            PARTITION BY bwu.user_id, bwu.balance_updated, bwu.currency_id 
            ORDER BY 
                CASE 
                    WHEN c.updated <= bwu.balance_updated THEN 0 
                    ELSE 1 
                END,
                ABS(EXTRACT(EPOCH FROM (bwu.balance_updated - c.updated)))
        ) AS rn
    FROM balance_with_users bwu
    JOIN currency c ON bwu.currency_id = c.id
)
SELECT 
    name,
    lastname,
    currency_name,
    ROUND(money * rate_to_usd, 2) AS currency_in_usd
FROM nearest_rate
WHERE rn = 1
ORDER BY name DESC, lastname ASC, currency_name ASC;
