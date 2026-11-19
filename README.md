# PostgreSQL Complete Guide

## Table of Contents

1. [Why SQL Database Over Excel/Sheets?](#why-sql-database-over-excelsheets)
2. [MySQL vs PostgreSQL Overview](#mysql-vs-postgresql-overview)
   - [psql.exe vs mysql.exe Access](#psqlexe-vs-mysqlexe-access)
3. [Database Operations](#database-operations)
   - [Show Existing Databases](#show-existing-databases)
   - [Create Database](#create-database)
   - [Change Database](#change-database)
   - [Delete Database](#delete-database)
4. [Table Operations in CLI](#table-operations-in-cli)
   - [Show Table in CLI](#show-table-in-cli)
   - [Show All Tables in CLI](#show-all-tables-in-cli)
   - [Same Commands as MySQL](#same-commands-as-mysql)
5. [String Functions](#string-functions)
6. [ALTER TABLE Operations](#alter-table-operations)
7. [CASE Expression](#case-expression)
8. [Joins and Relationships](#joins-and-relationships)
   - [CROSS JOIN](#cross-join)
   - [1-to-1 and 1-to-Many Relationships](#1-to-1-and-1-to-many-relationships)
   - [Many-to-Many Relationships](#many-to-many-relationships)
   - [Why Many-to-Many Needs 3 Tables](#why-many-to-many-needs-3-tables)
9. [Views](#views)
10. [GROUP BY + COALESCE + ROLLUP](#group-by--coalesce--rollup)
11. [Stored Routines](#stored-routines)
    - [Stored Procedures](#stored-procedure)
    - [User Defined Functions](#user-defined-function)
12. [Window Functions](#window-functions)
13. [CTE (Common Table Expression)](#cte-common-table-expression)
14. [Triggers](#triggers)
15. [Simple Subquery vs Correlated Subquery](#simple-subquery-vs-correlated-subquery)
    - [Simple Subquery](#simple-subquery)
    - [Correlated Subquery](#correlated-subquery)
    - [Master Summary](#master-summary)
    - [CTE + JOIN vs Correlated Subquery](#cte--join-vs-correlated-subquery)
16. [Tricky Interview Questions](#tricky-interview-questions)
17. [PostgreSQL-Only Features](#postgresql-only-features)
    - [SERIAL & IDENTITY](#serial--identity)
    - [RETURNING](#returning)
    - [UPSERT (ON CONFLICT)](#upsert-on-conflict)
    - [DISTINCT ON](#distinct-on)
    - [JSONB](#jsonb)

---

## Why SQL Database Over Excel/Sheets?

We don't use Excel/Sheets for large or complex data because they become slow, don't support user role-based access, and have limited integration with apps or systems.

---

## MySQL vs PostgreSQL Overview

Both **MySQL** and **PostgreSQL** are **DBMS (Database Management Systems)** that let us create and manage databases and the data within them.

They both **run as servers** on the system:

- If installed as a **service**, they start automatically with system boot.
- If **not installed as a service**, we need to start them manually.

You can access these servers in 3 main ways:

**CLI:**

- MySQL → `mysql`
- PostgreSQL → `psql`

**GUI tools:**

- MySQL → **MySQL Workbench**
- PostgreSQL → **pgAdmin**, **DBeaver**

**Programming language packages:**

- Node.js: `mysql`, `mysql2` (MySQL), `pg` (PostgreSQL)
- Python: `mysql-connector-python`, `PyMySQL` (MySQL), `psycopg2` (PostgreSQL)
- PHP, Java, etc. supported for both.

Unlike **MongoDB Atlas**, **MySQL and PostgreSQL don't come with a built-in cloud-hosted solution**. You have to **manually install or configure them** on a hosting platform like **AWS, Azure, GCP, or a VPS**, and manage their deployment.

That said, some cloud providers (like **Amazon RDS**, **Google Cloud SQL**) do offer **fully managed** MySQL and PostgreSQL instances, which reduce setup and maintenance efforts.

👉 Bottom line: Whether it's MySQL or PostgreSQL, you **need to deploy and manage the server manually**, unless you're using a managed cloud service.

**PostgreSQL has Stack Builder** for installing and managing extensions, while MySQL doesn't have a direct equivalent and requires manual plugin management.

---

### psql.exe vs mysql.exe Access

#### PostgreSQL

- PostgreSQL **provides a "SQL Shell (psql)"**, which is a **shortcut** that:
  - Automatically finds and runs `psql.exe` from its installed path.
  - Works **without needing to set the PATH or give full path manually**.
- If you want to run `psql` from a **normal terminal (cmd, PowerShell)**:
  - You **must either set the PATH environment variable**, or
  - **Manually navigate to or give full path** to `psql.exe`.

So PostgreSQL has **2 ways** to use CLI:

1. **SQL Shell (psql)** – shortcut that auto-runs `psql.exe`.
2. **Normal terminal** – requires PATH or full path to `psql.exe`.

#### MySQL

- MySQL **does NOT provide a shortcut shell** like PostgreSQL.
- So, to run `mysql.exe`:
  - You **must set the PATH**, or
  - **Manually run `mysql.exe` using its full path** from your terminal.

So MySQL has **only 1 way** to use CLI:

- From a **terminal (cmd/PowerShell)** with PATH or full path.

The PostgreSQL SQL Shell (psql) is essentially a shortcut that, behind the scenes, knows the full path to `psql.exe` and runs it directly.

Similarly, for MySQL, we can manually create a shortcut (or `.bat` file) that points to `mysql.exe` — so when someone clicks it, MySQL CLI opens instantly, just like PostgreSQL's shell. If you manually go to the folder where `mysql.exe` is installed and run it, it will open the MySQL CLI, just like psql does via the PostgreSQL shell.

---

## Database Operations

### Show Existing Databases

```sql
SELECT datname FROM pg_database;

-- CLI
\l
```

### Create Database

```sql
CREATE DATABASE test;
```

### Change Database

Select the DB in default workspace → click query tool → you are connected to that DB.
You can check by looking at the URL inside the query tool workspace.

```sql
-- CLI
\c test2
```

### Delete Database

Right-click on database → delete.

> ⚠️ Before deleting, make sure no session is active in that database.

```sql
DROP DATABASE test;
```

---

## Table Operations in CLI

### Show Table in CLI

```sql
-- CLI
\d person
```

### Show All Tables in CLI

```sql
-- CLI
\dt
```

### Same Commands as MySQL

Create table, insert data into table, select columns, update row, delete row — all use the same syntax as MySQL.

> Just use `' '` (single quotes) for strings. Everything else is the same.

---

## String Functions

```sql
-- Concatenate first and last name
SELECT emp_id, CONCAT(fname, ' ', lname) AS fullName, dept FROM employees;

-- Concatenate with separator (all columns separated by '_')
SELECT CONCAT_WS('_', fname, lname, salary) FROM employees;

-- Substring: start from position 1, take 4 characters
SELECT SUBSTR(fname, 1, 4) FROM employees;

-- Left 2 characters
SELECT LEFT(fname, 2) FROM employees;

-- Right 2 characters
SELECT RIGHT(fname, 2) FROM employees;

-- Trim whitespace then get length
SELECT LENGTH(TRIM(fname)) FROM employees;
-- TRIM removes leading/trailing spaces, then LENGTH returns actual length

-- Replace value in column
SELECT REPLACE(dept, 'IT', 'tech') FROM employees;
-- 1st arg: column name, 2nd arg: value to replace, 3rd arg: new value

-- Get length of column value
SELECT LENGTH(fname) FROM employees;

-- Filter by length
SELECT * FROM employees WHERE LENGTH(fname) > 5;

-- Uppercase
SELECT UPPER(fname) FROM employees;

-- Find position of character in column
SELECT POSITION('a' IN fname) FROM employees;
-- Returns position where 'a' exists inside each row's fname column
-- After getting the position, we can use it for SUBSTR, etc.
```

---

## ALTER TABLE Operations

```sql
-- Modify column type
ALTER TABLE person ALTER COLUMN name TYPE VARCHAR(250);

-- SET DEFAULT → affects future inserts
ALTER TABLE person ALTER COLUMN age SET DEFAULT 18;
ALTER TABLE person ALTER COLUMN age DROP DEFAULT;

-- Add column with constraint
ALTER TABLE person ADD COLUMN mob VARCHAR(15) CHECK (LENGTH(mob) >= 10);

-- Drop constraint by name (get constraint name in CLI using: \d tableName)
ALTER TABLE person DROP CONSTRAINT person_mob_check;

-- Re-add constraint with custom name
ALTER TABLE person ADD CONSTRAINT mob_not_null CHECK (LENGTH(mob) >= 10);

-- Drop constraint when name is known
ALTER TABLE person DROP CONSTRAINT mob_not_null;
```

---

## CASE Expression

Use `CASE` when you want a **temporary column** based on different conditions applied to other column(s).

```sql
SELECT fname, lname,
  CASE
    WHEN salary > 50000 THEN 'HIGH'
    WHEN salary BETWEEN 45000 AND 50000 THEN 'MID'
    ELSE 'LOW'
  END AS salary_category
FROM employees;
```

**Example: Give bonus as 10% of salary**

Same formula for all rows → `CASE` not needed.

```sql
SELECT fname, lname, salary, ROUND(salary * 0.10) AS bonus
FROM employees;
```

**Example: Count of HIGH, MID, LOW salary categories**

```sql
SELECT
  CASE
    WHEN salary > 55000 THEN 'HIGH'
    WHEN salary BETWEEN 48000 AND 55000 THEN 'MID'
    ELSE 'LOW'
  END AS salary_category,
  COUNT(emp_id)
FROM employees
GROUP BY salary_category;
```

**When to use CASE:**

- ✅ **Same operation for every row → don't need `CASE`**
  - Example: bonus = salary × 10% → same logic for all → no `CASE` needed
- ✅ **Different logic based on conditions → use `CASE`**
  - Example: HIGH/MID/LOW salary → use `CASE` since logic varies per row

> If a temporary column's values all come from the same formula (like 10% of salary for everyone) → `CASE` is not needed. But if those values come from different conditions (like salary > 55000 → 'HIGH', 50000–55000 → 'MID', etc.) → use `CASE`.

---

## Joins and Relationships

### CROSS JOIN

Shows all possible combinations.

```sql
SELECT * FROM customers AS c CROSS JOIN orders;
```

### 1-to-1 and 1-to-Many Relationships

- **1-to-1**: Find user1 info from `details`
- **1-to-many**: Find all orders placed by user1

### Many-to-Many Relationships

Many-to-many relationships need at least 3 tables. Why?

- Multiple students are enrolled in one course
- One student is also enrolled in multiple courses
- This creates duplicate data, so a **junction table** is needed

### Why Many-to-Many Needs 3 Tables

**Problem with storing in student table:**

If we store which student takes which courses inside the student table:

- Virat takes Math → user primary key repeated
- Virat takes Geography → same primary key again → **not allowed**

Or if we try storing like:

- Virat takes Math, English
- Rohit takes Math, Geography

Then later, if we want to find **which students are in Math**, we can't do that easily. So this approach doesn't work — we **cannot store enrollment info inside the student table**.

**Problem with storing in course table:**

If we try to store it inside the course table:

- Physics has Virat
- Physics has Rohit → **same course primary key repeated → not allowed**

Or:

- Physics → Rohit, Virat, Hardik
- Math → Bhuvi, Rana

Then if we want to find **what courses Virat takes**, we can't get that cleanly. So we **can't store enrollment info inside the course table** either.

**Solution: Third (Junction) Table**

```
Enrollment Table:
enrollment_id | student_id | course_id
      1       |     1      |     1     → Virat takes Math
      2       |     1      |     2     → Virat takes English
      3       |     2      |     2     → Rohit takes English
```

Here:

- `student_id` and `course_id` can **repeat**.
- But `enrollment_id` is always **unique** — so we can maintain the **primary key** properly.

Even if **Virat takes the same course again**, it's still a **different enrollment**:

- Virat takes Math → Enrollment ID 1
- Virat takes Math again → Enrollment ID 4 (new row)

So even though student ID and course ID are repeated, the **combination** of student + course + unique enrollment ID makes each row unique.

**Why 1-to-Many Only Needs 2 Tables:**

In 1-to-many (like Users and Orders), if we try to store "who ordered what" inside the user table:

- Virat ordered Phone
- Virat ordered Laptop → **user primary key repeated → not allowed**

But if we store "who ordered what" inside the Orders table:

```
Orders Table:
order_id | user_id | item
   1     |    1    | Phone
   2     |    1    | Laptop
   3     |    2    | Watch
```

Here:

- The same `user_id` can repeat.
- But each order gets a unique `order_id`.

Even if Virat orders the **same item again**, it's a **new order**, so it gets a **new order ID**. Because **each order belongs to one user only**, this setup works fine with **just two tables**. No need for a third table.

But in the case of **courses**, since **one course has multiple users**, and **one user has multiple courses**, we **must use a third table** to:

1. Avoid repeating primary keys
2. Store each unique (student, course) pair
3. Query everything easily (like all courses by a student, or all students in a course)

---

## Views

Suppose we frequently need a complex query result (e.g., involving multiple table joins). Instead of writing the query every time, we **create a view** using that query. Later, we just do:

```sql
SELECT * FROM infoView;
```

Now we can **operate on that result just like a normal table**.

---

## GROUP BY + COALESCE + ROLLUP

When grouping:

1. First, run the query.
2. Look at which column values are **repeated**.
3. Group by that column.
4. Then apply aggregate functions (`SUM`, `COUNT`, etc.).

Example: group by `cust_name`, `product_name` → find top customers/products sold most.

```sql
SELECT COALESCE(p_name, 'TOTAL'), SUM(total_price)
FROM v1
GROUP BY ROLLUP(p_name)
ORDER BY SUM(total_price);
```

---

## Stored Routines

### Types

- **Stored Procedures** → perform operations
- **User-Defined Functions (UDF)** → perform + return result

---

### Stored Procedure

Used when the **same operation needs to be done repeatedly**. Instead of writing the same `UPDATE` query again and again:

```sql
CREATE OR REPLACE PROCEDURE update_emp_salary(
    p_employee_id INT,
    p_new_salary NUMERIC
)
LANGUAGE plpgsql AS $$
BEGIN
    UPDATE employees
    SET salary = p_new_salary
    WHERE emp_id = p_employee_id;
END;
$$;

-- Call it:
CALL update_emp_salary(1, 50000);
```

Now we just call it with different inputs — clean and reusable.

---

### User Defined Function

Same as a procedure, but it **returns** a result.

**Example: Find the fname, lname of employees with max salary in their department**

```sql
SELECT fname, lname, dept
FROM employees
WHERE (dept, salary) IN (
  SELECT dept, MAX(salary)
  FROM employees
  GROUP BY dept
);
```

This means: not just dept match, not just salary match — **both must match together**.

**Another way (via view):**

```sql
CREATE VIEW v1 AS
SELECT fname, lname, dept, salary
FROM employees
WHERE (dept, salary) IN (
  SELECT dept, MAX(salary)
  FROM employees
  GROUP BY dept
);

SELECT * FROM v1 WHERE dept = 'HR';
```

**Or do it dynamically using a function:**

```sql
CREATE OR REPLACE FUNCTION dept_max_sal_emp(dept_name VARCHAR)
RETURNS TABLE(emp_id INT, fname VARCHAR, salary NUMERIC)
AS $$
BEGIN
    RETURN QUERY
    SELECT e.emp_id, e.fname, e.salary
    FROM employees e
    WHERE e.dept = dept_name
    AND e.salary = (
        SELECT MAX(emp.salary)
        FROM employees emp
        WHERE emp.dept = dept_name
    );
END;
$$ LANGUAGE plpgsql;

-- Usage:
SELECT * FROM dept_max_sal_emp('HR');
```

> **Notes:**
>
> 1. In `RETURNS` and `SELECT`, use **real column names**.
> 2. Use **aliases (`e.`)** to avoid name clashes.

---

## Window Functions

Used for **advanced row-level analysis** without collapsing rows (unlike `GROUP BY`).

Always need `OVER()`. Inside `OVER()`, only these 2:

- `ORDER BY` → to define row sequence
- `PARTITION BY` → to divide data into groups

```sql
-- Running total of salary
SELECT fname, salary, SUM(salary) OVER (ORDER BY salary) AS running_sum
FROM employees;

-- Average salary by row order
SELECT fname, salary, AVG(salary) OVER (ORDER BY salary) AS running_avg
FROM employees;

-- Row number overall
SELECT ROW_NUMBER() OVER (ORDER BY fname) AS row_num, fname, lname
FROM employees;

-- Row number per department
SELECT ROW_NUMBER() OVER (PARTITION BY dept ORDER BY fname) AS dept_row_num, fname, lname, dept
FROM employees;

-- Rank by salary
SELECT fname, lname, RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;

-- Next salary using LEAD
SELECT fname, salary, LEAD(salary) OVER (ORDER BY salary DESC) AS next_salary
FROM employees;

-- Salary difference between current and next row
SELECT fname, salary, (salary - LEAD(salary) OVER (ORDER BY salary DESC)) AS salary_diff
FROM employees;
```

**Use window functions when you need:**

- Row-wise ranking
- Running totals
- Comparing current row with next/previous row

---

## CTE (Common Table Expression)

CTEs let us create a **temporary named result set** for reuse in the same query.

```sql
WITH cte_name AS (
  SELECT ...
)
SELECT ...
FROM cte_name
WHERE ...;
```

**Example: Find employees earning more than their department's average salary**

```sql
WITH avg_sal AS (
  SELECT dept, AVG(salary) AS average_salary
  FROM employees
  GROUP BY dept
)
SELECT e.fname, e.dept, e.salary, a.average_salary
FROM employees e
JOIN avg_sal a ON e.dept = a.dept
WHERE e.salary > a.average_salary;
```

> ❗ A CTE is not stored or reusable — it's just used on the spot within the same query.

---

## Triggers

Triggers automatically **execute functions** when a condition (INSERT/UPDATE/DELETE) occurs.

They work like middleware (e.g., Mongoose `pre`/`post` hooks).

**Example: Prevent negative salary**

```sql
CREATE OR REPLACE FUNCTION check_salary()
RETURNS TRIGGER AS $$
BEGIN
  IF NEW.salary < 0 THEN
    NEW.salary := 0;
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER before_update_sal
BEFORE UPDATE ON employees
FOR EACH ROW
EXECUTE FUNCTION check_salary();

-- Try updating with negative salary:
UPDATE employees SET salary = -250000 WHERE emp_id = 2;

-- Result: salary will be updated to 0
SELECT * FROM employees;
```

---

## Simple Subquery vs Correlated Subquery

### Simple Subquery

```sql
SELECT fname, salary, dept
FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);
```

The subquery `(SELECT MAX(salary) FROM employees)` is evaluated **once only**. It returns one value, say `75000`. Then SQL does `WHERE salary = 75000` for all rows.

### Correlated Subquery

```sql
SELECT fname
FROM employees e
WHERE salary > (
  SELECT AVG(salary)
  FROM employees
  WHERE dept = e.dept
);
```

Here, for **each row**, the inner query is calculated separately.

**Example walkthrough:**

**Row 1:** `1 | Raj | IT | 50000`
→ IT's average salary is 45000
→ 50000 > 45000 → ✅ Raj is included

**Row 2:** `2 | Riya | HR | 25000`
→ HR's average salary is 50000
→ 25000 > 50000 → ❌ Riya not included

So basically, for **each row**, it takes the row's department, calculates **that department's average salary**, and then checks if **that row's salary is greater** than the average. If yes, include the row. If not, skip. This repeats for **every row** — that's what a correlated subquery is.

Whenever we use a value from the **outer query** (like `e.dept`) **inside the inner query**, the inner query is executed **once per row**, using the current row's values.

### Master Summary

- **Simple Subquery** → Inner query is calculated **once**, then compared to **all rows**.
- **Correlated Subquery** → Inner query is calculated **for each row**, using that row's values, like a hidden loop.

That's the key difference — **simple is one-time**, **correlated is per-row**.

**Why the difference exists:**

- **Simple subquery**: The inner query is **not dependent** on the outer query. That's why it gets calculated once, and then the result is compared with all rows.
- **Correlated subquery**: The inner query **depends on** the outer query. So for every row, the inner query gets calculated separately using that row's values, and then it's compared with the outer query. That's the reason the inner query runs again and again per row in a correlated subquery, but only once in a simple subquery.

### CTE + JOIN vs Correlated Subquery

**Example: Find employees whose salary is greater than the average salary of their department.**

We can do this using either CTE + JOIN or a correlated subquery.

- ✅ **CTE + JOIN**: The averages are precomputed **once** for each department, and then the `WHERE` condition (`e.salary > a.avg_salary`) is applied row by row on the joined result — **fast and efficient**.
- ❌ **Correlated subquery**: The average is **recalculated for every row**, then compared — **very inefficient**, especially for large tables.

---

## Tricky Interview Questions

**Rank employees based on their salary, partitioned by department:**

```sql
SELECT fname, lname, dept, salary,
  RANK() OVER (PARTITION BY dept ORDER BY salary DESC)
FROM employees;
```

**Departments where all salaries are unique:**

```sql
SELECT dept
FROM employees
GROUP BY dept
HAVING COUNT(*) = COUNT(DISTINCT salary);
```

---

## PostgreSQL-Only Features

> 🔗 These are things PostgreSQL does that MySQL either can't do or does differently. They are the reason many backend developers pick Postgres.

### SERIAL & IDENTITY

Postgres has no `AUTO_INCREMENT`. Instead, we use `SERIAL` or (the modern way) an `IDENTITY` column.

```sql
-- Old/common way
CREATE TABLE person (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100)
);

-- Modern, SQL-standard way (recommended)
CREATE TABLE person (
  id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name VARCHAR(100)
);
```

- `SERIAL` secretly creates a **sequence** and sets it as the column's default.
- `GENERATED ALWAYS` → you can't manually insert an id. `GENERATED BY DEFAULT` → you can.
- MySQL equivalent: `AUTO_INCREMENT`

### RETURNING

Get the affected row back **in the same query** — no second `SELECT` needed.

```sql
INSERT INTO employees (fname, lname, dept, salary)
VALUES ('Raj', 'Sharma', 'IT', 50000)
RETURNING emp_id;

UPDATE employees SET salary = 60000 WHERE emp_id = 1 RETURNING *;

DELETE FROM employees WHERE emp_id = 5 RETURNING fname, lname;
```

✅ Very useful in Node.js (`pg`): after inserting a user, you instantly get the new `id` back to send in the API response.
❌ MySQL doesn't support `RETURNING` (you'd need `LAST_INSERT_ID()` and another query).

### UPSERT (ON CONFLICT)

**UPSERT = UPDATE + INSERT**: insert the row, but if it already exists, update it (or skip it).

```sql
-- If emp_id 1 already exists → update salary, else insert
INSERT INTO employees (emp_id, fname, salary)
VALUES (1, 'Raj', 70000)
ON CONFLICT (emp_id)
DO UPDATE SET salary = EXCLUDED.salary;

-- If it already exists → just ignore, no error
INSERT INTO employees (emp_id, fname, salary)
VALUES (1, 'Raj', 70000)
ON CONFLICT (emp_id) DO NOTHING;
```

- `EXCLUDED` → refers to the **new row you tried to insert**.
- The conflict column must have a **UNIQUE** or **PRIMARY KEY** constraint.
- MySQL equivalent: `INSERT ... ON DUPLICATE KEY UPDATE`

### DISTINCT ON

Keeps only the **first row of each group**, based on the `ORDER BY`. A short alternative to window functions.

```sql
-- Highest paid employee in each department
SELECT DISTINCT ON (dept) fname, lname, dept, salary
FROM employees
ORDER BY dept, salary DESC;
```

- Step 1: sort by `dept`, then by `salary DESC`
- Step 2: for each `dept`, keep only the **first** row (= highest salary)
- ⚠️ `ORDER BY` must **start with** the same column(s) used in `DISTINCT ON`.
- Same result as `ROW_NUMBER() OVER (PARTITION BY dept ORDER BY salary DESC) = 1`, but shorter.

### JSONB

Postgres can store **JSON documents inside a column** and still query them with SQL, which gives a MongoDB-like flexibility inside a relational DB.

```sql
CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100),
  data JSONB
);

INSERT INTO users (name, data)
VALUES ('Virat', '{"city": "Delhi", "role": "admin", "skills": ["js", "sql"]}');

-- -> returns JSON, ->> returns plain text
SELECT data->>'city' FROM users;

-- Filter by JSON content (@> = "contains")
SELECT name FROM users WHERE data @> '{"role": "admin"}';

-- Speed it up with a GIN index
CREATE INDEX idx_users_data ON users USING GIN (data);
```

- `JSON` stores raw text; **`JSONB` stores binary** → faster to query and can be indexed. Prefer `JSONB`.
- Use JSONB for flexible/optional data. Keep important, frequently-queried fields as **normal columns**.
