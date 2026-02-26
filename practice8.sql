select * from employees;

update employees
set salary=970000
where emp_id=4;


CREATE OR REPLACE PROCEDURE update_emp_salary(

    p_employee_id INT,

    p_new_salary NUMERIC

)

LANGUAGE plpgsql

AS $$

BEGIN

    UPDATE employees

    SET salary = p_new_salary

    WHERE emp_id = p_employee_id;

END;

$$;



call update_emp_salary(1,75000);
select * from employees order by emp_id;


SELECT MAX(salary)
  FROM employees
  WHERE dept = employees.dept;


select * from employees;

select max(salary) from employees where dept = employees.dept;
create view v1 as
select fname,lname,dept,salary from employees where (dept,salary) in 
(select dept,max(salary) from employees group by dept);

select * from v1 where dept='HR';







select fname,lname,dept,salary from employees where dept='HR' and salary=
(select max(salary) from employees where dept='HR');





CREATE OR REPLACE FUNCTION dept_max_sal_emp1(dept_name VARCHAR)
RETURNS TABLE(emp_id INT, fname VARCHAR, salary NUMERIC)
AS $$
BEGIN
    RETURN QUERY
    SELECT 
        emp_id, fname, salary
    FROM 
        employees
    WHERE 
        dept = dept_name
        AND salary = (
            SELECT MAX(salary)
            FROM employees
            WHERE dept = dept_name
        );
END;
$$ LANGUAGE plpgsql;



CREATE OR REPLACE FUNCTION dept_max_sal_emp(dept_name VARCHAR)

RETURNS TABLE(emp_id INT, fname VARCHAR, salary NUMERIC) 

AS $$

BEGIN

    RETURN QUERY

    SELECT 

        e.emp_id,  e.fname, e.salary

    FROM 

        employees e

    WHERE 

        e.dept = dept_name

        AND e.salary = (

            SELECT MAX(emp.salary)

            FROM employees emp

            WHERE emp.dept = dept_name

        );

END;

$$ LANGUAGE plpgsql;



select * from dept_max_sal_emp('HR');
