USE world_layoffs;



-- select * from layoffs;	

-- create table layoffs_staging
-- like layoffs;

-- insert layoffs_staging

select *,
row_number() over 
(PARTITION BY company, location, industry, total_laid_off, percentage_laid_off,  'date', stage, country, funds_raised_millions) as raw_num
from layoffs_staging;

WITH DUPLICATE_CTE AS
(
select *,
row_number() over 
(PARTITION BY company, industry,  total_laid_off, percentage_laid_off,  'DATE') as raw_num
from layoffs_staging
)

SELECT * FROM DUPLICATE_CTE
 WHERE raw_num > 1;

SELECT *
FROM layoffs_staging
WHERE company = 'casper';
