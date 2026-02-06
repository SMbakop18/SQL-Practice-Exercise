-- Write a CTE called top_gold_winter to find the top 5 gold-medal-winning countries for Winter Olympics.

WITH top_gold_winter AS 
(SELECT country, COUNT(gold) AS num_gold_wins
FROM winter_games
INNER JOIN countries
ON winter_games.country_id = countries.id
GROUP BY country
ORDER BY num_gold_wins DESC 
LIMIT 5);

-- Query the CTE to select countries and their medal counts where gold medals won are ≥ 5.

WITH top_gold_winter AS 
(SELECT country, COUNT(gold) AS num_gold_wins
FROM winter_games
LEFT JOIN countries
ON winter_games.country_id = countries.id
GROUP BY country
ORDER BY num_gold_wins DESC 
LIMIT 5)
SELECT country, num_gold_wins
FROM top_gold_winter
WHERE num_gold_wins::numeric >= 5;

-- Write a CTE called tall_athletes to find athletes taller than the average height for athletes in the database.

WITH tall_athletes AS 
(SELECT *
FROM athletes
WHERE height::NUMERIC > (SELECT AVG(height) AS avg_height FROM athletes))

-- Query the CTE to return only female athletes over age 30 who meet the criteria.

WITH tall_athletes AS 
(SELECT *
FROM athletes
WHERE height::numeric > (SELECT AVG(height) AS avg_height FROM athletes))
SELECT *
FROM tall_athletes
WHERE gender = 'F' AND age::numeric > 30;

-- Write a CTE called tall_over30_female_athletes for the results of Exercise 2.

WITH tall_over30_female_athletes AS (
SELECT *
FROM tall_athletes
WHERE tall_athletes.gender = 'F' AND tall_athletes.age::numeric > 30

-- Query the CTE to find the average weight of these athletes.

WITH tall_athletes AS (
SELECT *
FROM athletes
WHERE height::numeric > (SELECT AVG(height) AS avg_height FROM athletes)
),
tall_over30_female_athletes AS (
SELECT *
FROM tall_athletes
WHERE tall_athletes.gender = 'F' AND tall_athletes.age::numeric > 30
)
SELECT ROUND( AVG (weight),2) AS avg_weight
FROM tall_over30_female_athletes;

		-- OR 

WITH tall_over30_female_athletes AS (
SELECT *
FROM athletes
WHERE height > (SELECT AVG(height) FROM athletes) AND gender = 'F' AND age >30
)

SELECT ROUND( AVG (weight),2) AS avg_weight
FROM tall_over30_female_athletes;