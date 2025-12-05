-- Introduction to PL/SQL
-- PL/SQL allows to write standard procedural code
-- PL/SQL offers a way to seamlessly interact with
-- SQL also
-- Basic components of PL/SQL
-- DECLARE section (optional)
-- BEGIN section (mandatory)
-- EXCEPT section (optional)
-- DECLARE section we try to declare / initialize variable
-- BEGIN section is going to contain the executable code
-- EXCEPT section is used to raise exceptions
-- printf(), print(), System.out.println()
-- DBMS_OUTPUT.PUT_LINE()
-- PL/SQL code to print hello world on to the screen
SET SERVEROUTPUT ON;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Hello World');
END;
/

-- Using DECLARE section to declare variables
-- Variable declaration syntax
-- variable_name datatype
DECLARE
    num INT;
BEGIN
    -- Assign a value to vairable
    -- Assignment operator (:=)
    num := 10;
    DBMS_OUTPUT.PUT_LINE(num);
END;
/
-- Initializing variable during declaration
-- Syntax: variable datatype := value
DECLARE
    a INT := 10;
    name VARCHAR(50) := 'Pavan';
BEGIN
    DBMS_OUTPUT.PUT_LINE('Number is: ' || a);
    DBMS_OUTPUT.PUT_LINE('Name is: ' || name);
END;
/

-- Doing computations in PL/SQL
-- To find out the square of a given number in PL/SQL
DECLARE
    num INT := 5;
    square INT;
BEGIN
    -- Computing num square and storing square variable
    square := num * num;
    DBMS_OUTPUT.PUT_LINE('Square value is: ' || square);
END;
/

-- Doing computations in PL/SQL
-- To find out the square of a given number in PL/SQL
DECLARE
    num INT;
    square INT;
BEGIN
    num := &num;
    -- Computing num square and storing square variable
    square := num * num;
    DBMS_OUTPUT.PUT_LINE('Square value is: ' || square);
END;
/

-- Write a PL/SQL code to find out the area and perimeter
-- of a square
DECLARE
    side INT := 5;
    area INT;
    perimeter INT;
BEGIN
    area := side * side;
    perimeter := 4 * side;
    DBMS_OUTPUT.PUT_LINE('Area is: ' || area);
    DBMS_OUTPUT.PUT_LINE('Perimeter is: ' || perimeter);
END;
/


-- Write a PL/SQL code to find out the area and perimeter
-- of a square
DECLARE
    side INT;
    area INT;
    perimeter INT;
BEGIN
    side := &side;
    area := side * side;
    perimeter := 4 * side;
    DBMS_OUTPUT.PUT_LINE('Area is: ' || area);
    DBMS_OUTPUT.PUT_LINE('Perimeter is: ' || perimeter);
END;
/
-- DBMS_OUTPUT.PUT_LINE()
-- DBMS_OUTPUT.PUT()
BEGIN
    -- Hello World
    DBMS_OUTPUT.PUT('Hello ');
    DBMS_OUTPUT.PUT('World ');
    DBMS_OUTPUT.PUT('This is pavan');
    DBMS_OUTPUT.NEW_LINE();
    DBMS_OUTPUT.PUT('I work in T-Hub');
    DBMS_OUTPUT.PUT(' Which is located in Aditya');
    DBMS_OUTPUT.NEW_LINE();
END;
/

-- Conditional Statements in PL/SQL
-- IF-THEN
-- IF-THEN-ELSE
-- IF-THEN-ELSIF-THEN-ELSE
-- CASE (In two different ways)

-- IF-THEN
-- Syntax
-- IF condition THEN code
-- If the condition provided is true, then code gets executed
-- Every if statement must end with END IF
DECLARE
    age INT := 25;
BEGIN
    IF age > 18 THEN
        DBMS_OUTPUT.PUT_LINE('You can vote');
    END IF;
END;
/
-- Simple If version
DECLARE
    age INT;
BEGIN
    age := &age;
    IF age > 18 THEN
        DBMS_OUTPUT.PUT_LINE('You can vote');
    END IF;
END;
/

-- If else version
-- Syntax
-- IF condition THEN code ELSE code END IF;
DECLARE
    age INT;
BEGIN
    age := &age;
    IF age > 18 THEN
        DBMS_OUTPUT.PUT_LINE('You can vote');
    ELSE
        DBMS_OUTPUT.PUT_LINE('You cannot vote');
    END IF;
END;
/

-- PL/SQL code to find if the given number is even or ordd
-- Example for IF-THEN-ELSE block
DECLARE
    num INT;
