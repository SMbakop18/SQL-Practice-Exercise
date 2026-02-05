-- Display Country name, 4-digit year, count of Nobel prize winners (where the count is ≥ 1), and country size:
-- Large: Population > 100 million
-- Medium: Population between 50 and 100 million (inclusive)
-- Small: Population < 50 million
-- Sort results so that the country and year with the largest number of Nobel prize winners appear at the top.
-- Export the results as a CSV file.
-- Use Excel to create a chart effectively communicating the findings.

SELECT country, COUNT(nobel_prize_winners) 
FROM countries
INNER JOIN country_stats
ON countries.id = country_stats.country_id
WHERE nobel_prize_winners >= 1
CASE
WHERE

-- Create the output below that shows a row for each country and each year. Use COALESCE() to display unknown when the gdp is NULL.

SELECT *
FROM country_stats
