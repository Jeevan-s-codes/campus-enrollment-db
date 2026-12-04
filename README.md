# Campus Enrollment Relational Database

A lightweight relational database built in SQL to model student registrations, course catalogs, and multi-course enrollments.

## Database Schema
- **Students**: Stores student profiles (`student_id` PK, `full_name`, `email`, `academic_year`).
- **Courses**: Stores available courses (`course_id` PK, `course_code`, `course_title`, `duration_weeks`).
- **Enrollments**: Junction table linking students to courses (`enrollment_id` PK, `student_id` FK, `course_id` FK, `enrollment_date`).

## Key SQL Concepts Demonstrated
- **Schema & Data Integrity**: Primary keys, foreign keys, `NOT NULL`, and `UNIQUE` constraints.
- **Data Retrieval**: Filtering (`WHERE`), sorting (`ORDER BY`), and pagination (`LIMIT`).
- **Aggregations**: Row counting (`COUNT`) and categorical grouping (`GROUP BY`).
- **Relational Joins**: Multi-table `INNER JOIN` queries connecting students to enrolled courses.
- **Safe Mutations**: Scoped `UPDATE` statements verified with pre- and post-execution `SELECT` checks.

## How to Run
1. Open [SQLite Fiddle](https://sqlite.org/fiddle/) or any local SQLite/PostgreSQL client.
2. Copy and execute the contents of `schema_and_queries.sql`.
3. Inspect the query outputs in the `results/` folder.

## Reflection
- **Easiest part**: Writing basic `SELECT`, `WHERE`, and `ORDER BY` queries to filter single tables.
- **Most challenging part**: Ensuring foreign key references matched existing primary keys when inserting into the `Enrollments` junction table.
- **Key takeaway**: Splitting data into normalized tables eliminates duplicate records and keeps updates safe and consistent.
