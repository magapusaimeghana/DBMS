CREATE TABLE student(
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT,
    email VARCHAR(100)
);
INSERT INTO student VALUES(1,'Alex',19,'alex@gmail.com');
INSERT INTO student VALUES(2,'Laya',18,'laya@gmail.com');
ALTER TABLE student RENAME student TO employee;
UPDATE student SET name = 'Alia' WHERE name = 'Alex';
SELECT * FROM student;
DROP TABLE student;