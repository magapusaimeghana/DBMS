-- Built in functions in SQL
-- Table dual SQL
-- dual -> Single row, single column table
-- SQL is a declarative Languages
SELECT 10 + 20 FROM dual;
SELECT 10 + 20 AS sum FROM dual;
SELECT 
    10 + 20 AS sum,
    10 * 20 AS product,
    10 - 20 as difference
FROM dual;

SELECT * FROM dual;
-- String Functions
-- UPPER(string): Converts all of its alphabets to uppercase
SELECT UPPER('technical hub') AS upper_case_string FROM dual;

-- LOWER(string): Converts all of it's alphabets to lowercase
SELECT LOWER('Technical Hub') AS lower_case_string FROM dual;

-- INITCAP(string): title() function in python
-- Converts the first letter of each word into uppercase
SELECT INITCAP('technical hub') FROM dual;

-- LENGTH(string): Number of characters in that string
SELECT LENGTH('technical hub') FROM dual;

-- SUBSTR(string, start_pos, no_of_chars)
-- Used to bring a substring from a original string
SELECT SUBSTR('technical hub', 4) AS sub_string FROM dual;
SELECT SUBSTR('technical hub', -5) AS sub_string FROM dual;
SELECT SUBSTR('technical hub', 4, 3) AS sub_string FROM dual;
SELECT SUBSTR('technical hub', -5, 2) AS sub_string FROM dual;
-- Concatenation operator in SQL (||)
SELECT 'i' || 'love' || 'sql' AS concatentated_string FROM dual;
-- Find out the concatentation of first and last character
-- from the string 'technical hub'
SELECT SUBSTR('technical hub', 1, 1) || SUBSTR('technical hub', -1)
AS first_and_last_characters
FROM dual;

CREATE TABLE student(
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);
INSERT INTO student VALUES(1, 'Alice');
INSERT INTO student VALUES(2, 'Bob');
INSERT INTO student VALUES(3, 'Charlie');
INSERT INTO student VALUES(4, 'Diana');
INSERT INTO student VALUES(5, 'Frank');

--DROP TABLE student;
SELECT name, LENGTH(name) FROM student;
SELECT name,SUBSTR(name, 1, 1) || SUBSTR(name, -1) AS sub_string FROM student;

-- REPLACE(string, sub_string, new_string)
-- Replaces every occurrence of sub_string with new_string
SELECT REPLACE('10-20-35', '-', ':') AS time FROM dual;
SELECT REPLACE('Oracle SQL SQL', 'SQL', 'Database') FROM dual;

-- INSTR(string, sub_string, start_pos, occurrence_no)
-- Used to find the nth occurrence of sub_string in a given string
-- returns the first position of the substring found in nth occurrence
SELECT INSTR('Oracle SQL', 'SQL') FROM dual;
SELECT INSTR('Oracle SQL', 'sql') FROM dual;
SELECT INSTR('Oracle SQL', 'SQL', 9) FROM dual;
SELECT INSTR('Oracle SQL', 'SQL', 8) FROM dual;
-- 2nd occurrence of SQL in the given string
SELECT INSTR('Oracle SQL SQL', 'SQL', 1, 2) FROM dual;

-- TRIM(character FROM string)
-- Trim the leading and trailing character appearences from the string

SELECT TRIM('*' FROM '***SQL***') AS trimmed_string FROM dual;
SELECT TRIM(' ' FROM '     SQL     ') AS trimmed_string FROM dual;
SELECT LENGTH(TRIM(' ' FROM '     SQL     ')) AS trimmed_string FROM dual;

-- LPAD(string, no_of_chars, pad_char)
-- Used to left pad the string into specified number of characters
-- with given pad_character
SELECT LPAD('sql', 10, '*') AS padded_string FROM dual;
SELECT LPAD('sql', 2, '*') AS padded_string FROM dual;
SELECT LPAD('SQL', 10, 'xyz') AS padded_string FROM dual;

--ABS(number): returns the absolute value of a given number
SELECT ABS(147),ABS(-147),ABS(77.7),ABS(-77.7) FROM dual;

--CEIL(number):return the smallest integer greater than or equals to given number
SELECT CEIL(47.1),CEIL(49.9),CEIL(-45.6),CEIL(45.00) FROM dual;

--FLOOR(number): returns the largest integer less than or equals to the given number
SELECT FLOOR(47.1),FLOOR(49.9),FLOOR(-45.6),FLOOR(45.00) FROM dual;

--ROUND(number,decimal_points):  returns the result rounded to specified number of decimal_places
--TRUNC(number,decimal_points):  returns the result truncated to specified number of decimal_places

SELECT ROUND(123.4567,2) rounded_value,
		TRUNC(123.4567,2) trunc_value;

--MOD(number.divisor):return the remainder you get when you divide number 
--SQRT(number): returns sqrt of a number
--POWER(base,exponent):returns the value obtained by base raised to the power of exponent 

