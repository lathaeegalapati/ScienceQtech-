select * from data_science_team;
select * from emp_record_table;
select * from proj_table;

-- Write a query to fetch EMP_ID, FIRST_NAME, LAST_NAME, GENDER, and DEPARTMENT from the employee record table, and make a list of employees and details of their department.

select EMP_ID, First_NAME, Last_NAME, GENDER, DEPT FROM 
data_science_team;

-- 4.	Write a query to fetch EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPARTMENT, and EMP_RATING if the EMP_RATING is: 
-- less than two
-- greater than four 
-- between two and four

select EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT, EMP_RATING
from emp_record_table
where EMP_RATING < 2 or
EMP_RATING > 4 or
EMP_RATING between 2 and 4 
order by EMP_RATING desc;

-- 5.	Write a query to concatenate the FIRST_NAME and the LAST_NAME of employees in the Finance department
-- from the employee table and then give the resultant column alias as NAME
 
 select EMP_ID, concat(FIRST_NAME,' ', LAST_NAME) AS NAME
 from emp_record_table
 where dept = 'Finance';
 
 -- 6.	Write a query to list only those employees who have someone reporting to them.
 -- Also, show the number of reporters (including the President).
 
 
 select e.EMP_ID, e.FIRST_NAME, e.LAST_NAME, e.ROLE, count(r.manager_id) as NUM_Reporting
 from emp_record_table e
 join emp_record_table r
 on e.EMP_ID = r.MANAGER_ID
 group by e.EMP_ID, e.FIRST_NAME, e.LAST_NAME, e.ROLE
 order by NUM_Reporting;
 
 -- 7.	Write a query to list down all the employees from the healthcare and finance departments using union. 
 -- Take data from the employee record table
 
 select EMP_ID, FIRST_NAME, LAST_NAME, DEPT
 from emp_record_table
 where DEPT = 'Finance'
 union 
 select EMP_ID, FIRST_NAME, LAST_NAME, DEPT
 from emp_record_table
 where DEPT = 'Healthcare';
 
 -- 8.	Write a query to list down employee details such as EMP_ID, FIRST_NAME, LAST_NAME, ROLE, DEPARTMENT, and EMP_RATING 
 -- grouped by dept.
 -- Also include the respective employee rating along with the max emp rating for the department.
 
 select EMP_ID, FIRST_NAME, LAST_NAME, ROLE, DEPT, EMP_RATING,
 MAX(EMP_RATING) OVER(PARTITION BY dept) as Max_emp_rating
 from emp_record_table;

-- 9.	Write a query to calculate the minimum and the maximum salary of the employees in each role. 
-- Take data from the employee record table

select ROLE, Min(salary) as Min_salary,
Max(salary) as Max_salary
from emp_record_table group by Role;

-- 10.	Write a query to assign ranks to each employee based on their experience.
-- Take data from the employee record table.

select EMP_ID, FIRST_NAME, LAST_NAME, DEPT, EXP,
RANK() OVER(order by EXP DESC) AS RANK_EXP
FROM emp_record_table;

-- 11.	Write a query to create a view that displays employees in various countries whose salary is more than six thousand.
-- Take data from the employee record table.

create view filtered_sal as 
select EMP_ID, FIRST_NAME, LAST_NAME, SALARY, country
FROM emp_record_table
where salary > 6000;
 
select * from filtered_sal;

-- 12.	Write a nested query to find employees with experience of more than ten years. 
-- Take data from the employee record table.

select First_name, Last_name, Exp from emp_record_table
where EXP in ( 
select EXP from emp_record_table 
where Exp > 10 );

-- 13.	Write a query to create a stored procedure to retrieve the details 
-- of the employees whose experience is more than three years.
-- Take data from the employee record table.

create procedure EXP_EMP()
select EMP_ID, FIRST_NAME, LAST_NAME, EXP
from emp_record_table
where exp > 3;

call EXP_EMP;



-- 14.	Write a query to calculate the bonus for all the employees,
-- based on their ratings and salaries (Use the formula: 5% of salary * employee rating).

select Emp_id, First_name, Last_name, Exp, Salary,
((Salary*0.05)*emp_rating) as Bonus
from emp_record_table;
 
 
-- 15.	Write a query to calculate the average salary distribution based on the continent and country.
--  Take data from the employee record table.

select emp_id, first_name, last_name, salary, country,
avg(salary) over(partition by country) as AVG_sal_country, continent,
Avg(salary) over(partition by continent) as AVG_sal_con
from emp_record_table
order by EMP_ID;

-- 16. List projects that have only one employee assigned.

select p.proj_name, count(e.emp_id) as ass_emp
from proj_table p
join emp_record_table e 
on p.project_id = e.proj_id
group by p.proj_name
having ass_emp <=1;

-- 17 List employee names, their project names, and their managers' names.

select concat(e.First_name,' ',e.last_name) as emp_names,
p.proj_name, concat(er.First_name,' ',er.last_name) as managers_name
from emp_record_table e join 
proj_table p 
on e.PROJ_ID = p.PROJECT_ID
left join emp_record_table er
on e.MANAGER_ID= er.EMP_ID;
 
 

