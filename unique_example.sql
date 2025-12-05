CREATE TABLE customers(
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100)UNIQUE
);
INSERT INTO customers VALUES(1,'Alice','alice@gmail.com');
INSERT INTO customers VALUES(2,'Bob','bob@gmail.com');
DROP TABLE CUSTOMERS;