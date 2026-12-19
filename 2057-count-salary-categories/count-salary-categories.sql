# How would you do this if order by desc?
SELECT 'Low Salary' AS category,
    COUNT(*) AS accounts_count
FROM Accounts
Where income<20000
Union all
Select 'Average Salary' AS category,
    count(*) AS accounts_salary
FROM Accounts
Where income between 20000 and 50000
Union all
select 'High Salary' AS salary,
    count(*) AS accounts_count
from Accounts
where income>50000
