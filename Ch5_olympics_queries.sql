-- Write a query to list all athlete names who participated in the Summer or Winter Olympics. Ensure no duplicates appear in the final table using a set theory clause.

SELECT name
FROM summer_games
LEFT JOIN athletes
ON summer_games.athlete_id = athletes.id
UNION 
SELECT name
FROM winter_games
LEFT JOIN athletes
ON winter_games.athlete_id = athletes.id;

-- Write a query to retrieve country_id and country_name for countries in the Summer Olympics.

SELECT DISTINCT (country_id), country AS country_name
FROM summer_games
INNER JOIN countries
ON summer_games.country_id = countries.id
ORDER BY country_id ASC;

-- Add a JOIN to include the country’s 2016 population and exclude the country_id from the SELECT statement.

SELECT country AS country_name, pop_in_millions 
FROM summer_games
LEFT JOIN countries
ON summer_games.country_id = countries.id
LEFT JOIN country_stats
USING(country_id)
WHERE country_stats.year = '2016-01-01'
ORDER BY country_name ASC;

-- Repeat the process for the Winter Olympics.

SELECT country AS country_name, pop_in_millions 
FROM winter_games
LEFT JOIN countries
ON winter_games.country_id = countries.id
LEFT JOIN country_stats
USING(country_id)
WHERE country_stats.year = '2016-01-01'
ORDER BY country_name ASC;

-- Use a set theory clause to combine the results.

SELECT country AS country_name, pop_in_millions 
FROM summer_games
LEFT JOIN countries
ON summer_games.country_id = countries.id
LEFT JOIN country_stats
USING(country_id)
UNION
SELECT country AS country_name, pop_in_millions 
FROM winter_games
LEFT JOIN countries
ON winter_games.country_id = countries.id
LEFT JOIN country_stats
USING(country_id)
WHERE country_stats.year = '2016-01-01'
ORDER BY country_name ASC;

-- Return the country_name and region for countries present in the countries table but not in the winter_games table.(Hint: Use a set theory clause where the top query doesn’t involve a JOIN, but the bottom query does.)

SELECT country AS country_name, region
FROM countries
EXCEPT
SELECT country AS country_name, region
FROM winter_games
LEFT JOIN countries
ON winter_games.country_id = countries.id;

