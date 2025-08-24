/* THIS SECTION IS FOR QUERIES */

SELECT *
FROM layoffs_staging;

/*Which company had the highest number of layoffs? */

SELECT company, SUM(total_laid_off) AS highest_number_of_laid_off_in_total
FROM layoffs_staging
GROUP BY company
ORDER BY 2 DESC
LIMIT 1;

/* Which industries were most affected by layoffs overall?
Here, we can see that the most affected industries by layoffs are Hardware, Consumer and Other. */

SELECT industry, AVG(total_laid_off) AS avg_layoffs
FROM layoffs_staging
GROUP BY industry
ORDER BY 2 DESC;

/*Which countries had the highest layoffs?
Here we can see that the country with the highest layoffs is United States.*/

SELECT country, SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging
GROUP BY country
ORDER BY 2 DESC;

/* Is there a correlation between funds raised and layoffs? (e.g., do companies that raised more lay off more employees?)
From what we can see, there is no correlation between funds raised and layoffs. */

SELECT company, total_laid_off, funds_raised_millions
FROM layoffs_staging
WHERE total_laid_off IS NOT NULL
AND funds_raised_millions IS NOT NULL
ORDER BY 3 DESC;

/* What month/year had the most layoffs globally?
The month January had the most layoffs and the year 2022 had the most layoffs. */

SELECT DISTINCT SUBSTRING(`date`,1,4), SUM(total_laid_off) AS total_yearly_layoff
FROM layoffs_staging
GROUP BY SUBSTRING(`date`,1,4)
ORDER BY 2 DESC;

SELECT DISTINCT SUBSTRING(`date`,6,2), SUM(total_laid_off) AS total_monthly_layoff
FROM layoffs_staging
GROUP BY SUBSTRING(`date`,6,2)
ORDER BY 2 DESC;

/* Which city had the highest layoffs?
SF Bay Arean had the highest layoffs.*/

SELECT location, SUM(total_laid_off)
FROM layoffs_staging
GROUP BY location
ORDER BY 2 DESC;

/*Which companies laid off 100% of their employees?
The companies below laid off 100% of their employees.*/

SELECT company, percentage_laid_off
FROM layoffs_staging
WHERE percentage_laid_off = 1;

/* Top 5 companies with the highest layoffs in the U.S.
The top 5 companies with the highest layoffs in the US are Amazon, Google, Meta, Salesforce and Microsoft.*/

SELECT company,country, SUM(total_laid_off)
FROM layoffs_staging
GROUP BY company, country
HAVING country = 'United States'
AND SUM(total_laid_off) IS NOT NULL
ORDER BY 3 DESC
LIMIT 5;

/*Average percentage of layoffs across industries—who’s most at risk?
The industry thats most at risk depending on the average layoffs is Aerospace industry 
And the least at risk industry is Manusfacturing.*/

SELECT industry, AVG(percentage_laid_off) AS avg_layoffs
FROM layoffs_staging
GROUP BY industry
HAVING industry IS NOT NULL
ORDER BY 2 DESC;
