CREATE TABLE example(
     id INT PRIMARY KEY,
     name VARCHAR(50) NOT NULL,
     email VARCHAR(100) UNIQUE,
     age INT CHECK(age>18 AND age<100),
     city VARCHAR(50) DEFAULT 'Paris'
);
INSERT INTO example(id,name,email,age)VALUES(1,'Meghana','meghana@gmail',20);
INSERT INTO example VALUES(2,'Renuka','renuka@gmail.com',19,'Melbourne');
DROP TABLE EXAMPLE;
