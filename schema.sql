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

CREATE TABLE semesters
(
    semester_id   SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    term          VARCHAR(10) NOT NULL,
    academic_year SMALLINT    NOT NULL,
    CONSTRAINT chk_semesters_term CHECK (term IN ('Fall', 'Spring', 'Summer', 'Winter')),
    CONSTRAINT chk_semesters_year CHECK (academic_year BETWEEN 2000 AND 2100),
    CONSTRAINT uq_semesters_term_year UNIQUE (term, academic_year)
);

CREATE TABLE student_phones
(
    student_id   VARCHAR(6)  NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    CONSTRAINT pk_student_phones PRIMARY KEY (student_id, phone_number),
    CONSTRAINT chk_student_phones_length CHECK (length(trim(phone_number)) BETWEEN 7 AND 20),
    CONSTRAINT fk_student_phones_student
        FOREIGN KEY (student_id) REFERENCES students (student_id) ON DELETE CASCADE
);

CREATE TABLE enrollments
(
    student_id  VARCHAR(6)    NOT NULL,
    course_code VARCHAR(10)   NOT NULL,
    semester_id SMALLINT      NOT NULL,
    grade       NUMERIC(5, 2) NOT NULL,
    CONSTRAINT pk_enrollments PRIMARY KEY (student_id, course_code, semester_id),
    CONSTRAINT chk_enrollments_grade CHECK (grade BETWEEN 0 AND 100),
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (student_id) REFERENCES students (student_id),
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (course_code) REFERENCES courses (course_code),
    CONSTRAINT fk_enrollments_semester
        FOREIGN KEY (semester_id) REFERENCES semesters (semester_id)
);

COMMIT;