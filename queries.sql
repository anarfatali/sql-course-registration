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

-- Q4: Show each enrollment with the student's name, course title, semester and grade (JOIN).
SELECT e.student_id,
       s.first_name || ' ' || s.last_name   AS student_name,
       c.course_title,
       sem.term || ' ' || sem.academic_year AS semester,
       e.grade
FROM enrollments AS e
         JOIN students AS s ON s.student_id = e.student_id
         JOIN courses AS c ON c.course_code = e.course_code
         JOIN semesters AS sem ON sem.semester_id = e.semester_id
ORDER BY sem.academic_year, sem.term, student_name, c.course_code;

-- Q5: Show every course with its instructor and department.
SELECT c.course_code,
       c.course_title,
       i.first_name || ' ' || i.last_name AS instructor_name,
       d.department_name
FROM courses AS c
         JOIN instructors AS i ON i.instructor_id = c.instructor_id
         JOIN departments AS d ON d.department_id = c.department_id
ORDER BY c.course_code;
