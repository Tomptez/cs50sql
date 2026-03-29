SELECT
    recipient
FROM
    (
    SELECT
        COUNT(*) AS count,
        u.username AS recipient,
        u.id AS id
    FROM
        messages m
    JOIN users AS u ON
        u.id = m.to_user_id
    GROUP BY
        m.to_user_id
    ORDER BY
        count DESC)
LIMIT
    1;
