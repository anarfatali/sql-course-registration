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

CREATE TABLE instructors
(
    instructor_id VARCHAR(6) PRIMARY KEY,
    first_name    VARCHAR(60)  NOT NULL,
    last_name     VARCHAR(60)  NOT NULL,
    email         VARCHAR(150) NOT NULL UNIQUE,
    department_id VARCHAR(6)   NOT NULL,
    CONSTRAINT fk_instructors_department
        FOREIGN KEY (department_id) REFERENCES departments (department_id)
);

CREATE TABLE courses
(
    course_code   VARCHAR(10) PRIMARY KEY,
    course_title  VARCHAR(120) NOT NULL,
    credits       SMALLINT     NOT NULL,
    department_id VARCHAR(6)   NOT NULL,
    instructor_id VARCHAR(6)   NOT NULL,
    CONSTRAINT chk_courses_credits CHECK (credits BETWEEN 1 AND 6),
    CONSTRAINT fk_courses_department
        FOREIGN KEY (department_id) REFERENCES departments (department_id),
    CONSTRAINT fk_courses_instructor
        FOREIGN KEY (instructor_id) REFERENCES instructors (instructor_id)
);

COMMIT;