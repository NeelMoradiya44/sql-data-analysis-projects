SELECT *
FROM evdata;

SELECT 
COUNTRY,
YEAR,
EV_MARKET_SHARE,
RANK() OVER(PARTITION BY YEAR ORDER BY EV_MARKET_SHARE DESC) AS YEALY_RANK
FROM EVDATA;

SELECT COUNTRY ,  MIN(YEAR) AS FIRST_20_PERCENT_YEAR
FROM evdata
WHERE EV_MARKET_SHARE >=20
GROUP BY COUNTRY;

SELECT e.country,
       e.year,
       e.ev_growth_rate
FROM evdata e
JOIN (
    SELECT region, year, AVG(ev_growth_rate) AS region_avg_growth
    FROM evdata
    GROUP BY region, year
) r
ON e.region = r.region
AND e.year = r.year
WHERE e.ev_growth_rate > r.region_avg_growth;
