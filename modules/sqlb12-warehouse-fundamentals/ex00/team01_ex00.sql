WITH 
-- Последний курс для каждой валюты
last_currency_rate AS (
    SELECT DISTINCT ON (c.id) 
        c.id,
        c.name,
        c.rate_to_usd,
        c.updated
    FROM currency c
    ORDER BY c.id, c.updated DESC
),
-- Агрегация балансов по пользователям, типам и валютам
balance_agg AS (
    SELECT 
        b.user_id,
        b.type,
        b.currency_id,
        SUM(b.money) AS volume
    FROM balance b
    GROUP BY b.user_id, b.type, b.currency_id
)
SELECT 
    COALESCE(u.name, 'not defined') AS name,
    COALESCE(u.lastname, 'not defined') AS lastname,
    ba.type,
    ba.volume,
    COALESCE(lcr.name, 'not defined') AS currency_name,
    COALESCE(lcr.rate_to_usd, 1) AS last_rate_to_usd,
    ba.volume * COALESCE(lcr.rate_to_usd, 1) AS total_volume_in_usd
FROM balance_agg ba
LEFT JOIN "user" u ON ba.user_id = u.id
LEFT JOIN last_currency_rate lcr ON ba.currency_id = lcr.id
ORDER BY name DESC, lastname ASC, type ASC;
