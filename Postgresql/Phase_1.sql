/***************************************************************
*                        DATABASE SECTION                       *
***************************************************************/
/*
Drop database if exists
DROP DATABASE IF EXISTS sql4_everyone;
Create database
CREATE DATABASE sql4_everyone;

👉 In PostgreSQL, commands like DROP DATABASE and CREATE DATABASE must be run separately, not inside a "transaction".

-- Select database
-- In PostgreSQL, you must \c into it from psql, not USE
-- USE sql4_everyone; ❌ (MySQL only)
-- Instead: \c sql4_everyone;
*/

/***************************************************************
*                        TABLE CREATION                         *
***************************************************************/

-- Drop table if exists (to avoid "table already exists" error)
DROP TABLE IF EXISTS users;

-- Create 'users' table
CREATE TABLE users (
    id SERIAL PRIMARY KEY,                       -- SERIAL = auto-increment integer
    name VARCHAR(100) NOT NULL,                  -- User's full name, max 100 characters
    email VARCHAR(100) UNIQUE NOT NULL,          -- User's email address
    gender VARCHAR(10) CHECK (gender IN ('Male','Female','Other')), -- PostgreSQL has no ENUM by default
    date_of_birth DATE,                          -- Date of birth
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP -- Auto-set timestamp
);

-- Insert sample data
INSERT INTO users (name, email, gender, date_of_birth)
VALUES 
('Alice', 'alice@example.com', 'Female', '2000-05-10'),
('Bob', 'bob@example.com', 'Male', '1999-08-22'),
('Charlie', 'charlie@example.com', 'Other', '2001-01-15');


/***************************************************************
*                        SIMPLE QUERIES                         *
***************************************************************/

-- Fetch all data from users
SELECT * FROM users;

-- Fetch only emails
SELECT email FROM users;


/***************************************************************
*                     THEORY: DATA TYPES (PostgreSQL)           *
***************************************************************/
/*
| Data Type     | Description                                                                 | Example                     |
|---------------|-----------------------------------------------------------------------------|-----------------------------|
| SERIAL        | Auto-increment integer (shortcut for INT + sequence).                       | id SERIAL PRIMARY KEY       |
| INTEGER (INT) | Standard integer (−2,147,483,648 to +2,147,483,647).                        | age INT                     |
| BIGINT        | Larger integer (−9 quintillion to +9 quintillion).                          | balance BIGINT              |
| VARCHAR(n)    | Variable-length string, up to n characters.                                 | name VARCHAR(100)           |
| TEXT          | Unlimited-length string.                                                    | description TEXT            |
| DATE          | Stores calendar date (YYYY-MM-DD).                                          | '2025-09-15'                |
| TIME          | Stores time of day (without timezone).                                      | '13:45:00'                  |
| TIMESTAMP     | Date + time (without timezone).                                             | NOW()                       |
| TIMESTAMPTZ   | Date + time (with timezone).                                                | CURRENT_TIMESTAMP           |
| BOOLEAN       | TRUE or FALSE values.                                                       | is_active BOOLEAN DEFAULT TRUE |
| NUMERIC(p,s)  | Fixed precision decimal (exact numbers, financial data).                    | price NUMERIC(10,2)         |
| JSON / JSONB  | JSON data (JSONB is binary, faster for search).                             | metadata JSONB              |
| UUID          | Universally Unique Identifier.                                              | id UUID DEFAULT gen_random_uuid() |
*/

/***************************************************************
*                     THEORY: CONSTRAINTS (PostgreSQL)          *
***************************************************************/
/*
| Constraint    | Description                                                                 | Example                                      |
|---------------|-----------------------------------------------------------------------------|----------------------------------------------|
| PRIMARY KEY   | Uniquely identifies each record.                                            | id SERIAL PRIMARY KEY                        |
| SERIAL        | Auto-increment integer (used with PRIMARY KEY).                            | id SERIAL                                    |
| NOT NULL      | Column cannot be empty.                                                    | name VARCHAR(100) NOT NULL                   |
| UNIQUE        | Ensures values are unique in the column.                                   | email VARCHAR(100) UNIQUE                    |
| DEFAULT       | Sets a default value if none is provided.                                  | is_active BOOLEAN DEFAULT TRUE               |
| CHECK         | Ensures values satisfy a condition.                                        | gender VARCHAR(10) CHECK (gender IN ('Male','Female','Other')) |
| FOREIGN KEY   | Links a column to a primary key in another table.                          | user_id INT REFERENCES users(id)             |
| ON DELETE     | Action when a referenced row is deleted (CASCADE, SET NULL, RESTRICT).     | FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE |
*/
