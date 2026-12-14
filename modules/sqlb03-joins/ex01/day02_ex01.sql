SELECT series_timestamp::date AS missing_date
FROM generate_series(
    '2022-01-01'::date, '2022-01-10'::date, '1 day'::interval
) AS series_timestamp
LEFT JOIN person_visits AS pv
    ON series_timestamp = pv.visit_date
    AND (pv.person_id = 1 OR pv.person_id = 2)
WHERE pv.person_id is NULL
ORDER BY missing_date ASC;