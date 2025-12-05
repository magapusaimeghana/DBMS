CREATE TABLE cities(
    name VARCHAR(50),
    population INT,
    continent VARCHAR(50) DEFAULT 'Asia'
);
INSERT INTO cities(name,population)VALUES('MUMBAI',10000000);
INSERT INTO cities VALUES('Melbourne',1000000000,'Australia');

--to check the particular table constraints  
SELECT
constraint_name,constraint_type
FROM user_constraints
WHERE table_name='CUSTOMERS'

DROP TABLE CITIES;
