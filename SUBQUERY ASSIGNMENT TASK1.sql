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
SELECT DEPARTMENT FROM STUDENTS GROUP BY DEPARTMENT HAVING AVG(PERCENTAGE) > (SELECT AVG(PERCENTAGE)FROM STUDENTS);
-- 6. Display the first name of students who are enrolled in course 101.
SELECT FIRST_NAME FROM STUDENTS WHERE STUDENT_ID IN (SELECT STUDENT_ID FROM ENROLLMENTS WHERE COURSE_ID = 101);
-- 7. Display the first name of students who are not enrolled in any course.
SELECT FIRST_NAME FROM STUDENTS WHERE STUDENT_ID NOT IN (SELECT STUDENT_ID FROM ENROLLMENTS);
-- 8. Display the course name of courses in which at least one student scored above 90.
SELECT COURSE_NAME FROM COURSES WHERE COURSE_ID IN (SELECT COURSE_ID FROM ENROLLMENTS WHERE MARKS>90);
-- 9. Display the first name of students who have at least one semester result recorded.
SELECT FIRST_NAME FROM STUDENTS WHERE STUDENT_ID IN (SELECT STUDENT_ID FROM SEMESTER_RESULTS);
-- 10. Display the first name and percentage of students whose percentage is higher than every Mechanical student's percentage. Ignore students whose percentage is not available.
SELECT FIRST_NAME, PERCENTAGE FROM STUDENTS WHERE PERCENTAGE IS NOT NULL AND PERCENTAGE > ALL (SELECT PERCENTAGE FROM STUDENTS WHERE DEPARTMENT = 'Mechanical'AND PERCENTAGE IS NOT NULL);
-- 11. Display the first name and percentage of students whose percentage is higher than at least one Commerce student's percentage. Ignore students whose percentage is not available.
SELECT FIRST_NAME, PERCENTAGE FROM STUDENTS WHERE PERCENTAGE IS NOT NULL AND PERCENTAGE > ANY (SELECT PERCENTAGE FROM STUDENTS WHERE DEPARTMENT = 'Commerce'AND PERCENTAGE IS NOT NULL);
-- 12. Display the departments whose average percentage is above the average percentage of all students.
SELECT DEPARTMENT FROM STUDENTS GROUP BY DEPARTMENT HAVING AVG(PERCENTAGE) > (SELECT AVG(PERCENTAGE)FROM STUDENTS);
