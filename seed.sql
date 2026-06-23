-- ============================================================
--  SAMPLE DATA
-- ============================================================

-- -----------------------------------------------
-- Instructors (insert first — courses depend on them)
-- -----------------------------------------------
INSERT INTO instructors (name, department) VALUES
    ('Dr. Ada Okonkwo',    'Computer Science'),
    ('Prof. James Eze',    'Mathematics'),
    ('Dr. Ngozi Bello',    'Information Technology');

-- -----------------------------------------------
-- Courses
-- -----------------------------------------------
INSERT INTO courses (title, credits, instructor_id) VALUES
    ('Database Systems',         3, 1),   -- taught by Dr. Ada Okonkwo
    ('Calculus II',              4, 2),   -- taught by Prof. James Eze
    ('Network Security',         3, 3);   -- taught by Dr. Ngozi Bello

-- -----------------------------------------------
-- Students
-- -----------------------------------------------
INSERT INTO students (name, email, age) VALUES
    ('Chidi Obi',      'chidi.obi@university.edu',      21),
    ('Amara Nwosu',    'amara.nwosu@university.edu',     20),
    ('Emeka Adeyemi',  'emeka.adeyemi@university.edu',   23),
    ('Fatima Garba',   'fatima.garba@university.edu',    19);  -- not enrolled in any course

-- -----------------------------------------------
-- Enrollments  (student_id, course_id, grade)
-- -----------------------------------------------
INSERT INTO enrollments (student_id, course_id, grade) VALUES
    (1, 1, 'A'),   -- Chidi  → Database Systems
    (1, 2, 'B'),   -- Chidi  → Calculus II
    (2, 1, 'B'),   -- Amara  → Database Systems
    (3, 3, 'A');   -- Emeka  → Network Security
    -- Fatima (student_id=4) has no enrollments
