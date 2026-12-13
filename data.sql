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