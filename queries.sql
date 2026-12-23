
SELECT student_id, first_name, last_name, email
FROM students
ORDER BY first_name ASC, last_name ASC;



SELECT course_id, course_title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, course_title;


SELECT student_id, first_name, last_name
FROM students
WHERE first_name LIKE 'A%';



SELECT s.student_id,
       s.first_name || ' ' || s.last_name AS student_name,
       c.course_title, e.semester, e.grade
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN courses c ON c.course_id = e.course_id
ORDER BY e.semester, student_name, c.course_title;



SELECT c.course_id, c.course_title,
       i.first_name || ' ' || i.last_name AS instructor_name,
       d.department_name
FROM courses c
JOIN instructors i ON i.instructor_id = c.instructor_id
JOIN departments d ON d.department_id = c.department_id
ORDER BY c.course_id;


SELECT c.course_id, c.course_title, COUNT(e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_title
ORDER BY c.course_id;



SELECT c.course_id, c.course_title,
       ROUND(AVG(e.grade), 2) AS average_grade,
       COUNT(*) AS student_count
FROM courses c
JOIN enrollments e ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_title
HAVING COUNT(*) >= 3
ORDER BY average_grade DESC;



SELECT s.student_id, s.first_name, s.last_name,
       COUNT(*) AS course_count
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
WHERE e.semester = 'Fall 2026'
GROUP BY s.student_id, s.first_name, s.last_name
HAVING COUNT(*) > 3
ORDER BY course_count DESC;



SELECT s.student_id, s.first_name, s.last_name,
       ROUND(AVG(e.grade), 2) AS student_average
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
GROUP BY s.student_id, s.first_name, s.last_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY student_average DESC;



SELECT s.student_id, s.first_name, s.last_name,
       COALESCE(SUM(c.credits), 0) AS total_credits
FROM students s
LEFT JOIN enrollments e
       ON e.student_id = s.student_id AND e.semester = 'Fall 2026'
LEFT JOIN courses c ON c.course_id = e.course_id
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY total_credits DESC, s.student_id;



UPDATE enrollments
SET grade = 93
WHERE student_id = 'S001'
  AND course_id = 'CS101'
  AND semester = 'Fall 2026';



DELETE FROM enrollments
WHERE student_id = 'S014'
  AND course_id = 'ENG150'
  AND semester = 'Fall 2026';
