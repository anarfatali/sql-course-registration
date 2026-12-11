-- University Course Registration System
-- Run this file first.

BEGIN;

-- Drop dependent tables before their parent tables.
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS semesters;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments
(
    department_id   VARCHAR(6) PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    building_name   VARCHAR(60)  NOT NULL
);

CREATE TABLE students
(
    student_id VARCHAR(6) PRIMARY KEY,
    first_name VARCHAR(60)  NOT NULL,
    last_name  VARCHAR(60)  NOT NULL,
    email      VARCHAR(150) NOT NULL UNIQUE
);

COMMIT;