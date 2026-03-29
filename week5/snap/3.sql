SELECT
    id
FROM
    (
    SELECT
        COUNT(*) AS count,
        u2.username AS recipient ,
        u2.id AS id
    FROM
        users u
    JOIN messages AS m ON
        u.id = m.from_user_id
    JOIN users AS u2 ON
        u2.id = m.to_user_id
    WHERE
        u.username = 'creativewisdom377'
    GROUP BY
        m.to_user_id
    ORDER BY
        count DESC
    LIMIT
    3);
