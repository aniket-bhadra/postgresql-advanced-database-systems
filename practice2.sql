select * from employees;

select concat_ws(':',emp_id,fname,upper(dept)) from employees;

select concat(left(dept,1),emp_id),fname from employees;

select distinct dept from employees;

select * from employees order by salary desc;

select * from employees limit 3;

select * from employees where fname like 'A%';

select * from employees where length(lname)=4;

select * from employees where lname like '_____';

select count(emp_id) from employees;

select dept,count(emp_id) from employees group by dept;

select * from employees order by salary limit 1;
select min(salary) from employees;

select * from employees where salary=
(select min(salary) from employees);

select * from employees where salary in (
select min(salary) from employees);




select dept,sum(salary) from employees group by dept having dept='Marketing';

select sum(salary) from employees where dept='Marketing';


--case expression
select * from employees;

select fname,lname,
case 
	when salary>50000 then 'HIGH'
	when salary between 45000 and 50000 then  'MID'
	else 'low'
	end as salary_Category from employees;



select dept, avg(salary) from employees group by dept;



--give bonous of each employee 10% of their salary

select fname,lname,salary, round((salary*10)/100) as bonus from employees;

select fname,lname,salary,
case when salary>0 then round((salary*10)/100) 
end as bonus from employees;



select 
case when salary>55000 then 'HIGH'
when salary between 48000 and 55000 then 'MID'
else 'LOW' end as salary_category,count(emp_id) from employees group by salary_category;