BEGIN
    num := &num;
    IF MOD(num, 2) = 0 THEN
        DBMS_OUTPUT.PUT_LINE(num || ' is Even');
    ELSE
        DBMS_OUTPUT.PUT_LINE(num || ' is Odd');
    END IF;
END;
/

-- Nested if else can also be written
BEGIN
    IF 10 > 20 THEN
        IF 20 > 10 THEN
            DBMS_OUTPUT.PUT_LINE('A');
        ELSE
            DBMS_OUTPUT.PUT_LINE('C');
        END IF;
    ELSE
        DBMS_OUTPUT.PUT_LINE('B');
    END IF;
END;
/




-- Nested if else can also be written
BEGIN
    IF 10 < 20 THEN
        IF 20 > 10 THEN
            DBMS_OUTPUT.PUT_LINE('A');
        ELSE
            DBMS_OUTPUT.PUT_LINE('C');
        END IF;
    ELSE
        DBMS_OUTPUT.PUT_LINE('B');
    END IF;
END;
/


-- Nested if else can also be written
BEGIN
    IF 10 < 20 THEN
        IF 20 < 10 THEN
            DBMS_OUTPUT.PUT_LINE('A');
        ELSE
            DBMS_OUTPUT.PUT_LINE('C');
        END IF;
    ELSE
        DBMS_OUTPUT.PUT_LINE('B');
    END IF;
END;
/


--Max of three using nested if in PL/SQL
DECLARE
    a INT := 100;
    b INT := 40;
    c INT := 30;
    mot INT;
BEGIN
    IF a > b THEN
        IF a > c THEN
            mot := a;
        ELSE
            mot := c;
        END IF;
    ELSE
        IF b > c THEN
            mot := b;
        ELSE
            mot := c;
        END IF;
    END IF;
    DBMS_OUTPUT.PUT_LINE('Max of three is: ' || mot);
END;
/


-- ELSE IF , ELIF, ELSIF
-- Max of three using IF-THEN-ELSIF-THEN-ELSE
-- Syntax
-- IF-THEN-ELSIF-THEN-ELSE-END IF
DECLARE
    a INT := 10;
    b INT := 20;
    c INT := 30;
    mot INT;
BEGIN
    IF a > b AND a > c THEN
        mot := a;
    ELSIF b > c AND b > a THEN  
        mot := b;
    ELSE
        mot := c;
    END IF;
    DBMS_OUTPUT.PUT_LINE('Max of three is: ' || mot);
END;
/

-- PL/SQL program to find out the profit / loss / no profit no loss
DECLARE
    cost_price INT;
    sell_price INT;
BEGIN
    -- Get cost price
    cost_price := &cost_price;
    -- Get sell price
    sell_price := &sell_price;
    IF cost_price > sell_price THEN
        DBMS_OUTPUT.PUT_LINE('Loss');
    ELSIF cost_price < sell_price THEN
        DBMS_OUTPUT.PUT_LINE('Profit');
    ELSE
        DBMS_OUTPUT.PUT_LINE('No profit no loss');
    END IF;
END;
/
-- CASE (Switch case in C)
-- 1. Simple CASE (Operators on value look up)
-- Syntax
-- CASE variable
    -- WHEN value1 THEN statement1
    -- WHEN value2 THEN statement2
    -- .......
    -- ELSE statements
DECLARE
    num INT;
BEGIN
    num := &num;
    CASE num
        WHEN 1 THEN DBMS_OUTPUT.PUT_LINE('Monday');
        WHEN 2 THEN DBMS_OUTPUT.PUT_LINE('Tuesday');
        WHEN 3 THEN DBMS_OUTPUT.PUT_LINE('Wednesday');
        ELSE DBMS_OUTPUT.PUT_LINE('Invalid Option');
    END CASE;
END;
/
-- 2. Searched CASE (Operators on condition (s))
DECLARE
    salary INT := 50000;
BEGIN
    CASE
        WHEN salary > 50000 
            THEN DBMS_OUTPUT.PUT_LINE('High Pay');
        WHEN salary BETWEEN 30000 AND 50000 
            THEN DBMS_OUTPUT.PUT_LINE('Medium Pay');
        ELSE 
            DBMS_OUTPUT.PUT_LINE('Low Pay');
    END CASE;
END;
/

-- Loops (Iterative Statements)
-- There are 3 types of loops
-- BASIC loop (do-while in C)
-- Runs infinite times unless you specify EXIT WHEN statment
-- Syntax
-- LOOP
    -- code
    -- EXIT WHEN condition
