-- ============================================================
--  UNIVERSITY INFORMATION SYSTEM
--  Schema Design (3NF Normalized)
-- ============================================================

-- -----------------------------------------------
-- TABLE: students
-- -----------------------------------------------
CREATE TABLE IF NOT EXISTS students (
    student_id   INTEGER      PRIMARY KEY AUTOINCREMENT,
    name         TEXT         NOT NULL,
    email        TEXT         NOT NULL UNIQUE,
    age          INTEGER      NOT NULL CHECK (age > 17)
);

-- -----------------------------------------------
-- TABLE: instructors
-- -----------------------------------------------
CREATE TABLE IF NOT EXISTS instructors (
    instructor_id   INTEGER   PRIMARY KEY AUTOINCREMENT,
    name            TEXT      NOT NULL,
    department      TEXT      NOT NULL
);

-- -----------------------------------------------
-- TABLE: courses
-- -----------------------------------------------
CREATE TABLE IF NOT EXISTS courses (
    course_id      INTEGER   PRIMARY KEY AUTOINCREMENT,
    title          TEXT      NOT NULL UNIQUE,
    credits        INTEGER   NOT NULL CHECK (credits BETWEEN 1 AND 6),
    instructor_id  INTEGER   NOT NULL,
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- -----------------------------------------------
-- TABLE: enrollments
-- Composite PK (student_id, course_id) prevents
-- a student enrolling in the same course twice.
-- -----------------------------------------------
CREATE TABLE IF NOT EXISTS enrollments (
    student_id   INTEGER   NOT NULL,
    course_id    INTEGER   NOT NULL,
    grade        TEXT      CHECK (grade IN ('A', 'B', 'C', 'D', 'F', NULL)),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (course_id)  REFERENCES courses(course_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
