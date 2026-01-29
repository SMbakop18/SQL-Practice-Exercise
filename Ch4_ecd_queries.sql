SELECT COUNT(*) AS total_rows
FROM athletes;
SELECT COUNT(DISTINCT id) AS distinct_athlete_ids
FROM athletes;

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


SELECT COUNT(DISTINCT country)
FROM countries 
FULL JOIN country_stats
ON countries.id = country_stats.country_id;

