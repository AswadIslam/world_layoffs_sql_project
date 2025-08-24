/*THIS SECTION IS FOR DATA CLEANING
1. Create a staging table
2. Remove duplicates
3. Standardizing data
4. Find and Remove NULLS.
*/

SELECT *
FROM world_layoffs.layoffs;

CREATE TABLE `layoffs_staging` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SELECT *
FROM layoffs_staging;

INSERT INTO layoffs_staging
SELECT *, 
ROW_NUMBER() OVER(PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) AS row_num 
FROM layoffs;

SELECT *
FROM layoffs_staging
WHERE row_num > 1;

DELETE
FROM layoffs_staging
WHERE row_num > 1;

ALTER TABLE layoffs_staging
DROP COLUMN row_num;

UPDATE layoffs_staging
SET company = TRIM(company);

UPDATE layoffs_staging
SET location = TRIM(location);

SELECT `date`, STR_TO_DATE(`date`,'%m/%d/%Y')
FROM layoffs_staging;

UPDATE layoffs_staging
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y');

ALTER TABLE layoffs_staging
MODIFY COLUMN `date` DATE;

SELECT DISTINCT country
FROM layoffs_staging
WHERE country LIKE 'United S%';

UPDATE layoffs_staging
SET country = 'United States'
WHERE country LIKE 'United Sta%';

SELECT *
FROM layoffs_staging;

SELECT company, industry
FROM layoffs_staging
WHERE industry = '';

UPDATE layoffs_staging
SET industry = NULL
WHERE industry = '';

SELECT *
FROM layoffs_staging
WHERE industry IS NULL;

SELECT t1.industry, t2.industry
FROM layoffs_staging t1
JOIN layoffs_staging t2
ON t1.company = t2.company
WHERE t1.industry IS NULL
AND t2.industry IS NOT NULL;

UPDATE layoffs_staging t1
JOIN layoffs_staging t2
ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL
AND t2.industry IS NOT NULL;

SELECT *
FROM layoffs_staging;

