CREATE TABLE trainers(
    id INT PRIMARY KEY,
    name VARCHAR(50),
    salary INT,
    email VARCHAR(100)
);
INSERT INTO trainers VALUES(6195,'Meghana',82000,'meghana@gmail.com');
INSERT INTO trainers VALUES(9291,'Kanishka',50000,'kanishka@gmail.com');
-- inline foreign key 
--CREATE TABLE courses(
--    id INT PRIMARY KEY,
--    name VARCHAR(50),
--    trainers_id INT REFERENCES trainers(id)
--);
--out of line foreign key
CREATE TABLE courses(
    id INT PRIMARY KEY,
    name VARCHAR(50),
    trainer_id INT,
    FOREIGN KEY(trainer_id) REFERENCES trainers(id)
);
INSERT INTO courses VALUES(134,'C language',6195);
INSERT INTO courses VALUES(143,'java',9291);
INSERT INTO courses VALUES(953,'python',3);
DROP TABLE COURSES;
DROP TABLE TRAINERS;


