.import --csv meteorites.csv meteorites_temp

UPDATE
    meteorites_temp
SET
    mass = NULL
WHERE
    id IN (
    SELECT
        id
    FROM
        meteorites_temp
    WHERE
        mass = ''
);

UPDATE
    meteorites_temp
SET
    YEAR = NULL
WHERE
    id IN (
    SELECT
        id
    FROM
        meteorites_temp
    WHERE
        YEAR = ''
);

UPDATE
    meteorites_temp
SET
    lat = NULL
WHERE
    id IN (
    SELECT
        id
    FROM
        meteorites_temp
    WHERE
        lat = ''
);

UPDATE
    meteorites_temp
SET
    long = NULL
WHERE
    id IN (
    SELECT
        id
    FROM
        meteorites_temp
    WHERE
        long = ''
);

UPDATE
    meteorites_temp
SET
    mass = (
    SELECT
        ROUND(mass, 2)
    FROM
        meteorites_temp
);

UPDATE
    meteorites_temp
SET
    lat = (
    SELECT
        ROUND(lat, 2)
    FROM
        meteorites_temp
);

UPDATE
    meteorites_temp
SET
    long = (
    SELECT
        ROUND(long, 2)
    FROM
        meteorites_temp
);

CREATE TABLE "meteorites" (
    "id" INTEGER,
    "name" TEXT NOT NULL,
    "class" TEXT NOT NULL,
    "mass" NUMERIC,
    "discovery" TEXT NOT NULL CHECK("discovery" IN ('Fell', 'Found')),
    "year" NUMERIC,
    "lat" NUMERIC,
    "long" NUMERIC,
    PRIMARY KEY("id")
);

INSERT
    INTO
    meteorites (name,
    class,
    mass,
    discovery,
    YEAR,
    lat,
    long)
SELECT
    name,
    class,
    mass,
    discovery,
    YEAR,
    lat,
    long
FROM
    meteorites_temp
WHERE
    nametype != 'Relict'
ORDER BY
    YEAR,
    name;
