SELECT *
FROM population;

Population Categorization:

-- Using the population table, write a query that selects the county, 2017 population, and uses a case statement to characterize the 2017 population (call this pop_category) according to the following business rule:
-- high population greater than or equal to 500,000.
-- medium population between 100,000 to 500,000.
-- low population less than or equal to 100,000.

SELECT county, 
population,
CASE
	WHEN population >= 500000 THEN 'high population'
	WHEN population > 100000 AND population < 500000 THEN 'medium population'
	ELSE 'low population'
END AS pop_category
FROM population
WHERE year = 2017;

Startup Classification:

-- Write a query that selects the company, landed date, number of new jobs, and a case statement to classify observations (rows) in the table where the project type is New Startup according to the following business rule:
-- small startup for fewer than 50 jobs.
-- midsize startup for 50 to 100 jobs.
-- large startup for more than 100 jobs.


SELECT company, landed, new_jobs,
CASE
WHEN new_jobs >= 100 THEN 'large startup'
WHEN new_jobs BETWEEN 50 AND 100 THEN 'midsize startup'
ELSE 'small startup'
END AS pop_category
FROM ecd
WHERE project_type = 'New Startup';

-- Write a query using the population table to find the total population for 2010 and 2017, labeled as Total_Pop_2010 and Total_Pop_2017.

SELECT
SUM(CASE WHEN year = 2010 THEN population ELSE 0 END) AS Total_Pop_2010,
SUM(CASE WHEN year = 2017 THEN population ELSE 0 END) AS Total_Pop_2017
FROM population;