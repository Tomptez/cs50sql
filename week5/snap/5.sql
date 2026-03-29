SELECT
    f.friend_id
FROM
    users u
JOIN friends f ON
    u.id = f.user_id
WHERE
    u.username = 'lovelytrust487'
INTERSECT

SELECT
    f.friend_id
FROM
    users u
JOIN friends f ON
    u.id = f.user_id
WHERE
    u.username = 'exceptionalinspiration482'
