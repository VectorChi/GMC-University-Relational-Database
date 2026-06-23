"""
University Information System – SQLite runner
Executes schema.sql, seed.sql, and all queries in queries.sql,
then prints formatted results to the terminal.
"""

import sqlite3
import textwrap
from pathlib import Path

BASE = Path(__file__).parent
DB   = BASE / "university.db"


def banner(title: str) -> None:
    line = "=" * 60
    print(f"\n{line}")
    print(f"  {title}")
    print(line)


def run_sql_file(conn: sqlite3.Connection, path: Path) -> None:
    conn.executescript(path.read_text())


def print_table(cursor: sqlite3.Cursor) -> None:
    rows = cursor.fetchall()
    if not rows:
        print("  (no rows returned)")
        return
    cols   = [d[0] for d in cursor.description]
    widths = [max(len(c), max(len(str(r[i])) for r in rows))
              for i, c in enumerate(cols)]
    sep  = "  " + "-+-".join("-" * w for w in widths)
    head = "  " + " | ".join(c.ljust(widths[i]) for i, c in enumerate(cols))
    print(head)
    print(sep)
    for row in rows:
        print("  " + " | ".join(str(v).ljust(widths[i]) for i, v in enumerate(row)))


def main() -> None:
    # Fresh database every run
    if DB.exists():
        DB.unlink()

    conn = sqlite3.connect(DB)
    conn.execute("PRAGMA foreign_keys = ON")

    # ── Step 1 & 2: Schema ──────────────────────────────────
    banner("STEP 1 & 2 — Schema Creation")
    run_sql_file(conn, BASE / "schema.sql")
    print("  Tables created: students, instructors, courses, enrollments")

    # ── Step 3: Seed data ───────────────────────────────────
    banner("STEP 3 — Insert Sample Data")
    run_sql_file(conn, BASE / "seed.sql")

    cur = conn.execute("SELECT student_id, name, email, age FROM students")
    print("\n  students:")
    print_table(cur)

    cur = conn.execute("SELECT instructor_id, name, department FROM instructors")
    print("\n  instructors:")
    print_table(cur)

    cur = conn.execute(
        "SELECT c.course_id, c.title, c.credits, i.name AS instructor "
        "FROM courses c JOIN instructors i ON c.instructor_id = i.instructor_id"
    )
    print("\n  courses (with instructor):")
    print_table(cur)

    cur = conn.execute("SELECT student_id, course_id, grade FROM enrollments")
    print("\n  enrollments:")
    print_table(cur)

    # ── Step 4: Queries ─────────────────────────────────────
    banner("STEP 4 — Query Results")

    # Q1
    print("\n  Q1: Students enrolled in 'Database Systems'")
    cur = conn.execute("""
        SELECT s.student_id, s.name AS student_name, s.email, e.grade
        FROM   students    s
        JOIN   enrollments e ON s.student_id = e.student_id
        JOIN   courses     c ON e.course_id  = c.course_id
        WHERE  c.title = 'Database Systems'
    """)
    print_table(cur)

    # Q2
    print("\n  Q2: All courses with their instructors")
    cur = conn.execute("""
        SELECT c.course_id, c.title AS course_title, c.credits,
               i.name AS instructor_name, i.department
        FROM   courses     c
        JOIN   instructors i ON c.instructor_id = i.instructor_id
        ORDER BY c.course_id
    """)
    print_table(cur)

    # Q3
    print("\n  Q3: Students NOT enrolled in any course")
    cur = conn.execute("""
        SELECT s.student_id, s.name, s.email
        FROM   students s
        WHERE  s.student_id NOT IN (
                   SELECT DISTINCT student_id FROM enrollments
               )
    """)
    print_table(cur)

    # Q4
    print("\n  Q4: Update Chidi Obi's email (student_id = 1)")
    conn.execute("""
        UPDATE students
        SET    email = 'chidi.obi.updated@university.edu'
        WHERE  student_id = 1
    """)
    cur = conn.execute("SELECT student_id, name, email FROM students WHERE student_id = 1")
    print("  After update:")
    print_table(cur)

    # Q5
    print("\n  Q5: Delete course_id = 3 ('Network Security')")
    conn.execute("DELETE FROM courses WHERE course_id = 3")
    cur = conn.execute("SELECT course_id, title FROM courses")
    print("  Remaining courses:")
    print_table(cur)
    cur = conn.execute("SELECT student_id, course_id, grade FROM enrollments")
    print("  Remaining enrollments (cascade delete removes Emeka's row):")
    print_table(cur)

    conn.commit()
    conn.close()
    print(f"\n  Database saved to: {DB}\n")


if __name__ == "__main__":
    main()
