# University Course Registration System

A PostgreSQL database project for managing university students, departments, instructors, courses, semesters, student phone numbers, and course enrollments.

> The university and all sample people/contact details are fictional and are used only for this academic project.

## Project details

- **DBMS:** PostgreSQL 14+
- **Database name:** `ciu_course_registration`
- **Normalization target:** 3NF
- **Tables:** `departments`, `instructors`, `students`, `student_phones`, `courses`, `semesters`, `enrollments`
- **Student:** Anar Fətəliyev
- **Student ID:** TODO - add your AzTU student ID before submission

## Repository contents

```text
ciu-course-registration/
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
createdb ciu_course_registration
```

Run the files in this exact order:

```bash
psql -d ciu_course_registration -f schema.sql
psql -d ciu_course_registration -f data.sql
psql -d ciu_course_registration -f queries.sql
```

You can also open the files in pgAdmin and execute them in the same order. `schema.sql` drops and recreates only the project tables, so running it again resets the sample database.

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

## Git commit requirement

The assignment asks for at least 6 meaningful commits made on at least 3 different days. The local repository contains an initial sequence of meaningful commits made on the project preparation date. Those commits do **not** by themselves satisfy the three-distinct-days condition. Continue working on the project on two additional calendar days, make genuine improvements, and commit them separately. Do not backdate commits.

Suggested follow-up work:

1. Review the normalization explanation and revise any wording based on your own understanding; commit the revision on a later day.
2. Run the SQL scripts in PostgreSQL, record any fixes or validation notes, and commit those real changes on another later day.

## Before submission

- Add your AzTU student ID above.
- Run all three SQL files in order in an empty database.
- Check that Q1-Q12 return meaningful results.
- Open the ER diagram and make sure it matches `schema.sql`.
- Ensure the GitHub repository is public, or add the instructor as a collaborator.
- Submit the GitHub repository URL through Blackboard before the deadline.