-- Executues the code until the condition in EXIT WHEN is met
-- Once the condition in EXIT WHEN meets, the loop terminates
-- Using LOOP (Basic loop) to print numbers from 1 to 10
DECLARE
    i INT := 1;
BEGIN
    LOOP
        DBMS_OUTPUT.PUT_LINE('Number: ' || i);
        i := i + 1;
        EXIT WHEN i = 11;
    END LOOP;
END;
/



DECLARE
    i INT := 10;
BEGIN
    LOOP
        DBMS_OUTPUT.PUT_LINE('Number: ' || i);
        i := i - 1;
        EXIT WHEN i = 0;
    END LOOP;
END;
/
-- Finding the factors of a given number
DECLARE
    i INT := 1;
    num INT := 12;
BEGIN
    LOOP
        IF MOD(num, i) = 0 THEN
            DBMS_OUTPUT.PUT_LINE(i);
        END IF;
        i := i + 1;
        EXIT WHEN i = num + 1;
    END LOOP;
END;
/

/
-- Finding the factors of a given number
DECLARE
    i INT := 1;
    num INT := 12;
    factor_count INT := 0;
BEGIN
    LOOP
        IF MOD(num, i) = 0 THEN
            factor_count := factor_count + 1;
        END IF;
        i := i + 1;
        EXIT WHEN i = num + 1;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Factor Count is: ' || factor_count);
END;
/

-- WHILE loop (while loop in C)
-- Syntax
-- WHILE coditition LOOP
    -- code
-- END LOOP
-- Runs the loop as long as condition true
-- Loop gets terminated when condition becomes false
-- Prining numbers from 1 to 10 using while loop
DECLARE
    i INT := 1;
BEGIN
    WHILE i <= 10 LOOP
        DBMS_OUTPUT.PUT_LINE('Number :' || i);
        i := i + 1;
    END LOOP;
END;
/

-- Factor count using while loop

DECLARE
    i INT := 1;
    fc INT := 0;
    num INT := 20;
BEGIN
    WHILE i <= num LOOP
        IF MOD(num, i) = 0 THEN fc := fc + 1;
        END IF;
        i := i + 1;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Factor Count: ' || fc);
END;
/
-- FOR loop (for loop in C)
-- Works on range of values
-- FOR loop_variable IN start..stop LOOP
    -- CODE
-- END LOOP
-- Printing numbers from 1 to 10 using for loop
SET SERVEROUTPUT ON;
BEGIN
    FOR i IN 1..10 LOOP
        DBMS_OUTPUT.PUT_LINE('Number: ' || i);
    END LOOP;
END;
/

-- DBMS_OUTPUT.PUT()
-- buffer: 
BEGIN
    DBMS_OUTPUT.PUT('Hello all');
    DBMS_OUTPUT.PUT('I am Pavan ');
    DBMS_OUTPUT.PUT('From Technical HUb');
    DBMS_OUTPUT.NEW_LINE();
END;
/

-- buffer: 1 2 3 4 ... 10 
BEGIN
    FOR i IN 1..10 LOOP
        DBMS_OUTPUT.PUT(i || ' ');
    END LOOP;
    DBMS_OUTPUT.NEW_LINE();
END;
/

-- Nested loops
-- *****
-- *****
-- *****
-- *****
-- *****
SET SERVEROUTPUT ON;
BEGIN
    FOR i IN 1..5 LOOP
        FOR j in 1..5 LOOP
            DBMS_OUTPUT.PUT('* '); -- accumulates 5 stars
        END LOOP;
        DBMS_OUTPUT.NEW_LINE(); -- prints accumulated string
    END LOOP;
END;    
/

-- Using for loop to print the numbers in reverse order
BEGIN
    FOR i IN REVERSE 1..10 LOOP
        DBMS_OUTPUT.PUT_LINE('Number: ' || i);
    END LOOP;    
END;
/

-- Functions in PL/SQL
-- Functions let us write reusable PL/SQL code
-- In PL/SQL a function must return a value
-- A function must be called in two ways
-- 1. From a SELECT statement of SQL query
-- 2. From another PL/SQL Block
-- Creating a simple function that takes two 
-- numbers a and b and returns their sum
-- Syntax
--CREATE [OR REPLACE] FUNCTION function_name(parameterlist)
--RETURN data_type IS|AS
---- Declaration
--BEGIN
--    --> executable code
--    --> RETURN statmenet
--END;


-- Creating a simple function that takes two 
-- numbers a and b and returns their sum
CREATE OR REPLACE FUNCTION add_two(a INT, b INT)
RETURN INT IS
sum_ INT;
BEGIN
    sum_ := a  + b;
    RETURN sum_;
