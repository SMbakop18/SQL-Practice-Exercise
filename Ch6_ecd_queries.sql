-- Find which county had the most months with unemployment rates above the state average:

-- Write a query to calculate the state average unemployment rate.
SELECT AVG(value) AS avg_unemploy_rate
FROM unemployment;

-- Use this query in the WHERE clause of an outer query to filter for months above the average.

SELECT*
FROM unemployment
WHERE value > (SELECT AVG(value) AS avg_unemploy_rate
FROM unemployment)
ORDER BY value DESC;

-- Use Select to count the number of months each county was above the average. Which country had the most?

SELECT county, COUNT(period) AS total_months
FROM unemployment
WHERE value > (SELECT AVG(value) AS avg_unemploy_rate
FROM unemployment)
GROUP BY  county
ORDER BY total_months DESC;

-- Find the average number of jobs created for each county based on projects involving the largest capital investment by each company:

-- Write a query to find each company’s largest capital investment, returning the company name along with the relevant capital investment amount for each.

SELECT company, MAX(capital_investment) AS company_max_invest
FROM ecd
GROUP BY company;

-- Use this query in the FROM clause of an outer query, alias it, and join it with the original table.

SELECT *
FROM (SELECT company, MAX(capital_investment) AS 		company_max_invest
	FROM ecd
	GROUP BY company) AS max_capital_invest
INNER JOIN ecd
	ON (max_capital_invest.company = ecd.company) 		AND 					max_capital_invest.company_max_invest=ecd.capital_investment;

-- Adjust the SELECT clause to calculate the average number of jobs created by county.
SELECT county, ROUND(AVG(new_jobs),2) AS total_jobs
FROM (SELECT company, MAX(capital_investment) AS 		company_max_invest
	FROM ecd
	GROUP BY company) AS max_capital_invest
INNER JOIN ecd
	ON (max_capital_invest.company = ecd.company) 		AND 					(max_capital_invest.company_max_invest=ecd.capital_investment)
GROUP BY county;
	

-- OR

SELECT county, ROUND(AVG(new_jobs),2) AS total_jobs
FROM ecd e1
WHERE capital_investment = (SELECT MAX(capital_investment) 
FROM ecd e2
WHERE e1.company = e2.company)
GROUP BY county;



