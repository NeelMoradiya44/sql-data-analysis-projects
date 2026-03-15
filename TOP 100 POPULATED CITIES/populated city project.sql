USE POPULATION;



RENAME TABLE `top 100 worlds largest cities`
TO CITIES;

SELECT * FROM CITIES;

SELECT City, Country, `Population (Est.)`
FROM CITIES
WHERE `Population (Est.)` < 30000000;

ALTER TABLE cities
RENAME COLUMN `Population (Est.)` TO population;

ALTER TABLE cities
RENAME COLUMN `Area (sq km)` TO area;



SELECT city, COUNTRY, AVG(population) AS AVG_POP
FROM CITIES
GROUP BY COUNTRY;

SELECT country, AVG(population) AS avg_city_population
FROM cities
GROUP BY country;