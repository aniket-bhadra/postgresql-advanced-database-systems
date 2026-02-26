select * from employees;

select distinct salary from employees;
select salary from employees;

select fname,lname,dept,salary from employees order by salary desc offset 1 limit 1;

select fname,lname,salary,dept,rank from
(select *, dense_rank() over(order by salary desc) as rank from employees)
where rank=2;











with result as
(select *,rank() over(order by salary desc) as rank from employees)
select e.fname,e.lname,e.dept,e.salary,r.rank
from employees as e
inner join result as r
on e.emp_id=r.emp_id
where r.rank=5;








select fname,lname,dept,salary,rank() over(partition by dept order by salary desc) from employees;


select dept,count(*)-count(distinct salary) as total_duplictes from employees group by dept having count(*)>count(distinct salary);








select fname,lname,dept,salary,rank from
(select *,rank() over(order by salary desc) from employees)
where rank=2;



select dept from employees group by dept having count(*)=count(distinct salary)









select fname,lname,salary,dept,count(*) from employees group by fname,lname,salary,dept having count(*)>1;


select salary,count(*) from employees group by salary having count(*)>1;




select fname,lname,dept,salary from employees where salary=
(select salary from employees group by salary having count(*)>1);















select fname,lname,salary,dept,count(*) as c from employees group by fname,lname,salary,dept order by c desc












select fname,lname,dept,salary from employees group by fname,lname,dept,salary having count(*)=1;












select dept,count(*) as c from employees group by dept order by c desc limit 1;





with avgs as
(select dept,round(avg(salary)) as avg  from employees group by dept)
select e.fname,e.lname,e.dept,e.salary,a.avg
from employees as e
inner join avgs as a
on e.dept=a.dept
where e.salary>a.avg,









select dept,max(salary) from employees group by dept;


-- find max salary in each dept witout using max
select fname,lname,salary,dept,rank from
(select *, dense_rank() over(partition by dept order by salary desc) as rank from employees)
where rank=1


select salary,dept, dense_rank() over(partition by dept order by salary desc) as rank from employees;


select * from employees;