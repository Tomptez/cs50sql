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

select * from addresses where id='value';

--2 Finnegan Street;

--The letter is a congratulatory note—a cheery little paper hug from me to her, to celebrate this big move of hers

-- Anneke. I live over at 900 Somerville Avenue