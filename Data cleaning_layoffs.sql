SELECT * 
FROM layoffs;

-- 1. Remove Duplicates 


CREATE TABLE layoffs_edit
LIKE layoffs;

SELECT * 
FROM layoffs_edit;

INSERT layoffs_edit
SELECT * 
FROM layoffs;


SELECT *,
ROW_NUMBER() OVER(
PARTITION BY company, industry, total_laid_off, percentage_laid_off, 'date' , stage, country, funds_raised_millions) AS row_num
FROM layoffs_edit;

WITH duplicate_cte AS 
( SELECT *,
ROW_NUMBER() OVER(
PARTITION BY company, industry, total_laid_off, percentage_laid_off, 'date') AS row_num
FROM layoffs_edit
)
SELECT * 
FROM duplicate_cte 
WHERE row_num > 1;

SELECT *
FROM layoffs_edit
WHERE company = 'Accolade';


WITH duplicate_cte AS 
( SELECT *,
ROW_NUMBER() OVER(
PARTITION BY company, industry, total_laid_off, percentage_laid_off, 'date') AS row_num
FROM layoffs_edit
)
delete
FROM duplicate_cte 
WHERE row_num > 1;


CREATE TABLE `layoffs_edit2` (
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
FROM layoffs_edit2
WHERE row_num > 1;


INSERT INTO layoffs_edit2
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY company, industry, total_laid_off, percentage_laid_off, 'date') AS row_num
FROM layoffs_edit;

DELETE FROM layoffs_edit2 
WHERE
    row_num > 1;


SELECT *
FROM layoffs_edit2;



-- 2. Standardize the Data 

SELECT company, TRIM(company)
FROM layoffs_edit2;

UPDATE layoffs_edit2
SET company = TRIM(company);

SELECT DISTINCT industry 
FROM layoffs_edit2
ORDER BY 1;


SELECT DISTINCT 
  TRIM(TRAILING '.' FROM country) AS cleaned_country
FROM layoffs_edit2;

UPDATE layoffs_edit2
SET country  = TRIM(TRAILING '.' FROM country)
WHERE country LIKE 'United States';



 -- 3. Null Values

SELECT *
FROM layoffS_edit2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

SELECT *
FROM layoffs_edit2
WHERE industry IS NULL
OR industry = '';

SELECT	*
FROM layoffs_edit2
WHERE company ='Airbnb' ;

UPDATE layoffs_edit2
SET industry = 'Travel'
WHERE company = 'Airbnb'; 

SELECT	*
FROM layoffs_edit2
WHERE company = 'Bally%';


UPDATE layoffs_edit2
SET industry = 'Digital'
WHERE company = 'Bally%'; 

SELECT	*
FROM layoffs_edit2;


SELECT * 
FROM layoffs_edit2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

SELECT * 
FROM layoffs_edit2;


DELETE
FROM layoffs_edit2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;



-- 4. Remove Any Columns 

 ALTER TABLE layoffs_edit2
DROP COLUMN row_num;

SELECT * 
FROM layoffs_edit2;








