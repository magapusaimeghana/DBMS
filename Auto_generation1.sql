-- only  one column in the table can be identity
--identity can be applied on numeric types only
--start value will be 1 increment values will be 1

CREATE TABLE student(
    id INT GENERATED AS IDENTITY PRIMARY KEY,
    -- id INT GENERATED AS IDENTITY(START WITH 500 INCREMENT BY 3) PRIMAARY KEY
    name VARCHAR(50) NOT NULL
);
INSERT INTO student(name) VALUES('alice');
INSERT INTO student(name) VALUES('bob');
INSERT INTO student(name) VALUES('charlie');
SELECT * FROM student;
DROP TABLE student;