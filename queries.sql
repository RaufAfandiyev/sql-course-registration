-- Student Course Registration: required queries
-- Run schema.sql, then data.sql, then this file.
-- Q1: List all students in alphabetical order by first and last name.
SELECT student_id, first_name, last_name, email
FROM students
ORDER BY first_name ASC, last_name ASC;

-- Q2: Show all courses with 4 or more credits.
SELECT course_id, course_title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, course_title;

-- Q3: Find students whose first name starts with 'A'.
SELECT student_id, first_name, last_name
FROM students
WHERE first_name LIKE 'A%';

-- Q4: Show every enrollment with student name, course title, semester and grade.
SELECT s.student_id,
       s.first_name || ' ' || s.last_name AS student_name,
       c.course_title, e.semester, e.grade
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN courses c ON c.course_id = e.course_id
ORDER BY e.semester, student_name, c.course_title;

-- Q5: Show each course with its instructor and department.
SELECT c.course_id, c.course_title,
       i.first_name || ' ' || i.last_name AS instructor_name,
       d.department_name
FROM courses c
JOIN instructors i ON i.instructor_id = c.instructor_id
JOIN departments d ON d.department_id = c.department_id
ORDER BY c.course_id;

-- Q6: Count students in every course, including courses with zero enrollments.
SELECT c.course_id, c.course_title, COUNT(e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_title
ORDER BY c.course_id;

-- Q7: Show average grade for courses with at least 3 enrolled students.
SELECT c.course_id, c.course_title,
       ROUND(AVG(e.grade), 2) AS average_grade,
       COUNT(*) AS student_count
FROM courses c
JOIN enrollments e ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_title
HAVING COUNT(*) >= 3
ORDER BY average_grade DESC;

-- Q8: Find students taking more than 3 courses in Fall 2026.
SELECT s.student_id, s.first_name, s.last_name,
       COUNT(*) AS course_count
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
WHERE e.semester = 'Fall 2026'
GROUP BY s.student_id, s.first_name, s.last_name
HAVING COUNT(*) > 3
ORDER BY course_count DESC;

-- Q9: Find students whose average grade is above the overall average grade.
SELECT s.student_id, s.first_name, s.last_name,
       ROUND(AVG(e.grade), 2) AS student_average
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
GROUP BY s.student_id, s.first_name, s.last_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY student_average DESC;

-- Q10: Show each student's total credits in Fall 2026, highest first.
SELECT s.student_id, s.first_name, s.last_name,
       COALESCE(SUM(c.credits), 0) AS total_credits
FROM students s
LEFT JOIN enrollments e
       ON e.student_id = s.student_id AND e.semester = 'Fall 2026'
LEFT JOIN courses c ON c.course_id = e.course_id
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY total_credits DESC, s.student_id;

-- Q11: UPDATE - correct one student's grade in one course.
UPDATE enrollments
SET grade = 93
WHERE student_id = 'S001'
  AND course_id = 'CS101'
  AND semester = 'Fall 2026';

-- Q12: DELETE - remove one specific enrollment (student withdraws).
DELETE FROM enrollments
WHERE student_id = 'S014'
  AND course_id = 'ENG150'
  AND semester = 'Fall 2026';
