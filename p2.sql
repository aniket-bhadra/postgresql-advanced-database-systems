-- - rank employees based on their salary and partition them with dept
select * from employees;

select fname,lname,dept,salary, rank() over(partition by dept order by salary desc) from employees;



-- Q5: Departments Where All Salaries Are Unique

select distinct salary from employees;
select dept from employees group by dept having count(*)=count(distinct salary);


--write a query to fetch 2nd highest salary overall
select fname,lname,dept,salary from employees order by salary desc offset 1 limit 1;












-- write a query to find dublicate recrods based on 1 column
select salary,count(*) from employees group by salary having count(*)>1;
select dept,count(*) from employees group by dept having count(*)>1;












-- write a query to find dublicate recrods based on 1 column, find their fname,lname, salary details
with dublicate as
(select dept,count(*) as count from employees group by dept having count(*)>1)
select e.fname,e.lname,e.salary,e.dept,d.count, rank() over(partition by e.dept)
from employees as e
inner join dublicate as d
on d.dept=e.dept;


--write a query to find dublicate records based on columns
select fname,lname,salary,dept,count(*) from employees group by fname,lname,salary,dept having count(*)>1;

select * from employees;

insert into employees (emp_id, fname,lname,email,dept,salary,hire_date) values (26, 'Arjun', 'Verma', 'arjusn@example', 'IT', 55000.00, '2021-06-8');


select salary,count(*) from employees group by salary having count(*)>1

select distinct salary from employees;



select fname,lname,dept,salary from employees;

select fname,lname,dept,salary,count(*) from employees group by fname,lname,dept,salary having count(*)>1


select fname,lname,dept,salary,count(*) from employees group by fname,lname,dept,salary;


select distinct salary, rank() over(order by salary)  from employees;










select salary, rank() over(order by salary) from employees;










-- -write a query to get the dept with highest numebr of employye;
select dept,count(emp_id) as count from employees group by dept order by count desc limit 1;

--write sql query to fetch the nth highest salary in the table
select fname,lname,salary,dept from employees order by salary desc offset 3 limit 1;










--write a sql query to fetch nth highet salary from table where salaries can be dublicate
select fname,lname,salary,dept,DENSE_RANK() over(order by salary desc) from employees;



 SELECT *, DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk
  FROM employees

  SELECT fname, lname, salary, dept,rnk
FROM (
  SELECT *, DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk
  FROM employees
)
WHERE rnk = 5;


select fname,lname,dept,salary,dense_rank() over(order by salary) as rank from employees where rank=2;



select fname,lname,dept,salary, rank() over(order by salary desc) as rank from employees where rank=2;

select fname,lname,dept,salary,rank from
(select fname,lname,dept,salary,rank() over(order by salary desc) as rank from employees) where rank=2;
