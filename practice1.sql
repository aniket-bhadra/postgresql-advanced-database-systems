CREATE TABLE employees (
emp_id SERIAL PRIMARY KEY,
fname VARCHAR(100) NOT NULL,
lname VARCHAR(100) NOT NULL,
email VARCHAR (100) NOT NULL UNIQUE,
dept VARCHAR(50),
salary DECIMAL(10,2) DEFAULT 30000.00,
hire_date DATE NOT NULL
DEFAULT CURRENT_DATE
);


INSERT INTO employees (emp_id, fname, lname, email, dept, salary, hire_date) 

      VALUES

(1, 'Raj', 'Sharma', 'raj.sharma@example.com', 'IT', 50000.00, '2020-01-15');

select * from employees;

select * from employees where salary>=45000 and salary<=50000;
select * from employees where salary between 45000 and 50000;

select distinct dept from employees;

select * from employees order by fname;
select * from employees order by emp_id desc;
select * from employees where fname like '%a';

select * from employees where lname like '%a%';

select * from employees where dept like '__';

select count(emp_id) as c from employees;

select sum(salary) from employees;

select dept, count(dept) from employees group by dept;

select dept, sum(salary) from employees group by dept;

select * from employees;
select emp_id, concat(fname, ' ', lname) as fullName,dept from employees;
select concat_ws("-",fname,lname,salary) from employees;

SELECT CONCAT_WS('_', fname, lname, salary) FROM employees;

select substr(fname,1,4) from employees;

select replace(dept,'IT', 'tech') from employees;

select length(fname)from employees;


select * from employees where length(fname)>5;

select upper(fname) from employees;

select left(fname,2) from employees;
select length(trim(fname)) from employees;

select position('a' in fname) from employees;

SELECT CONCAT_WS(':', concat(fname, ' ', lname), dept,salary) FROM employees;

