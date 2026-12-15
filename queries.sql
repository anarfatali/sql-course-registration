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

-- Q6: Count students in every course, including courses with zero enrollments (LEFT JOIN + GROUP BY).
SELECT c.course_code,
       c.course_title,
       COUNT(e.student_id) AS student_count
FROM courses AS c
         LEFT JOIN enrollments AS e ON e.course_code = c.course_code
GROUP BY c.course_code, c.course_title
ORDER BY c.course_code;

-- Q7: Show average grade for courses with at least 3 enrollments (HAVING).
SELECT c.course_code,
       c.course_title,
       COUNT(e.student_id)    AS enrollment_count,
       ROUND(AVG(e.grade), 2) AS average_grade
FROM courses AS c
         JOIN enrollments AS e ON e.course_code = c.course_code
GROUP BY c.course_code, c.course_title
HAVING COUNT(e.student_id) >= 3
ORDER BY average_grade DESC;

-- Q8: Find students taking more than 3 courses in Fall 2026.
SELECT s.student_id,
       s.first_name || ' ' || s.last_name AS student_name,
       COUNT(e.course_code)               AS course_count
FROM students AS s
         JOIN enrollments AS e ON e.student_id = s.student_id
         JOIN semesters AS sem ON sem.semester_id = e.semester_id
WHERE sem.term = 'Fall'
  AND sem.academic_year = 2026
GROUP BY s.student_id, s.first_name, s.last_name
HAVING COUNT(e.course_code) > 3
ORDER BY course_count DESC, student_name;

-- Q9: Find students whose average grade is above the overall average grade (subquery / CTE).
WITH student_averages AS (SELECT student_id, AVG(grade) AS average_grade
                          FROM enrollments
                          GROUP BY student_id),
     overall_average AS (SELECT AVG(grade) AS average_grade
                         FROM enrollments)
SELECT s.student_id,
       s.first_name || ' ' || s.last_name AS student_name,
       ROUND(sa.average_grade, 2)         AS student_average,
       ROUND(oa.average_grade, 2)         AS overall_average
FROM student_averages AS sa
         JOIN students AS s ON s.student_id = sa.student_id
         CROSS JOIN overall_average AS oa
WHERE sa.average_grade > oa.average_grade
ORDER BY student_average DESC;

-- Q10: Show each student's total credits in Fall 2026, highest first (students with no courses show 0).
SELECT s.student_id,
       s.first_name || ' ' || s.last_name AS student_name,
       COALESCE(SUM(c.credits), 0)        AS total_credits
FROM students AS s
         LEFT JOIN enrollments AS e
                   ON e.student_id = s.student_id
                       AND e.semester_id = (SELECT semester_id
                                            FROM semesters
                                            WHERE term = 'Fall'
                                              AND academic_year = 2026)
         LEFT JOIN courses AS c ON c.course_code = e.course_code
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY total_credits DESC, student_name;

-- Q11: UPDATE: correct STU004's CS101 grade in Fall 2026 from 68 to 74.
BEGIN;
UPDATE enrollments
SET grade = 74
WHERE student_id = 'STU004'
  AND course_code = 'CS101'
  AND semester_id = (SELECT semester_id
                     FROM semesters
                     WHERE term = 'Fall'
                       AND academic_year = 2026);
SELECT *
FROM enrollments
WHERE student_id = 'STU004'
  AND course_code = 'CS101';
ROLLBACK;

-- Q12: DELETE: remove STU014's ECO130 enrollment in Spring 2027.
BEGIN;
DELETE
FROM enrollments
WHERE student_id = 'STU014'
  AND course_code = 'ECO130'
  AND semester_id = (SELECT semester_id
                     FROM semesters
                     WHERE term = 'Spring'
                       AND academic_year = 2027)
RETURNING *;
ROLLBACK;
