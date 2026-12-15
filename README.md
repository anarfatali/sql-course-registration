# University Course Registration System

A PostgreSQL database project for managing university students, departments, instructors, courses, semesters, student phone numbers, and course enrollments.

## Project details

- **DBMS:** PostgreSQL 14+
- **Database name:** `sql_course_registration`
- **Normalization target:** 3NF
- **Tables:** `departments`, `instructors`, `students`, `student_phones`, `courses`, `semesters`, `enrollments`
- **Student:** Anar Fətəliyev
- **Student ID:** M2026200698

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

## Dataset coverage

| Table | Rows | Requirement |
|---|---:|---:|
| departments | 4 | 4 |
| instructors | 6 | 6 |
| students | 15 | 15 |
| courses | 10 | 10 |
| enrollments | 54 | 40 |
| student_phones | 17 | No minimum specified |
| semesters | 2 | At least 2 semesters |

The data intentionally includes:

- one student with no course enrollments (`STU015`);
- one course with no enrollments (`BUS210`);
- a student taking more than three courses in Fall 2026 (`STU001`);
- a student repeating a course in a different semester (`STU001` in `CS101`).

## Constraints and design notes

- Primary and foreign keys are defined in `schema.sql`.
- Student and instructor emails are unique.
- Course credits are restricted to 1-6.
- Grades are restricted to 0-100.
- The composite primary key on `enrollments` prevents duplicate registration of the same student, course, and semester.
- `semesters` has a unique `(term, academic_year)` pair.

## Query notes

`queries.sql` contains Q1-Q12. Q11 (UPDATE) and Q12 (DELETE) are wrapped in transactions and end with `ROLLBACK` so the original sample dataset remains intact when the entire file is executed. Replace the corresponding `ROLLBACK` with `COMMIT` only when you intentionally want to persist those example changes.

## ER diagram

Open [`er_diagram.png`](er_diagram.png) to view the tables, columns, primary/foreign keys, and 1:N relationships. The many-to-many relationship between students and courses is resolved through `enrollments`.
