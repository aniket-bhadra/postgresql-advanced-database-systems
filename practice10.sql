select * from employees;


select fname,lname,salary,
case
	when salary >580000 then 'HIGH SALARY'
	when salary between 52000 and 58000 then 'MID SALARY'
	else 'LOW'
end
from employees;



select fname, lname from employees;




-- select fname,lname,salary from employees where (dept,salary) in 
select dept, avg(salary) from employees group by dept;





with avg_salary as (
select dept, avg(salary) as avg_salary from employees group by dept)
select e.fname,e.lname,e.salary,e.dept,a.avg_salary
from employees e
inner join avg_salary a
on e.dept=a.dept ;
-- where e.salary > a.avg_salary;

select fname,lname,salary from employees where (dept,salary) in
(select dept,max(salary) from employees group by dept);


with max_salary as
(select dept,max(salary) as max_salary from employees group by dept)
select e.fname, e.lname,e.salary,m.max_salary
from employees as e
inner join max_salary as m
on e.dept=m.dept
where e.salary = m.max_salary;

with min_sal as
(select dept,min(salary) as min_sal from employees group by dept)
select e.fname,e.lname,e.dept,e.salary,m.min_sal
from employees as e
inner join min_sal as m
on e.dept=m.dept
where e.salary>m.min_sal;










CREATE OR REPLACE FUNCTION check_salary()
RETURNS TRIGGER AS $$
BEGIN
IF NEW.salary < 0 THEN
NEW.salary = 0;
END IF;
RETURN NEW;
END;
$$ LANGUAGE plpgsql;

create trigger before_update_sal
before update on employees
for each row
execute function check_salary();


update employees
set salary=-250000
where emp_id=2;

select * from employees;
