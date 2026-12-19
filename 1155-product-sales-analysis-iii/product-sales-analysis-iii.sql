# Write your MySQL query statement below
WITH RankedSales AS(
    SELECT
        product_id,
        year as first_year,
        quantity,
        price,
        RANK() OVER (Partition by product_id order by year) as rnk
    FROM Sales
)
SELECT
    product_id,
    first_year,
    quantity,
    price
    FROM RankedSales
    WHERE rnk=1