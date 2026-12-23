# Student Course Registration Database
**Students:** [Rauf Efendiyev , Emin Khalilov]  
**Student IDs:** [M2026200708, M2026200694]  
**DBMS:** PostgreSQL 15+

## Project overview
A normalized relational database for university student course registration. It stores departments, instructors, students, student phone numbers, courses and semester enrollments.

## Files
- `normalization.pdf` — explanation of anomalies and 1NF, 2NF, 3NF.
- `er_diagram.png` — final relational design and cardinalities.
- `schema.sql` — creates all tables, keys, constraints and indexes.
- `data.sql` — inserts fictional sample data.
- `queries.sql` — answers Q1–Q12 from the assignment.

## Run order
1. Create an empty PostgreSQL database.
2. Execute `schema.sql`.
3. Execute `data.sql`.
4. Execute `queries.sql`.

The scripts use PostgreSQL syntax. `schema.sql` drops existing project tables before recreating them, so do not run it in a database containing data you need to keep.

## Design summary
- A department has many instructors and courses.
- An instructor belongs to one department and teaches courses.
- A department offers many courses.
- A student can have multiple phone numbers.
- Students and courses have a many-to-many relationship resolved by `enrollments`.
- The primary key of `enrollments` is `(student_id, course_id, semester)`, preventing duplicate registration for the same course in the same semester.

## Sample data requirements
The data includes 4 departments, 6 instructors, 15 students, 11 courses and more than 40 enrollments across Fall 2026 and Spring 2027. It also includes an un-enrolled course and a student with no enrollments.

## GitHub
Create meaningful commits as you work. Do not fabricate commit dates or commit history. Suggested commit messages:
1. `Add normalization analysis`
2. `Add final ER diagram`
3. `Create normalized PostgreSQL schema`
4. `Insert fictional sample data`
5. `Add required SQL queries`
6. `Write project README`
