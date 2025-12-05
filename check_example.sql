CREATE TABLE employee(
    id INT,
    name VARCHAR(50),
    age INT CHECK(age>18 AND age<100)
);
INSERT INTO employee VALUES(4348,'meghana',17);
INSERT INTO employee VALUES(4348,'meghana',20);
DROP TABLE EMPLOYEE;