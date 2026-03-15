SELECT *
 from layoffs_staging2;

UPDATE layoffs_staging2
SET industry = 'Crypto'
WHERE industry IN ('Crypto Currency', 'CryptoCurrency');

SELECT INDUSTRY FROM layoffs_staging2
WHERE INDUSTRY = 'CRYPTO';

UPDATE layoffs_staging2
SET country = TRIM(TRAILING '.' FROM country);	


SELECT *
 from layoffs_staging2;
 
UPDATE layoffs_staging2
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y');

 
SELECT `date`
FROM layoffs_staging2
LIMIT 10;

ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;
