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

SELECT country, SUM(bronze) .bronze) AS total_bronze
FROM countries
LEFT JOIN summer_games ON countries.id = summer_games.country_id
LEFT JOIN winter_games ON countries.id = winter_games.country_id
ORDER BY (summer_games.bronze + winter_games.bronze) IS NULL, total_bronze DESC;

-- Adjust the query to only return the country with the most bronze medals

SELECT country,(summer_games.bronze + winter_games.bronze) AS total_bronze
FROM countries
LEFT JOIN summer_games ON countries.id = summer_games.country_id
LEFT JOIN winter_games ON countries.id = winter_games.country_id
ORDER BY (summer_games.bronze + winter_games.bronze) IS NULL, total_bronze DESC
LIMIT 1;

-- Calculate the average population in the country_stats table for countries in the winter_games. This will require 2 joins.

SELECT country, AVG(pop_in_millions) AS avg_population
FROM country_stats
INNER JOIN countries ON countries.id = country_stats.country_id
WHERE country_id IN (SELECT DISTINCT winter_games.country_id
FROM winter_games) 
GROUP BY country;

-- Identify countries where the population decreased from 2000 to 2006.

SELECT country, cs_2000.pop_in_millions AS population_2000, cs_2004.pop_in_millions AS population_2004
FROM country_stats AS cs_2000
INNER JOIN country_stats AS cs_2004
USING (country_id)
INNER JOIN countries 
ON countries.id = cs_2000.country_id
WHERE cs_2000.year ILIKE '2000%'
AND cs_2004.year ILIKE '2006%'
AND cs_2004.pop_in_millions < cs_2000.pop_in_millions;


SELECT *
FROM winter_games 
ORDER BY YEAR DESC;

SELECT *
FROM country_stats
ORDER BY YEAR DESC;