
-- *** The Lost Letter ***
-- First I try to identify the package. The result is empty
SELECT p.id, contents, afrom.address AS "From Address", ato.address AS "To Address"
	FROM packages p
	JOIN addresses afrom ON p.from_address_id = afrom.id
	JOIN addresses ato ON p.to_address_id = ato.id
	WHERE "From Address"
		LIKE '900 Sommerville Avenue'
		AND "To Address" LIKE '2 Finnegan Street';

-- I try it from only the from address, empty as well
SELECT p.id, contents, afrom.address AS "From Address", ato.address AS "To Address"
	FROM packages p
	JOIN addresses afrom ON p.from_address_id = afrom.id
	JOIN addresses ato ON p.to_address_id = ato.id
	WHERE
        "From Address" LIKE '900 Sommerville Avenue';

-- Using only a partial From address, I find the package with a slightly different address
SELECT p.id, contents, afrom.address AS "From Address", ato.address AS "To Address"
	FROM packages p
	JOIN addresses afrom ON p.from_address_id = afrom.id
	JOIN addresses ato ON p.to_address_id = ato.id
	WHERE
        "From Address" LIKE '%ville Avenue';

-- Check the scans for the package id
SELECT * FROM scans s
	LEFT JOIN addresses a
	ON s.address_id = a.id
	WHERE package_id = 384;


-- *** The Devious Delivery ***
-- CHecking for packages without From address
SELECT * FROM packages p
	JOIN addresses ato
	ON p.to_address_id = ato.id
	WHERE from_address_id IS NULL;

-- Check in the scans
SELECT * FROM scans s
	JOIN addresses a
	ON a.id = s.address_id
	WHERE s.package_id = 5098;

-- *** The Forgotten Gift ***
-- Identify the package
SELECT p.id, contents, afrom.address AS "From Address", ato.address AS "To Address"
	FROM packages p
	JOIN addresses afrom ON p.from_address_id = afrom.id
	JOIN addresses ato ON p.to_address_id = ato.id
	WHERE
		"From Address" LIKE '109 Tileston Street';

-- Check the scan and the drivers
SELECT * FROM scans s
	JOIN addresses a
	ON a.id = s.address_id
	JOIN packages p
	ON p.id = s.package_id
	JOIN drivers d ON s.driver_id = d.id
	WHERE s.package_id = (
        SELECT p.id
        FROM packages p
        JOIN addresses afrom ON p.from_address_id = afrom.id
        JOIN addresses ato ON p.to_address_id = ato.id
        WHERE
            afrom.address LIKE '109 Tileston Street');
