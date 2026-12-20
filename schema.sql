-- Student Course Registration Database
-- DBMS: PostgreSQL 15+
-- Run this file first in an empty database.

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id   INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    building        VARCHAR(100) NOT NULL
);

CREATE TABLE instructors (
    instructor_id   INT PRIMARY KEY,
    first_name      VARCHAR(50) NOT NULL,
    last_name       VARCHAR(50) NOT NULL,
    email           VARCHAR(120) NOT NULL UNIQUE,
    department_id   INT NOT NULL,
    CONSTRAINT fk_instructor_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE students (
    student_id  VARCHAR(10) PRIMARY KEY,
    first_name  VARCHAR(50) NOT NULL,
    last_name   VARCHAR(50) NOT NULL,
    email       VARCHAR(120) NOT NULL UNIQUE
);

CREATE TABLE student_phones (
    phone_id    INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id  VARCHAR(10) NOT NULL,
    phone       VARCHAR(20) NOT NULL UNIQUE,
    CONSTRAINT fk_phone_student
        FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE
);

CREATE TABLE courses (
    course_id       VARCHAR(10) PRIMARY KEY,
    course_title    VARCHAR(120) NOT NULL,
    credits         INT NOT NULL CHECK (credits BETWEEN 1 AND 6),
    department_id   INT NOT NULL,
    instructor_id   INT NOT NULL,
    CONSTRAINT fk_course_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id),
    CONSTRAINT fk_course_instructor
        FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

CREATE TABLE enrollments (
    student_id  VARCHAR(10) NOT NULL,
    course_id   VARCHAR(10) NOT NULL,
    semester    VARCHAR(30) NOT NULL,
    grade       NUMERIC(5,2) CHECK (grade BETWEEN 0 AND 100),
    PRIMARY KEY (student_id, course_id, semester),
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- Helpful indexes for common joins and filtering
CREATE INDEX idx_enrollments_course ON enrollments(course_id);
CREATE INDEX idx_courses_department ON courses(department_id);
