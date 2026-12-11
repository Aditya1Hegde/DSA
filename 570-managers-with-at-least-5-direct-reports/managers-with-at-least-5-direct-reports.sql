# Write your MySQL query statement below
SELECT e2.name
FROM Employee e1
LEFT JOIN Employee e2 
ON CASE 
    WHEN e1.managerID IS NULL THEN e1.id
    ELSE e1.managerID
    END = e2.id
GROUP BY e2.id,e2.name 
HAVING COUNT(e2.id)>=5;



