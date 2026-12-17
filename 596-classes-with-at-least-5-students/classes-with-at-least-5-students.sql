# Write your MySQL query statement below
SELECT class
FROM Courses
GROUP BY class
HAVING COUNT(class='Math')>=5