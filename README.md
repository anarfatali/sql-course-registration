# University Course Registration System

A PostgreSQL database project for managing university students, departments, instructors, courses, semesters, student phone numbers, and course enrollments.

## Project details

- **DBMS:** PostgreSQL 14+
- **Database name:** `sql_course_registration`
- **Normalization target:** 3NF
- **Tables:** `departments`, `instructors`, `students`, `student_phones`, `courses`, `semesters`, `enrollments`
- **Student:** Anar Fətəliyev, Ilafər Əzizli
- **Student ID:** M2026200698, M2026200696

## Repository contents

```text
sql-course-registration/
├── README.md
├── normalization.pdf
├── er_diagram.png
├── schema.sql
├── data.sql
└── queries.sql
```

## Database setup

Create an empty PostgreSQL database:

```bash
createdb sql_course_registration
```

Run the files in this exact order:

```bash
psql -d sql_course_registration -f schema.sql
psql -d sql_course_registration -f data.sql
psql -d sql_course_registration -f queries.sql
```
