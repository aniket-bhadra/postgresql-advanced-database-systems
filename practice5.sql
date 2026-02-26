CREATE TABLE students (
s_id SERIAL PRIMARY KEY,
name VARCHAR(100) NOT NULL
);

CREATE TABLE courses (
c_id SERIAL PRIMARY KEY,
name VARCHAR(100) NOT NULL,
fee NUMERIC NOT NULL
);


CREATE TABLE enrollment (
enrollment_id SERIAL PRIMARY KEY,
s_id INT NOT NULL,
c_id INT NOT NULL,
enrollment_date DATE NOT NULL,
FOREIGN KEY (s_id) REFERENCES students(s_id),
FOREIGN KEY (c_id) REFERENCES courses(c_id)
);

insert into students (name) values ('Raju'), ('Sham'), ('Alex');
insert into courses (name,fee) values('Mathematics',500.00), ('Physics',600.00), ('Chemistry',700.00);
INSERT INTO enrollment (s_id, c_id, enrollment_date)
VALUES
(1, 1, '2024-01-01'), -- Raju enrolled in Mathematics
(1, 2, '2024-01-15'), --Raju enrolled in Physics
(2, 1, '2024-02-01'), --Sham enrolled in Mathematics
(2, 3, '2024-02-15'), --Sham enrolled in Chemistry
(3, 3, '2024-03-25'); -- Sham enrolled in Chemistry





select * from students;
select * from courses;
select * from enrollment;

select s.name,count(c.c_id),sum(c.fee) from enrollment as e 
inner join
students as s on e.s_id=s.s_id
inner join
courses as c on e.c_id=c.c_id group by s.name;




