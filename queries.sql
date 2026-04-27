-- ============================================
-- DATABASE: Student Management System
-- ============================================

-- 1. CREATE TABLES
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    dept_id INT,
    marks INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

-- ============================================
-- 2. INSERT DATA
-- ============================================

INSERT INTO Departments VALUES
(1, 'CSE'),
(2, 'IT'),
(3, 'ECE');

INSERT INTO Students VALUES
(101, 'Amit', 20, 1, 85),
(102, 'Riya', 21, 2, 90),
(103, 'Karan', 20, 1, 78),
(104, 'Sneha', 22, 3, 88),
(105, 'Rahul', 21, 2, 76),
(106, 'Priya', 20, 1, 92);

-- ============================================
-- 3. BASIC QUERIES
-- ============================================

SELECT * FROM Students;
SELECT name, marks FROM Students;

-- ============================================
-- 4. FILTERING
-- ============================================

SELECT * FROM Students WHERE marks > 80;
SELECT * FROM Students WHERE dept_id = 1;
SELECT * FROM Students WHERE marks BETWEEN 80 AND 90;
SELECT * FROM Students WHERE dept_id IN (1, 2);

-- ============================================
-- 5. SORTING
-- ============================================

SELECT * FROM Students ORDER BY marks DESC;

-- ============================================
-- 6. AGGREGATION
-- ============================================

-- COUNT
SELECT COUNT(*) AS total_students FROM Students;

-- SUM
SELECT SUM(marks) AS total_marks FROM Students;

-- AVG + GROUP BY
SELECT dept_id, AVG(marks) AS avg_marks
FROM Students
GROUP BY dept_id;

-- HAVING
SELECT dept_id, AVG(marks) AS avg_marks
FROM Students
GROUP BY dept_id
HAVING AVG(marks) > 80;

-- ============================================
-- 7. JOINS
-- ============================================

-- INNER JOIN
SELECT s.name, d.dept_name, s.marks
FROM Students s
INNER JOIN Departments d
ON s.dept_id = d.dept_id;

-- LEFT JOIN
SELECT s.name, d.dept_name
FROM Students s
LEFT JOIN Departments d
ON s.dept_id = d.dept_id;

-- RIGHT JOIN
SELECT s.name, d.dept_name
FROM Students s
RIGHT JOIN Departments d
ON s.dept_id = d.dept_id;

-- ============================================
-- 8. SUBQUERIES
-- ============================================

SELECT name, marks
FROM Students
WHERE marks > (SELECT AVG(marks) FROM Students);

-- ============================================
-- 9. WINDOW FUNCTIONS (ADVANCED)
-- ============================================

-- ROW_NUMBER with PARTITION
SELECT 
    name,
    dept_id,
    marks,
    ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY marks DESC) AS row_num
FROM Students;

-- RANK
SELECT 
    name,
    marks,
    RANK() OVER (ORDER BY marks DESC) AS rank_position
FROM Students;

-- ============================================
-- 10. CASE STATEMENT (REAL-WORLD USE)
-- ============================================

SELECT 
    name,
    marks,
    CASE
        WHEN marks >= 90 THEN 'Excellent'
        WHEN marks >= 80 THEN 'Good'
        ELSE 'Average'
    END AS performance
FROM Students;

-- ============================================
-- 11. UPDATE & DELETE
-- ============================================

-- UPDATE
UPDATE Students
SET marks = 95
WHERE student_id = 101;

-- DELETE
DELETE FROM Students
WHERE student_id = 105;

-- ============================================
-- 12. LIMIT
-- ============================================

SELECT * FROM Students
ORDER BY marks DESC
LIMIT 3;

-- ============================================
-- END
-- ============================================