CREATE TABLE student(
    id INT,
    name VARCHAR(20)
);

CREATE TABLE customers(
    id INT,
    name VARCHAR(20),
    email VARCHAR(50)
);

CREATE TABLE items(
    id INT,
    name VARCHAR(50),
    price INT
);
ALTER TABLE student ADD(age INT);
ALTER TABLE student ADD(branch VARCHAR(50), college VARCHAR(50));
ALTER TABLE student MODIFY(name NOT NULL);
ALTER TABLE customers MODIFY (name VARCHAR(50));
ALTER TABLE customers ADD(digi_wallet INT);
ALTER TABLE customers MODIFY(digi_wallet DEFAULT 0);
ALTER TABLE student MODIFY(age CHECK(age>18 AND age<100));
ALTER TABLE customers MODIFY (CONSTRAINT uq_mail UNIQUE(email));
ALTER TABLE student RENAME COLUMN branch to department;
ALTER TABLE student DROP COLUMN college;
ALTER TABLE customers ADD(customer_id INT);
DROP TABLE student;
DROP TABLE customers;
DROP TABLE items;

