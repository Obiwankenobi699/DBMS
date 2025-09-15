-- 📘 PostgreSQL Complete Notes (with USERS table)
-- Theory + Code (Cheat Sheet)

---------------------------------------------------------------
-- 1️⃣ DATABASE & TABLE CREATION
---------------------------------------------------------------
-- In PostgreSQL, you cannot use USE db_name ❌
-- Instead, connect using:  \c database_name;

DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,                  -- auto-increment ID
    name VARCHAR(50),                       -- person's name
    email VARCHAR(100),                     -- email address
    gender VARCHAR(10),                     -- male/female
    date_of_birth DATE,                     -- date in YYYY-MM-DD
    salary NUMERIC(10,2)                    -- salary with 2 decimals
);

---------------------------------------------------------------
-- 2️⃣ INSERTING DATA
---------------------------------------------------------------
-- INSERT INTO table (col1, col2, ...) VALUES (...);

INSERT INTO users (name, email, gender, date_of_birth, salary) VALUES
('Aarav', 'aarav@example.com', 'male', '1995-05-14', 56000.00),
('Ananya', 'ananya@example.com', 'female', '1999-11-27', 72000.00),
('Raj', 'raj@example.com', 'male', '1985-02-17', 50000.00),
('Aditi', 'aditi@example.com', 'female', '1992-09-15', 62000.00),
('Arjun', 'arjun@example.com', 'male', '1990-12-30', 81000.00),
('Nisha', 'nisha@example.com', 'female', '1998-07-05', 54000.00),
('Amit', 'amit@example.com', 'male', '1993-05-21', 88000.00),
('Priya', 'priya@example.com', 'female', '1995-10-17', 66000.00),
('Karan', 'karan@example.com', 'male', '1988-06-30', 47000.00),
('Vidya', 'vidya@example.com', 'female', '1995-01-27', 58000.00),
('Tushar', 'tushar@example.com', 'male', '1992-11-02', 50000.00),
('Sunita', 'sunita@example.com', 'female', '1991-04-13', 52000.00),
('Nikhil', 'nikhil@example.com', 'male', '1987-08-17', 70000.00),
('Sanya', 'sanya@example.com', 'female', '1994-12-21', 62000.00),
('Ajay', 'ajay@example.com', 'male', '1995-06-19', 52000.00),
('Fatima', 'fatima@example.com', 'female', '1993-01-04', 64000.00);

---------------------------------------------------------------
-- 3️⃣ SELECT STATEMENTS
---------------------------------------------------------------
-- SELECT chooses which columns to display
-- * = all columns

SELECT * FROM users;                                -- all data
SELECT name, salary FROM users;                     -- specific cols
SELECT name AS employee_name, salary AS income      -- alias
FROM users;

---------------------------------------------------------------
-- 4️⃣ DISTINCT & WHERE (Filtering)
---------------------------------------------------------------
-- DISTINCT removes duplicates
SELECT DISTINCT gender FROM users;

-- WHERE filters rows
SELECT * FROM users WHERE gender = 'female';
SELECT * FROM users WHERE salary > 60000;
SELECT * FROM users WHERE salary > 60000 AND gender = 'female';

---------------------------------------------------------------
-- 5️⃣ OPERATORS
---------------------------------------------------------------
-- Arithmetic operators
SELECT name, salary, salary + 5000 AS bonus FROM users;

-- Comparison operators
SELECT * FROM users WHERE salary >= 60000;

-- BETWEEN
SELECT * FROM users WHERE salary BETWEEN 55000 AND 70000;

-- IN
SELECT * FROM users WHERE gender IN ('male', 'female');

-- LIKE / ILIKE
SELECT * FROM users WHERE name LIKE 'A%';        -- starts with A
SELECT * FROM users WHERE email ILIKE '%example%'; -- contains

-- NOT
SELECT * FROM users WHERE gender NOT IN ('female');

---------------------------------------------------------------
-- 6️⃣ ORDER BY + LIMIT
---------------------------------------------------------------
-- ORDER BY sorts data (ASC default, DESC for reverse)
SELECT name, salary FROM users ORDER BY salary DESC;

-- LIMIT restricts number of rows
SELECT name, salary FROM users
WHERE gender = 'female'
ORDER BY salary DESC
LIMIT 3;

---------------------------------------------------------------
-- 7️⃣ AGGREGATE FUNCTIONS
---------------------------------------------------------------
-- COUNT, MAX, MIN, SUM, AVG
SELECT COUNT(*) AS total_users FROM users;
SELECT MAX(salary) AS highest, MIN(salary) AS lowest FROM users;
SELECT SUM(salary) AS total_salary FROM users;
SELECT AVG(salary) AS average_salary FROM users;

-- Group with aggregates
SELECT gender,
       COUNT(*) AS total_users,
       MAX(salary) AS max_salary,
       MIN(salary) AS min_salary,
       AVG(salary) AS avg_salary
FROM users
GROUP BY gender;

---------------------------------------------------------------
-- 8️⃣ HAVING (filter groups)
---------------------------------------------------------------
-- HAVING works like WHERE but for groups
SELECT gender, AVG(salary) AS avg_salary
FROM users
GROUP BY gender
HAVING AVG(salary) > 60000;

---------------------------------------------------------------
-- 9️⃣ UPDATE (Modify data)
---------------------------------------------------------------
-- UPDATE table SET col = value WHERE condition;
UPDATE users
SET salary = salary + 10000
WHERE salary < 40000;

-- Update specific user by id
-- UPDATE users SET salary = 40000 WHERE id = 1;

---------------------------------------------------------------
-- 🔟 DELETE & TRUNCATE
---------------------------------------------------------------
-- DELETE removes rows with condition
DELETE FROM users WHERE gender = 'female' AND salary < 55000;

-- TRUNCATE removes all rows & resets SERIAL id (faster than DELETE)
-- TRUNCATE TABLE users;

---------------------------------------------------------------
-- 1️⃣1️⃣ JOINS (Multiple tables)
---------------------------------------------------------------
-- Example second table
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(50)
);

INSERT INTO departments (dept_name) VALUES
('HR'), ('Engineering'), ('Finance');

-- Add dept_id to users (for join demo)
ALTER TABLE users ADD COLUMN dept_id INT;
UPDATE users SET dept_id = 1 WHERE id <= 5;   -- HR
UPDATE users SET dept_id = 2 WHERE id BETWEEN 6 AND 10; -- Eng
UPDATE users SET dept_id = 3 WHERE id > 10;   -- Finance

-- INNER JOIN: users with matching departments
SELECT u.name, u.salary, d.dept_name
FROM users u
INNER JOIN departments d
ON u.dept_id = d.dept_id;

-- LEFT JOIN: all users, even if no dept
SELECT u.name, d.dept_name
FROM users u
LEFT JOIN departments d
ON u.dept_id = d.dept_id;

-- RIGHT JOIN: all departments, users may be null
SELECT u.name, d.dept_name
FROM users u
RIGHT JOIN departments d
ON u.dept_id = d.dept_id;

-- FULL OUTER JOIN: everything
SELECT u.name, d.dept_name
FROM users u
FULL OUTER JOIN departments d
ON u.dept_id = d.dept_id;

---------------------------------------------------------------
-- ✅ END OF CHEATSHEET
---------------------------------------------------------------
