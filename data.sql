-- Sample data for University Course Registration System
-- Run after schema.sql.

INSERT INTO departments (department_id, department_name, building_name)
VALUES ('DEPT01', 'Computer Science', 'A Block'),
       ('DEPT02', 'Mathematics', 'C Block'),
       ('DEPT03', 'Economics', 'B Block'),
       ('DEPT04', 'Business Administration', 'D Block');

INSERT INTO students (student_id, first_name, last_name, email)
VALUES ('STU001', 'Nigar', 'Quliyeva', 'nigar.quliyeva@aztu.edu.az'),
       ('STU002', 'Murad', 'Ismayilov', 'murad.ismayilov@ciu.edu.az'),
       ('STU003', 'Aylin', 'Rahimli', 'aylin.rahimli@ciu.edu.az'),
       ('STU004', 'Orkhan', 'Mammadli', 'orkhan.mammadli@ciu.edu.az'),
       ('STU005', 'Zahra', 'Huseynli', 'zahra.huseynli@ciu.edu.az'),
       ('STU006', 'Tural', 'Karimov', 'tural.karimov@ciu.edu.az'),
       ('STU007', 'Fatima', 'Aliyeva', 'fatima.aliyeva@ciu.edu.az'),
       ('STU008', 'Emil', 'Mammadov', 'emil.mammadov@ciu.edu.az'),
       ('STU009', 'Lala', 'Abbasova', 'lala.abbasova@ciu.edu.az'),
       ('STU010', 'Rauf', 'Hajiyev', 'rauf.hajiyev@ciu.edu.az'),
       ('STU011', 'Gunel', 'Safarova', 'gunel.safarova@ciu.edu.az'),
       ('STU012', 'Kamal', 'Jafarov', 'kamal.jafarov@ciu.edu.az'),
       ('STU013', 'Ayan', 'Mammadli', 'ayan.mammadli@ciu.edu.az'),
       ('STU014', 'Samir', 'Valiyev', 'samir.valiyev@ciu.edu.az'),
       ('STU015', 'Narmin', 'Huseynova', 'narmin.huseynova@ciu.edu.az');

INSERT INTO instructors (instructor_id, first_name, last_name, email, department_id)
VALUES ('INS001', 'Kamran', 'Aliyev', 'kamran.aliyev@ciu.edu.az', 'DEPT01'),
       ('INS002', 'Farid', 'Hasanov', 'farid.hasanov@ciu.edu.az', 'DEPT01'),
       ('INS003', 'Narmin', 'Aliyeva', 'narmin.aliyeva@ciu.edu.az', 'DEPT02'),
       ('INS004', 'Elvin', 'Sadiqov', 'elvin.sadiqov@ciu.edu.az', 'DEPT03'),
       ('INS005', 'Leyla', 'Mammadova', 'leyla.mammadova@ciu.edu.az', 'DEPT04'),
       ('INS006', 'Orkhan', 'Rasulov', 'orkhan.rasulov@ciu.edu.az', 'DEPT04');

INSERT INTO courses (course_code, course_title, credits, department_id, instructor_id)
VALUES ('CS101', 'Introduction to Programming', 5, 'DEPT01', 'INS001'),
       ('CS205', 'Database Systems', 5, 'DEPT01', 'INS002'),
       ('CS220', 'Data Structures', 5, 'DEPT01', 'INS001'),
       ('CS230', 'Software Engineering', 4, 'DEPT01', 'INS002'),
       ('MTH120', 'Linear Algebra', 4, 'DEPT02', 'INS003'),
       ('MTH210', 'Probability and Statistics', 4, 'DEPT02', 'INS003'),
       ('ECO130', 'Microeconomics', 4, 'DEPT03', 'INS004'),
       ('ECO220', 'Principles of Finance', 4, 'DEPT03', 'INS004'),
       ('BUS110', 'Principles of Management', 4, 'DEPT04', 'INS005'),
       ('BUS210', 'Business Analytics', 4, 'DEPT04', 'INS006');

INSERT INTO semesters (semester_id, term, academic_year)
VALUES (1, 'Fall', 2026),
       (2, 'Spring', 2027);

INSERT INTO student_phones (student_id, phone_number)
VALUES ('STU001', '050-321-7890'),
       ('STU001', '055-120-4499'),
       ('STU002', '070-444-2211'),
       ('STU003', '051-222-1133'),
       ('STU003', '077-333-4422'),
       ('STU004', '055-441-2030'),
       ('STU005', '050-700-1122'),
       ('STU006', '070-330-3344'),
       ('STU007', '055-601-7788'),
       ('STU008', '050-882-1144'),
       ('STU009', '070-445-9080'),
       ('STU010', '051-999-1001'),
       ('STU011', '055-310-2200'),
       ('STU012', '070-115-6677'),
       ('STU013', '050-222-9001'),
       ('STU014', '077-808-3300'),
       ('STU015', '055-333-9090');

INSERT INTO enrollments (student_id, course_code, semester_id, grade)
VALUES ('STU001', 'CS101', 1, 95),
       ('STU001', 'CS205', 1, 92),
       ('STU001', 'CS220', 1, 96),
       ('STU001', 'MTH120', 1, 91),
       ('STU001', 'MTH210', 1, 94),
       ('STU002', 'CS101', 1, 76),
       ('STU002', 'CS205', 1, 82),
       ('STU002', 'CS230', 1, 79),
       ('STU003', 'MTH120', 1, 96),
       ('STU003', 'MTH210', 1, 93),
       ('STU003', 'ECO130', 1, 87),
       ('STU004', 'CS101', 1, 68),
       ('STU004', 'MTH120', 1, 74),
       ('STU004', 'BUS110', 1, 80),
       ('STU005', 'CS205', 1, 88),
       ('STU005', 'CS220', 1, 84),
       ('STU005', 'ECO130', 1, 86),
       ('STU006', 'CS101', 1, 81),
       ('STU006', 'CS230', 1, 78),
       ('STU006', 'BUS110', 1, 83),
       ('STU007', 'CS220', 1, 90),
       ('STU007', 'MTH210', 1, 89),
       ('STU007', 'ECO220', 1, 91),
       ('STU008', 'CS205', 1, 75),
       ('STU008', 'ECO130', 1, 80),
       ('STU008', 'BUS110', 1, 77),
       ('STU009', 'CS230', 1, 85),
       ('STU009', 'MTH120', 1, 88),
       ('STU009', 'ECO220', 1, 82),
       ('STU010', 'CS101', 1, 92),
       ('STU010', 'CS220', 1, 87),
       ('STU010', 'MTH210', 1, 94),
       ('STU011', 'CS205', 1, 79),
       ('STU011', 'ECO220', 1, 84),
       ('STU011', 'BUS110', 1, 86),
       ('STU012', 'CS230', 1, 73),
       ('STU012', 'MTH120', 1, 81),
       ('STU012', 'ECO130', 1, 78),
       ('STU013', 'CS101', 1, 89),
       ('STU013', 'CS205', 1, 91),
       ('STU013', 'ECO220', 1, 88),
       ('STU014', 'BUS110', 1, 82),
       ('STU014', 'MTH210', 1, 85),
       ('STU014', 'ECO130', 1, 83);