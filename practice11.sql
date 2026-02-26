select * from employees;

select fname,lname,salary, round((salary*10)/100) as bonous from employees;

select fname,lname,salary,
case
	when salary>58000 then 'High'
	when salary between 50000 and 58000 then 'Mid'
	else 'Low'
end
from employees;


select fname,lname,salary,
case 
	when salary>0 then round((salary*10)/100)
	end as bonus
from employees;




select fname,lname, 
 case
 	when salary>60000 then 'high'
	when salary between 55000 and 60000 then 'Low'
	else '!!!!'
end
from employees;

select fname,lname,salary from employees where (dept,salary) in 
(select dept, max(salary) from employees group by dept);



with avg_sal as
(select dept, avg(salary) as avg_sal from employees group by dept)
select e.fname,e.lname,e.salary,e.dept,a.avg_sal
from employees as e
inner join avg_sal as a
on a.dept=e.dept;
where e.salary>a.avg_sal;








select fname,lname,salary from employees as e
where salary>
(select avg(salary) from employees 
	where dept=e.dept
);






select fname,lname,salary from employees as e where salary>
(select avg(salary) from employees where dept=e.dept);


select * from employees;




select dept,salary from employees;



-- rank employees based on their salary and partition them with dept
select fname,lname,dept, salary,rank() over(partition by dept order by salary desc) from employees;

SELECT 
fname,lname,dept, salary,
  RANK() OVER (PARTITION BY dept ORDER BY salary DESC) AS Rank
FROM employees;


select fname,lname,salary,dept,avg(salary) over(partition by dept order by salary) from employees;






select fname,lname,salary,dept, rank() over(partition by dept order by salary desc) from employees;



-- Q5: Departments Where All Salaries Are Unique
select dept from employees group by dept having count(*)=count(distinct salary);


select dept from employees group by dept having count(*)=count(distinct salary);



select dept from employees group by dept having count(*)= count(distinct salary);
