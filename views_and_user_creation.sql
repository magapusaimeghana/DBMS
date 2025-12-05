-- Views
-- Views are called as virtual tables
-- in databases
-- Views are helpful when you repeatedly
-- fetch the data from either one table
-- or multiple tables
-- In those cases instead of writing
-- queries again and again you can create 
-- a view
-- Further you can query the view
-- Syntax of creating a view
-- CREATE VIEW view_name AS SELECT
-- Create a view called hr_employees
CREATE VIEW hr_employees AS
SELECT * FROM employee WHERE department = 'HR';

-- Fetch the data through view
SELECT * FROM hr_employees;

-- Creating more views to save some query writing time
CREATE VIEW dept_wise_employee_count AS
SELECT department, COUNT(*) AS dept_emp_count
FROM employee GROUP BY department;

-- Fecht the data from view
SELECT * FROM dept_wise_employee_count;


SELECT * FROM employee;
-- Deleting couple of employees from employee table
-- to demonstrate views always fetch the data
-- from source table
DELETE FROM employee WHERE id = 1;
DELETE FROM employee WHERE id = 2;

-- Create a view with all the highest salaried employees
-- from their department
CREATE VIEW max_salaried_emp AS
WITH cte AS(
SELECT id, name, department, salary,
RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS rank_
FROM employee
WHERE salary IS NOT NULL)
SELECT * FROM cte WHERE rank_ = 1;

SELECT * FROM max_salaried_emp;

-- Deleting max_salaried_employee from Operations dept
DELETE FROM employee WHERE id = 44;

-- A view from a join
SELECT * FROM users;
SELECT * FROM star_rating;

-- Theta join
CREATE VIEW users_star_rating AS
SELECT u.id, u.name, u.age, u.contest_rating, s.star FROM
users u
JOIN
star_rating s
ON u.contest_rating BETWEEN s.start_ AND s.stop_;

-- Fetch the data from view
SELECT * FROM users_star_rating;

INSERT INTO users VALUES(17, 'xyz', 25, 'xyz@example.com', 2225);

-- A view to check how many users fall under each star_rating
CREATE VIEW rating_users_count AS
SELECT s.star, COUNT(u.id) AS total_users 
FROM
star_rating s
LEFT JOIN
users u
ON u.contest_rating BETWEEN s.start_ AND s.stop_
GROUP BY s.star
ORDER BY s.star;

-- Fectching data from view
SELECT * FROM rating_users_count;

-- Types of views
-- 1. Updatable Views
-- a. It must be created on a single table
-- b. The source query that constructs the view
--    should not contain DISTINCT, UNION, UNION ALL
--    INSERTCT, EXCEPT / MINUS
-- c. It should not be created using a JOIN
-- d. It should contain any single row or aggregate functions
-- e. It should not contain GROUP BY
-- Updatable views can be updated using UPDATE query
-- When a view is UPDATED the underlying source table data
-- is updated
-- hr_employees is an updatable view
SELECT * FROM hr_employees;

-- The below update changes the data in source table (employee)
UPDATE hr_employees SET gender = 'Male' WHERE id = 5;

SELECT * FROM employee WHERE id = 5;

-- 2. Non-Updatable Views
SELECT * FROM dept_wise_employee_count;

UPDATE dept_wise_employee_count
SET dept_emp_count = 40 WHERE
department = 'Operations';


-- 1. Saving some time of query writing
-- 2. Data hiding
-- 3. Restricted Access
SELECT * FROM rating_users_count;

-- Having mulitple database users
-- DBADMIN -> Students Employees
-- Different data base users, provides
-- each user with thier own responsibilities
-- CSE dept operator -> employee, student data
-- belongs to CSE department only
-- Maintains the data of employee of department
-- DBADIM - Cannot maintain the data of 10 or 20 departments
-- department_operators are created
-- each department operator is provided
-- with access of data of their department
-- hr_employees --> hr_dept_operator
-- Creating differen database users
-- How can we check all the current database
-- users
SELECT * FROM all_users;

-- COMMAND TO check all the tables from current user
SELECT * FROM user_tables;

-- COMMAND TO check all the tables from current user
SELECT table_name FROM user_tables;

-- Command to check all the views from current user
SELECT view_name FROM user_views;










-- Creating different data base users
-- GRANT privileges to users created
-- Oracle Developer
show user;
-- Inspectiving the privileges SYSTEM is having
SELECT * FROM session_privs;

-- Creating a user called hdo
CREATE USER c##hdo IDENTIFIED BY 1234;

-- Check if the user is present in all users list
SELECT * FROM all_users;

-- GRATING privileges to created users
-- GRANT privilegename TO user_name
GRANT CREATE SESSION TO c##hdo;
GRANT CREATE TABLE TO c##hdo;
show user;
select * from hr_employees;

-- Giving access to hr_employees to c##hdo
GRANT SELECT ON system.hr_employees TO c##hdo;

select TABLE_NAME from user_tables;








