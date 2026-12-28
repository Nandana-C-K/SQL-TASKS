-- 1.Display each student's first name and percentage, showing 0 where the percentage is not yet available.
USE COLLEGE_DB;
SELECT * FROM STUDENTS;
SELECT FIRST_NAME,PERCENTAGE, IFNULL(PERCENTAGE,0) FROM STUDENTS;
-- 2. Display each enrollment ID and marks, showing the text "Result awaited" where the marks have not been entered.
SELECT ENROLLMENT_ID,MARKS,IFNULL(MARKS,'RESULT AWAITED') FROM ENROLLMENTS;
-- 3. Display the average percentage of all students, and then the average percentage if students without a percentage are counted as 0. Use the headings Average and Average With Zeros.
SELECT AVG(PERCENTAGE) AS'AVERAGE', AVG(IFNULL(PERCENTAGE,0)) AS 'AVERAGE WITH ZEROS' FROM STUDENTS;
-- 4. Display each student's first name and the first phone number available from the mobile, home phone and guardian's phone, in that order, showing "No phone" if there is none.

-- 5. Display each student's first name and course ID, showing the text "Not enrolled" for students who are not enrolled in any course.
-- 6. Display the first names of students who have no phone number at all.
-- 7. For students who have a percentage, display the first name and a band: "Top" for 85 or more, "Mid" for 70 or more, and "Low" for the rest.
-- 8. Display the number of students in each grade: "Distinction" for 75 or more, "First Class" for 60 or more, "Second Class" for the rest, and "Result awaited" for students without a percentage.
-- 9. Display each enrollment ID and marks with a result: "Excellent" for 90 or more, "Good" for 75 or more, "Average" for the rest, and "Awaited" where the marks are missing.
-- 10. Display each student's first name and state: "Kerala" for Kochi, Thrissur, Kozhikode and Trivandrum, "Tamil Nadu" for Chennai, and "Karnataka" for Bengaluru.
-- 11. Display each student's first name and a grade: "Distinction" for 75 or more, "First Class" for 60 or more, "Second Class" for the rest, and "Result awaited" for students without a percentage.


