-- =====================================================
-- CREATE DATABASE
-- =====================================================

DROP DATABASE IF EXISTS route;
CREATE DATABASE route;
USE route;

-- =====================================================
-- 1. COURSES TABLE
-- =====================================================

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL,
    course_fee DECIMAL(10,2)
);

INSERT INTO courses VALUES
(1, 'Data Analytics', 12000.00),
(2, 'Data Science', 18000.00),
(3, 'Python Programming', 8000.00),
(4, 'Web Development', 15000.00);

-- =====================================================
-- 2. STUDENTS TABLE
-- =====================================================

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(30),
    last_name VARCHAR(30),
    city VARCHAR(30),
    course_id INT,
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO students VALUES
(1, 'Asha', 'Menon', 'Kochi', 1),
(2, 'Ravi', 'Kumar', 'Thrissur', 2),
(3, 'Meera', 'Nair', 'Calicut', 1),
(4, 'Kiran', 'Das', 'Palakkad', 3),
(5, 'Anjali', 'Rajan', 'Ernakulam', 2),
(6, 'Arjun', 'Krishnan', 'Kochi', 1),
(7, 'Sneha', 'Thomas', 'Kakkanad', 3),
(8, 'Rahul', 'Varma', 'Aluva', 4),
(9, 'Diya', 'Joseph', 'Kakkanad', 2),
(10, 'Vishnu', 'Mohan', 'Kollam', 1);

-- =====================================================
-- 3. TRAINERS TABLE
-- =====================================================

CREATE TABLE trainers (
    trainer_id INT PRIMARY KEY,
    trainer_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    city VARCHAR(30)
);

INSERT INTO trainers VALUES
(1, 'Akhil Kumar', 'akhil@gmail.com', 'Kochi'),
(2, 'Neha Menon', 'neha@gmail.com', 'Thrissur'),
(3, 'Rahul Das', 'rahul@gmail.com', 'Calicut'),
(4, 'Anu Thomas', 'anu@gmail.com', 'Kochi'),
(5, 'Vivek Nair', 'vivek@gmail.com', 'Palakkad'),
(6, 'Sneha Raj', 'sneha@gmail.com', 'Aluva'),
(7, 'Arun Mohan', 'arun@gmail.com', 'Kollam'),
(8, 'Divya Suresh', 'divya@gmail.com', 'Thrissur');

-- =====================================================
-- 4. DISPLAY TABLES
-- =====================================================
set sql_safe_updates =1;
SELECT * FROM courses;
delete from courses where course_id =1;
SELECT * FROM students;
SELECT * FROM trainers;
delete from students where student_id = 1;
delete from students where city='kakkanad';
update students  set city = 'Aluva' where student_id =5;
update students set city='kannur'where student_id=4;
update courses set course_fee= 9000 where course_id=1;
update courses set course_fee= course_fee + 500 where course_id=3;
update students set city = 'Eranakulam' where city in ('aluva','kochi','kannur');
select course_fee,(course_fee*10/100) as discount from courses;
alter table courses  add column discount decimal(10,2);
update courses set discount = course_fee*0.1;
alter table courses add column final_fee decimal(10,2);
update courses set final_fee = course_fee - discount;
alter table trainers add column mobile char(10);
update trainers set mobile =
