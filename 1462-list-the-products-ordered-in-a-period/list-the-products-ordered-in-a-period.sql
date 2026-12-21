# Write your MySQL query statement below
SELECT p.product_name, SUM(o.unit) AS unit
FROM Products p
Join Orders o
On o.product_id=p.product_id
WHERE o.order_date BETWEEN '2020-02-01' AND '2020-02-29'
GROUP BY p.product_id, p.product_name
Having SUM(o.unit)>=100 
