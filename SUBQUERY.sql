-- 1. Display the first name and percentage of students whose percentage is above the average percentage.
USE COLLEGE_DB;
SELECT FIRST_NAME, PERCENTAGE FROM STUDENTS WHERE PERCENTAGE >(SELECT AVG(PERCENTAGE) FROM STUDENTS);
-- 2. Display the first name and percentage of the student with the highest percentage.
SELECT FIRST_NAME, PERCENTAGE FROM STUDENTS WHERE PERCENTAGE =(SELECT MAX(PERCENTAGE) FROM STUDENTS);
-- 3. Display the first name and department of students who are in the same department as Parvathy.
SELECT FIRST_NAME,DEPARTMENT FROM STUDENTS WHERE DEPARTMENT IN(SELECT DEPARTMENT FROM STUDENTS WHERE FIRST_NAME='PARVATHY');
-- 4. Display the enrollment ID and marks of enrollments with marks above the average marks of all enrollments.
SELECT ENROLLMENT_ID,MARKS FROM ENROLLMENTS WHERE MARKS>(SELECT AVG(MARKS) FROM ENROLLMENTS);
-- 5. Display the course name and credits of courses that have more credits than the average credits.
SELECT COURSE_NAME, CREDITS FROM COURSES WHERE CREDITS>(SELECT AVG(CREDITS) FROM COURSES);
-- 6. Display the departments whose average percentage is above the average percentage of all students.
SELECT DEPARTMENT FROM STUDENTS GROUP BY DEPARTMENT HAVING AVG(PERCENTAGE)> (SELECT AVG(PERCENTAGE) FROM STUDENTS);