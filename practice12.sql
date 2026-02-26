select distinct salary from employees;
select salary from employees;

select fname,lname,salary,dept from employees order by salary desc  offset 4 limit 1;

select fname,lname,salary,dept,rank from
(select *, dense_rank() over(order by salary desc) as rank from employees) as rank_finder
where rank=5;

with rank_finder as
(select fname,dept, dense_rank() over(order by salary desc) as rank from employees)
select e.fname,e.lname,e.dept,e.salary,r.rank
from employees as e
inner join rank_finder as r
on r.fname=e.fname
where r.rank=2;

-- - rank employees based on their salary and partition them with dept
select fname,lname,dept,salary, rank() over(partition by dept order by salary desc) from employees;


-- Q5: Departments Where Salaries Are dublicate
select dept from employees group by dept having count(*)>count(distinct salary);

--departmetns where salaries are unique
select dept from employees group by dept having count(*)= count(distinct salary);

-- write a query to fetch 2nd highest salary overall
select fname,lname,salary, dept from employees order by salary desc limit 1 offset 1;

select fname,lname,dept,salary,rank from
(select *,dense_rank() over(order by salary desc) as rank from employees)
where rank=2;

-- write a query to find dublicate recrods based on all columns
select fname,lname,salary,dept, count(*) from employees group by fname,lname,salary,dept having count(*)>1;

select dept from employees group by dept having count(*)=count(distinct salary)




-- write a query to find dublicate recrods based on salary column
select salary from employees group by salary having count(*)>1;


--write a query to find unique values in salary column
select salary from employees group by salary having count(*)=1;
select distinct salary from employees;
select salary from employees group by salary;

-- write a query to find dublicate recrods based on salary column, find their fname,lname, salary details
select fname,lname,dept,salary from employees where salary =
(select salary from employees group by salary having count(*)>1)



--write a query to find unique records based on all columns

select fname,lname,dept,salary from employees group by fname,lname,salary,dept having count(*)=1;

--unique +1 for each dublcate record
select fname,lname,dept,salary from employees group by fname,lname,salary, dept;

--write a query to get the dept with highest numebr of employees;
select dept,count(emp_id) as count from employees group by dept order by count desc limit 1;
