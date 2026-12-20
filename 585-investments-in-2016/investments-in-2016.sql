# Write your MySQL query statement below
WITH ranked_policies AS (
    SELECT 
        tiv_2016,
        COUNT(*) OVER(PARTITION BY tiv_2015) AS tiv_2015_cnt,
        COUNT(8) OVER (PARTITION BY lat, lon) AS city_cnt
    FROM Insurance
)
SELECT
    ROUND(SUM(tiv_2016),2) AS tiv_2016
FROM ranked_policies
WHERE tiv_2015_cnt>1
AND city_cnt=1;