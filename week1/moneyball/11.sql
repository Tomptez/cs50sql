SELECT
    pl.first_name,
    pl.last_name,
    salary / H AS "dollars per hit"
FROM
    performances AS p
JOIN salaries AS s ON
    s.player_id = p.player_id
    AND s."year" = p."year"
JOIN players AS pl ON
    p.player_id = pl.id
WHERE
    p."year" = 2001
    AND p.H IS NOT NULL
    AND p.H IS NOT 0
ORDER BY
    "dollars per hit" ASC, first_name, last_name
LIMIT 10;