CREATE TABLE students(
    id INT,
    name VARCHAR(50),
    email VARCHAR(50),
    age INT,
    -- CONSTRAINT constriant_name CONSTRAINT_TYPE
    CONSTRAINT students_pk PRIMARY KEY(id),
--    CONSTRAINT uq_email UNIQUE(email),
    CONSTRAINT age_ck CHECK(age > 18 AND age < 100)
);

-- Adding single column
ALTER TABLE students
ADD (age INT);

-- Adding multiple columns
ALTER TABLE students
ADD(branch VARCHAR(50), college VARCHAR(50));

-- ALTER + ADD
ALTER TABLE students
ADD CONSTRAINT uq_mail UNIQUE(email);

-- Alter + MODIFY
ALTER TABLE students
MODIFY(name VARCHAR(100));

-- Alter + MODIFY
ALTER TABLE students
MODIFY(name NOT NULL);

-- Alter + MODIFY
ALTER TABLE students
MODIFY (id PRIMARY KEY);

-- ALTER + DROP
ALTER TABLE students
DROP COLUMN college;

-- ALTER + DROP
ALTER table students
DROP CONSTRAINT uq_email;
DROP TABLE students;
