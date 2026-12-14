-- Required query set for University Course Registration System
-- Run schema.sql, then data.sql, then this file.

-- Q1: List all students in alphabetical order by name (A to Z).
SELECT student_id, first_name, last_name, email
FROM students
ORDER BY last_name , first_name;

-- Q2: Show all courses with 4 or more credits.
SELECT course_code, course_title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, course_code;

-- Q3: Find students whose first name starts with the letter A (LIKE).
SELECT student_id, first_name, last_name
FROM students
WHERE first_name LIKE 'A%'
ORDER BY first_name, last_name;