END;
/
-- 1. Using in select statement
SELECT add_two(10, 20) FROM dual;
-- 2. Calling the function from a PL/SQL block

DECLARE
    res INT;
BEGIN
    res := add_two(10, 20);
    DBMS_OUTPUT.PUT_LINE('Sum is: ' || res);
END;
/

CREATE TABLE new_employee(
    id INT PRIMARY KEY,
    name VARCHAR(50),
    salary INT,
    pf INT
);
INSERT INTO new_employee
VALUES(1, 'Alice', 50000, 30000);
INSERT INTO new_employee
VALUES(2, 'Bob', 70000, 40000);
SELECT * FROM new_employee;

SELECT id, name, salary, pf, add_two(salary, pf) AS total
FROM new_employee;

SELECT * FROM employee;

-- Find the emloyees
-- Who are earning more than
-- 8000 as bonus
-- having more than 4 years of experience
-- 1. Function that calculates the bonus
CREATE OR REPLACE FUNCTION get_bonus(
salary INT,
dept VARCHAR) RETURN INT IS
bonus_ INT;
BEGIN
    IF dept = 'HR' THEN
        bonus_ := salary * 0.12;
    ELSIF dept = 'Operations' THEN
        bonus_ := salary * 0.10;
    ELSIF dept = 'SW' THEN
        bonus_ := salary * 0.15;
    ELSIF dept = 'Testing' THEN
        bonus_ := salary * 0.08;
    ELSE 
        bonus_ := salary * 0.05;
    END IF;
    RETURN bonus_;
END;
/

SELECT get_bonus(50000, 'Operations') FROM dual;
-- 2. Calculates the experience

-- MONTHS_BETWEEN(date1, date2) --> how many months
-- MONTHS_BETWEEN(15-03-2025, 15-03-2024) --> 12/12 -> 1
CREATE OR REPLACE FUNCTION get_experience(
doj DATE) RETURN INT IS
exp_ INT;
BEGIN
    exp_ := FLOOR(MONTHS_BETWEEN(SYSDATE, doj) / 12);
    RETURN exp_;
END;
/

SELECT get_experience(TO_DATE('01-01-2022', 'DD-MM-YYYY')) FROM dual;

WITH cte AS
(SELECT id, name, department, salary, date_of_joining,
get_bonus(salary, department) AS bonus_,
get_experience(date_of_joining) AS exp_
FROM employee)
SELECT * FROM cte WHERE
bonus_ > 8000 AND exp_ > 4;


-- Procedures in PL/SQL
-- Procedures doesn't return value
-- Procedures are mainly intented for doing
-- DML (UPDATE / DELETE / INSERT) in a block
-- of reusable code
-- Procuedures cannot be directly called from
-- a SELECT statements
-- A procedure can be called in two ways
-- 1. Using a command called EXEC
-- 2. Using a PL/SQL block
-- Syntax
-- CREATE OR REPLACE PROCEDURE proc_name(params) IS|AS
-- Use this part to declaration of variables
-- BEGIN
    -- Write executable code
--END

-- CREATE a procedure that print hello this is Oracle
-- on to the screen whenever it is called
CREATE OR REPLACE PROCEDURE say_hello IS
BEGIN
    DBMS_OUTPUT.PUT_LINE('Hey all, this is Oracle');
END;
/
-- Calling a procedure
EXEC say_hello();
-- Calling a procedure from PL/SQL block
BEGIN
    say_hello();
END;
/

-- Procedure that prints numbers from 1 to N, whenever called
CREATE OR REPLACE PROCEDURE print_nums(n INT) IS 
BEGIN
    FOR i IN 1..n LOOP
        DBMS_OUTPUT.PUT_LINE(i);
    END LOOP;
END;
/
EXEC print_nums(10); -- Prints 1 to 10
EXEC print_nums(20); -- Prints 1 to 20

-- In procedure you can direclty UPDATE/DELETE/INSERT commands
-- You need to update the salary of a person
-- id, new_salary
SELECT * FROM employee;

UPDATE employee SET salary = 95000 WHERE id = 5;

-- yOU CAN CREATE A PROCEDURE TO update the salary
-- Procecure accepts id, new_salary
CREATE OR REPLACE PROCEDURE upd_sal(
    emp_id INT,
    new_sal INT
) IS
BEGIN
    UPDATE employee SET salary = new_sal WHERE id = emp_id;
END;
/
select * from employee;

EXEC upd_sal(9, 100000)

SELECT * FROm employee;









