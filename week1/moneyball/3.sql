SELECT
    per.YEAR,
    per.HR
FROM
    performances AS per
WHERE
    per.player_id = (
    SELECT
        p.id
    FROM
        players AS p
    WHERE
        p.first_name = 'Ken'
        AND p.last_name = 'Griffey'
    ORDER BY
        p.birth_year DESC
    LIMIT 1)
ORDER BY
    per."year" DESC;