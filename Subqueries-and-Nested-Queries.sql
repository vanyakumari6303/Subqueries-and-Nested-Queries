use collegeDB;

-- 1. Scalar Subquery: Find the student with the earliest DOB
SELECT student_id, first_name, dob
FROM Students
WHERE dob = (SELECT MIN(dob) FROM Students);

-- 2. Subquery with IN: Find students enrolled in 'Database Systems'
SELECT first_name
FROM Students
WHERE student_id IN (
    SELECT student_id
    FROM Enrollments
    WHERE course_id = (
        SELECT course_id FROM Courses WHERE course_name = 'Database Systems'
    )
);


-- 3. Subquery with EXISTS: Find instructors who teach at least one course
SELECT instructor_id, first_name
FROM Instructors i
WHERE EXISTS (
    SELECT 1
    FROM Courses c
    WHERE c.instructor_id = i.instructor_id
);

-- 4. Correlated Subquery: Find students older than the average DOB
SELECT first_name,last_name,dob
FROM Students s
WHERE dob < (SELECT AVG(YEAR(dob)) FROM Students);

-- 5. Subquery in FROM: Get average course credits grouped by instructor
SELECT instructor_id, avg_credits
FROM (
    SELECT instructor_id, AVG(credits) AS avg_credits
    FROM Courses
    GROUP BY instructor_id
) AS sub;

DESC Courses;
