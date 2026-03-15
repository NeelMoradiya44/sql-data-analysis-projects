CREATE TABLE `world_layoffs`.`layoffs_staging2` (
`company` text,
`location`text,
`industry`text,
`total_laid_off` INT,
`percentage_laid_off` text,
`date` text,
`stage`text,
`country` text,
`funds_raised_millions` int,
row_num INT
);
-- select * from layoffs_staging2

-- DELETE FROM layoffs_staging2
-- WHERE row_num > 1;
     

insert INTO world_layoffs.layoffs_staging2
SELECT *,
		ROW_NUMBER() OVER (
			PARTITION BY company, industry, total_laid_off,`date`
			) AS row_num
	FROM 
	world_layoffs.layoffs_staging;
    
delete 
 from layoffs_staging2
    where row_num>1;
      
