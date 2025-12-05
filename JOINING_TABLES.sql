--JOINS
-- Joins are used to combine two or more tables
CREATE TABLE cou(
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    duration INT NOT NULL,
    price INT NOT NULL
);

INSERT INTO cou VALUES(447,'C language',180,6000);
INSERT INTO cou VALUES(571,'Java',220,8000);
INSERT INTO cou VALUES(697,'Python',200,7000);

CREATE TABLE stu(
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    college VARCHAR(20) NOT NULL,
    branch VARCHAR(10) NOT NULL,
    cou_id INT
);

INSERT INTO stu VALUES(1,'Alice','AEC','CSE',447);
INSERT INTO stu VALUES(2,'Bob','ACET','IT',571);
INSERT INTO stu VALUES(3,'Charlie','ACOE','ECE',447);
INSERT INTO stu VALUES(4,'Daniel','ACET','CSE',991);

SELECT * FROM cou;
SELECT * FROM stu;

SELECT * FROM
stu 
JOIN
cou
ON stu.cou_id = cou.id;

SELECT stu.name,cou.name FROM
stu 
JOIN
cou
ON stu.cou_id = cou.id;







































