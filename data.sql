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