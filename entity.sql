--using tables
--employee table --> entity type
-- store multiple employees(Multiple entities)
-- strong entity

CREATE TABLE emp(
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100)
);
-- weak entity

CREATE TABLE dependent(
    dep_id INT,
    name VARCHAR(50),
    relation VARCHAR(50),
    emp_id INT, --FOREIGN key 
    FOREIGN KEY(emp_id) REFERENCES emp(emp_id), --partial key 
    --composite primary key : it ensures that no 2 combinations gets repeated 
    PRIMARY KEY(emp_id,dep_id)
    --1 1 (Father)
    --1 2 (Mother)
    --1 3 3rd Dependent of 1st employee (Mother)
    --2 1 1st dependent of 2nd employee
    --4 3 3rd dependent of 4th employee
);

INSERT INTO emp VALUES(1,'alice','alice@gmail.com');
INSERT INTO emp VALUES(2,'bob','bob@gmail.com');

INSERT INTO dependent(dep_id,emp_id,name,relation) VALUES (1, 1, 'David', 'Father');
INSERT INTO dependent(dep_id,emp_id,name,relation) VALUES (2, 1, 'Laya', 'Mother');
INSERT INTO dependent(dep_id,emp_id,name,relation) VALUES (1, 2, 'Daniel', 'Father');

SELECT * FROM emp;
SELECT * FROM dependent;