SELECT TO_CHAR(SYSDATE,'DD-MM-YYYY HH:MI:SS AM') FROM dual;
SELECT TO_CHAR(SYSDATE , 'HH:MI:SS AM') FROM dual; --time
SELECT TO_CHAR(SYSDATE , 'DD') FROM dual; --only date
SELECT TO_CHAR(SYSDATE , 'DAY') FROM dual; --gives the day
SELECT TO_CHAR(DATE '2020-11-14', 'DAY') FROM dual;
SELECT TO_CHAR(SYSDATE , 'MM') FROM dual; 
SELECT TO_CHAR(SYSDATE , 'MON') FROM dual; 
SELECT TO_CHAR(SYSDATE , 'MONTH') FROM dual; 
SELECT TO_CHAR(SYSDATE , 'YYYY') FROM dual; 
SELECT TO_CHAR(SYSDATE , 'YEAR') FROM dual; 
SELECT TO_CHAR(SYSDATE , 'HH') FROM dual; 
SELECT TO_CHAR(SYSDATE , 'MI') FROM dual; 
SELECT TO_CHAR(SYSDATE , 'SS') FROM dual; 

CREATE TABLE student(
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE courses(
    id INT PRIMARY KEY,
    name VARCHAR(50),
    price INT
);
INSERT INTO student VALUES(1,'alice');
INSERT INTO student VALUES(2,'bob');

INSERT INTO courses VALUES(101,'C lang',5000);
INSERT INTO courses VALUES(102,'Java',6000);

CREATE TABLE enrollment(
     id INT PRIMARY KEY,
     stu_id INT REFERENCES student(id),
     course_id INT REFERENCES courses(id),
     enrollment_date DATE
);
INSERT INTO enrollment VALUES(457,1,102,SYSDATE);
INSERT INTO enrollment VALUES(458,2,101,SYSDATE);

SELECT * FROM enrollment;
SELECT id,stu_id,course_id,TO_CHAR(enrollment_date, 'DD-MM-YYYY HH-MI-SS') FROM enrollment;

SELECT s.name, c.name, c.price, e.enrollment_date 
FROM enrollment e 
JOIN student s ON e.stu_id = s.id
JOIN courses c ON e.course_id = c.id;

--SYSTIMESTAMP
--DAY, MONTH, YEAR, HOURS, MINUTES, SECONDS, MILLISECONDS, TIMEZONE
--ADD_MONTHS(date,no_of_months)
--ADD specific number of months to a given date
SELECT ADD_MONTHS(DATE '2020-07-14', 10) FROM dual;

--MONTHS_BETWEEN()
--gives how many months are there in between two dates
SELECT MONTHS_BETWEEN(DATE '2025-02-07', DATE '2023-02-07') FROM dual;
SELECT (MONTHS_BETWEEN(DATE '2025-02-07', DATE '2023-02-07')/12) FROM dual;
SELECT (MONTHS_BETWEEN(DATE '2025-02-28', DATE '2023-02-07')/12) FROM dual;
SELECT (CEIL(MONTHS_BETWEEN(DATE '2025-02-28', DATE '2023-02-07')/12)-2)*1000 FROM dual;
SELECT (CEIL(MONTHS_BETWEEN(DATE '2026-02-28', DATE '2023-02-07')/12)-2)*1000 FROM dual;

--NEXT_DAY()
--NEXT_DAY(date,'day_name')
--NEXT_DAY(SYSDATE,'SUNDAY')
SELECT NEXT_DAY(SYSDATE,'SUNDAY') FROM dual;
SELECT NEXT_DAY(DATE '1996-11-14','MONDAY') FROM dual;

--LAST_DAY()
--LAST_DAY(DATE)
SELECT LAST_DAY(SYSDATE) FROM dual;
SELECT LAST_DAY(DATE '2024-02-07') FROM dual;

--SYSTIMESTAMP 
SELECT SYSTIMESTAMP FROM dual;
--SYSTIMESTAMP at a specific time zone
SELECT SYSTIMESTAMP AT TIME ZONE 'Asia/Kolkata' FROM dual;
SELECT SYSTIMESTAMP AT TIME ZONE '+5:30' FROM dual;
SELECT SYSTIMESTAMP AT TIME ZONE 'US/Pacific' FROM dual;
SELECT SYSTIMESTAMP AT TIME ZONE '-8:00' FROM dual;
SELECT TO_CHAR(SYSTIMESTAMP AT TIME ZONE '+5:30' ,'HH') AS Hours_IST FROM dual;
SELECT TO_CHAR(SYSTIMESTAMP AT TIME ZONE '+5:30' ,'MI') AS Minutes_IST FROM dual;
SELECT TO_CHAR(SYSTIMESTAMP AT TIME ZONE '+5:30' ,'SS') AS Seconds_IST FROM dual;
SELECT TO_CHAR(SYSTIMESTAMP,'HH') AS Hours_IST FROM dual;























