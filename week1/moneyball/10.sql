SELECT
    first_name,
    last_name,
    salary,
    HR,
    p."year"
FROM
    performances AS p
JOIN salaries AS s ON
    p.player_id = s.player_id
    AND p."year" = s."year"
JOIN players AS pl ON
    p.player_id = pl.id
ORDER BY
    pl.id ASC, p."year" DESC, HR DESC, salary DESC;