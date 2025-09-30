# Subqueries-and-Nested-Queries
In this task, I explored how to use subqueries (queries inside queries) to solve advanced problems in SQL. Subqueries allow breaking down complex logic into smaller steps and nesting them within SELECT, WHERE, or FROM clauses.

Key Learnings:
Scalar Subqueries → return a single value (e.g., MIN(), MAX())
IN Subqueries → check if a value exists in a list returned by another query
EXISTS Subqueries → test whether rows exist in the subquery result
Correlated Subqueries → reference columns from the outer query
Subqueries can be placed in SELECT, WHERE, FROM for flexible query logic

Example code:
-- 1. Scalar Subquery: Find the student with the earliest DOB
SELECT student_id, first_name, dob
FROM Students
WHERE dob = (SELECT MIN(dob) FROM Students);

-- 2. IN Subquery: Find students enrolled in 'Database Systems'
SELECT first_name
FROM Students
WHERE student_id IN (
    SELECT student_id
    FROM Enrollments
    WHERE course_id = (
        SELECT course_id FROM Courses WHERE course_name = 'Database Systems'
    )
);

-- 3. EXISTS Subquery: Find instructors who teach at least one course
SELECT instructor_id, name
FROM Instructors i
WHERE EXISTS (
    SELECT 1
    FROM Courses c
    WHERE c.instructor_id = i.instructor_id
);

-- 4. Correlated Subquery: Find students older than the average DOB
SELECT first_name, dob
FROM Students s
WHERE dob < (
    SELECT AVG(YEAR(dob)) FROM Students
);

-- 5. Subquery in FROM: Get average course credits per instructor
SELECT instructor_id, avg_credits
FROM (
    SELECT instructor_id, AVG(credits) AS avg_credits
    FROM Courses
    GROUP BY instructor_id
) AS sub;

Outcome:
Learned how to nest queries for advanced logic
Used subqueries with IN, EXISTS, scalar values, and FROM clauses
Practiced correlated subqueries to filter results dynamically
Improved ability to write complex, multi-step SQL queries
