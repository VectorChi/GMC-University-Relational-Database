-- ============================================================
--  QUERY EXECUTION
-- ============================================================

-- -----------------------------------------------
-- Q1: Retrieve all students enrolled in "Database Systems"
-- -----------------------------------------------
SELECT s.student_id,
       s.name        AS student_name,
       s.email,
       e.grade
FROM   students    s
JOIN   enrollments e ON s.student_id = e.student_id
JOIN   courses     c ON e.course_id  = c.course_id
WHERE  c.title = 'Database Systems';


-- -----------------------------------------------
-- Q2: List all courses with their instructors
-- -----------------------------------------------
SELECT c.course_id,
       c.title          AS course_title,
       c.credits,
       i.name           AS instructor_name,
       i.department
FROM   courses     c
JOIN   instructors i ON c.instructor_id = i.instructor_id
ORDER BY c.course_id;


-- -----------------------------------------------
-- Q3: Find students NOT enrolled in any course
-- -----------------------------------------------
SELECT s.student_id,
       s.name,
       s.email
FROM   students s
WHERE  s.student_id NOT IN (
           SELECT DISTINCT student_id FROM enrollments
       );


-- -----------------------------------------------
-- Q4: Update the email address of a student
-- -----------------------------------------------
UPDATE students
SET    email = 'chidi.obi.updated@university.edu'
WHERE  student_id = 1;


-- -----------------------------------------------
-- Q5: Delete a course by its ID (course_id = 3)
-- Enrollments cascade-delete automatically.
-- -----------------------------------------------
DELETE FROM courses
WHERE  course_id = 3;
