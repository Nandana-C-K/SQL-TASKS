-- 1. Display the total number of students.
USE COLLEGE_DB;
SELECT  count(*) AS 'TOTAL STUDENTS' FROM STUDENTS;
-- 2. Display the number of students whose percentage is available.
SELECT COUNT(PERCENTAGE) AS 'STUDENTS WITH PERCENTAGE' FROM STUDENTS;
-- 3. Display the highest, lowest and average percentage of all students, with the headings
-- Highest, Lowest and Average.
SELECT max(PERCENTAGE) AS HIGHEST,MIN(PERCENTAGE) AS LOWEST, AVG(PERCENTAGE)AS AVERAGE FROM STUDENTS;
-- 4. Display the total number of courses and the total credits in the courses table.
SELECT COUNT(*) AS 'TOTAL COURSES', SUM(CREDITS) AS 'TOTAL CREDITS' FROM COURSES;
-- 5. Display the highest and lowest marks in the enrollments table.
SELECT MAX(MARKS)AS 'HIGHEST MARK', MIN(MARKS)AS 'LOWEST MARK' FROM  ENROLLMENTS;
-- 6. Display the number of students in each department.
SELECT DEPARTMENT, COUNT(*) AS 'TOTAL STUDENTS' FROM STUDENTS GROUP BY DEPARTMENT;
-- 7. Display the number of students from each city.
SELECT CITY, COUNT(*) AS 'TOTAL STUDENTS' FROM STUDENTS GROUP BY CITY;
-- 8. Display the average percentage of each department.
SELECT DEPARTMENT, AVG(PERCENTAGE) AS 'AVERAGE PERCENTAGE' FROM STUDENTS GROUP BY DEPARTMENT;
-- 9. Display the number of students admitted in each year, with the latest year first.
SELECT ADMISSION_YEAR, COUNT(*) AS 'TOTAL STUDENTS' FROM STUDENTS GROUP BY ADMISSION_YEAR ORDER BY ADMISSION_YEAR DESC;
-- 10. Display the number of male and female students in each department.
SELECT DEPARTMENT, GENDER,COUNT(*) AS 'TOTAL STUDENTS' FROM STUDENTS GROUP BY DEPARTMENT, GENDER;
-- 11. Display the average marks of each course in the enrollments table, showing the course ID.
SELECT COURSE_ID, AVG(MARKS) AS 'AVERAGE MARKS' FROM ENROLLMENTS GROUP BY COURSE_ID;
-- 12. Display the student ID and the number of courses for students who are enrolled in at least 2
-- courses
USE COLLEGE_DB;
SELECT STUDENT_ID,COUNT(*) as'total courses' FROM ENROLLMENTS GROUP BY STUDENT_ID HAVING COUNT(*)>=2;
-- 13. Display the cities that have at least 6 students.
select city, count(*) as'total students'from students group by city having count(*) >=6;
-- 14. Display the departments whose average percentage is above 70.
select department, avg(percentage) as' average percentage' from students group by department having avg(percentage) >70;
-- 15. For students admitted in 2022 or later, display the departments whose average percentage
-- is 75 or more.
select department, avg(percentage) as' average percentage' from students where admission_year>=2022 group by department having avg(percentage)>=75;
-- 16. Among enrollments with marks of 80 or more, display the course IDs that have at least 3
-- such enrollments.
select course_id, count(*) as'total enrollment' from enrollments where marks>=80 group by course_id having count(*)>=3;
