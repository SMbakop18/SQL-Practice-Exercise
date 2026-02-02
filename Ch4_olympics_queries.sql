-- How many rows are in the athletes table? 

SELECT COUNT(*) AS total_rows
FROM athletes;

-- How many distinct athlete ids?

SELECT COUNT(DISTINCT id) AS distinct_athlete_ids
FROM athletes;

-- Which years are represented in the summer_games, winter_games, and country_stats tables?

SELECT DISTINCT year FROM summer_games;
SELECT DISTINCT year FROM winter_games;
SELECT DISTINCT year FROM country_stats;


SELECT 'summer_games' AS summer_games_year, year
FROM summer_games
GROUP BY year

UNION ALL

SELECT 'winter_games' AS winter_games_year, year
FROM winter_games
GROUP BY year

UNION ALL

SELECT 'country_stats' AS table_name, country_stats, year
FROM country_stats
GROUP BY year
ORDER BY table_name, year;


-- How many distinct countries are represented in the countries and country_stats table?


SELECT COUNT(DISTINCT id)
FROM countries; 

SELECT COUNT(DISTINCT country_id)
FROM country_stats;

SELECT COUNT(DISTINCT country)
FROM countries 
INNER JOIN country_stats
ON countries.id = country_stats.country_id;


-- How many distinct events are in the winter_games and summer_games table?

SELECT COUNT(DISTINCT event)
FROM winter_games;

SELECT COUNT(DISTINCT event)
FROM summer_games

SELECT COUNT(DISTINCT event)
FROM winter_games
FULL JOIN summer_games
USING (event);

-- Count the number of athletes who participated in the summer games for each country. Your output should have country name and number of athletes in their own columns. 

SELECT country, COUNT (DISTINCT athlete_id) AS total_athletes
FROM countries
LEFT JOIN summer_games
ON summer_games.country_id = countries.id
GROUP BY Country
ORDER BY total_athletes;

-- Did any country have no athletes?

SELECT country, COUNT (athlete_id) AS num_athletes
FROM summer_games
INNER JOIN countries
ON summer_games.country_id = countries.id
WHERE athlete_id = 0
GROUP BY Country;

-- Write a query to list countries by total bronze medals, with the highest totals at the top and nulls at the bottom.

SELECT country, SUM(bronze) AS total_bronze
FROM countries
LEFT JOIN summer_games ON countries.id = summer_games.country_id
GROUP BY country
ORDER BY total_bronze DESC NULLS LAST;

-- Adjust the query to only return the country with the most bronze medals


SELECT country, SUM(bronze) AS total_bronze
FROM countries
LEFT JOIN summer_games ON countries.id = summer_games.country_id
GROUP BY country
ORDER BY total_bronze DESC NULLS LAST
LIMIT 1;

-- Calculate the average population in the country_stats table for countries in the winter_games. This will require 2 joins.

SELECT country, AVG(pop_in_millions::NUMERIC) AS avg_pop
FROM winter_games
INNER JOIN countries 
ON countries.id = winter_games.country_id
INNER JOIN country_stats 
ON countries.id = country_stats.country_id 
GROUP BY country
ORDER BY avg_pop DESC;

-- Identify countries where the population decreased from 2000 to 2006.

SELECT country, a.year, a.pop_in_millions, b.year, b.pop_in_millions 
FROM country_stats AS a
INNER JOIN country_stats AS b
USING (country_id)
INNER JOIN countries 
ON countries.id = a.country_id
WHERE a.year = '2000-01-01' AND b.year = '2006-01-01'
AND a.pop_in_millions::NUMERIC > b.pop_in_millions::NUMERIC;

