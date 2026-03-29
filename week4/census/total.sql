CREATE VIEW "total" AS
SELECT SUM(families) AS families, SUM(households) AS households, SUM(population) AS population, SUM(male) as male, SUM(female) AS female
FROM census;
