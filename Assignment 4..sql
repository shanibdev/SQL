use company;
select * from employee1; 
##Q1)
select * from employee1 ORDER BY Salary desc;
##Q2)
select * from employee1 ORDER BY Department ASC, Salary DESC;
##Q3)
select * from employee1 ORDER BY Salary DESC LIMIT 3;
##Q4)
select * from employee1 ORDER BY Salary ASC LIMIT 2;
##Q5)
select count(*) as TotalEmployee from employee1;
##Q6)
select sum(salary) as TotalSalary,
       avg(salary) as AverageSalary,
       min(salary) as MinimumSalary,
       max(salary) as MaximumSalary
From employee1;
##Q7)
select department,COUNT(*) as Total_Employees
from employee1 Group by department;
##Q8)
select department,SUM(salary) as Total_salary
from employee1 Group by department;
##Q9)
select department,avg(salary) as Average_salary
from employee1 Group by department having
avg(salary) > 55000;
##Q10)
select department,COUNT(*) as Total_Employees
from employee1 Group by department having 
COUNT(*) >3;
##Q11)
select department,SUM(salary) as Total_salary
from employee1 where salary >=48000
Group by department Having SUM(salary) >100000;
##Q12)
select EmpID,Name,Department,Salary,
ROW_NUMBER()OVER(ORDER BY Salary DESC)
as RowNum from employee1;
##Q13)
select name,salary,
RANK() OVER (ORDER BY salary DESC) as Salary_Rank,
DENSE_RANK() OVER (ORDER BY salary DESC) as Dense_salary_Rank
from employee1;
##Q14)
select name,department,salary,
RANK() OVER(PARTITION BY department
ORDER BY salary desc) as Salary_Rank
from employee1;
##Q15)
select name,salary,
LAG(salary)OVER(ORDER BY salary) as Previous_salary,
LEAD(salary)OVER(ORDER By salary) as Next_salary,
salary - LAG(salary)OVER(ORDER BY salary) as Salary_Difference
from employee1;
##Q16)
select * from employee1
where salary > 50000;

select department,avg(salary) as Average_salary
from employee1 Group by department
having avg(salary) >48000;

##Q17)
select department,avg(salary)as Average_salary
from employee1 Group by 
department;

select name,department,salary,
avg(salary) OVER (ORDER BY department) as Average_salary
from employee1;

##Q18)
SELECT
    Name,
    Salary,
    RANK() OVER (ORDER BY Salary DESC) AS Rank_No,
    DENSE_RANK() OVER (ORDER BY Salary DESC) AS Dense_Rank_No
FROM employee1;
##Q20)
select DISTINCT Salary
from employee1 ORDER BY
Salary DESC LIMIT 1 OFFSET 1;