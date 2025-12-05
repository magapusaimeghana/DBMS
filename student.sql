CREATE TABLE student(
	id INT,
	name varchar(50),
	age INT
);
INSERT INTO student VALUES(1,'Alice',17);
INSERT INTO student VALUES(2,'Bob',18);
INSERT INTO student VALUES(3,'charlie',17);
SELECT * FROM student;
DROP TABLE student;