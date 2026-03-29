CREATE VIEW june_vacancies AS
SELECT listings.id, property_type, host_name, COUNT(*) AS days_vacant
FROM listings
JOIN availabilities
ON availabilities.listing_id = listings.id
WHERE available IS 'TRUE'
AND date >= "2023-06-01" AND date < "2023-07-01"
GROUP BY listings.id;
