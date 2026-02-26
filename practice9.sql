select fname,salary,sum(salary) over(order by salary) from  employees;
--running sum

--running avg
select fname,salary,avg(salary)over(order by salary) from employees;
--window functinos enable complex analytics lie running sum, moving averages

select row_number() over(order by fname), fname,lname from employees;
--this gives row number of each row & ordered the rows by fname

--parition each row based on dept, and give row number of each partition
select row_number() over(partition by dept),fname,lname,dept from employees;


--rank the employees based on salary
select fname,lname, rank() over(order by salary desc) from employees;


--show differences of previous column
select fname,salary, lead(salary) over(order by salary desc) from employees

--so with this help we can find the difference
select fname,salary, (salary-lead(salary) over(order by salary desc)) as salary_diff from employees








SELECT fname, lname, salary
FROM employees e
WHERE (e.dept, e.salary) > (
    SELECT dept, AVG(salary)
    FROM employees
    GROUP BY dept
    HAVING e.dept = dept
);



select fname,lname,salary from employees where (dept,salary) >
(select dept, avg(salary) from employees group by dept);



SELECT fname, lname
FROM employees e
WHERE salary > (
  SELECT AVG(salary)
  FROM employees
  WHERE dept = e.dept
);


with avg_sal as 
(select dept, avg(salary) as averge_salary from employees group by dept)
select e.fname,e.dept,e.salary,a.averge_salary 
from employees as e
inner join avg_sal as a
on 
e.dept= a.dept 
where e.salary>a.averge_salary;