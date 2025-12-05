CREATE TABLE employee(
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    salary INT,
    joining_data DATE -- data type 
);
    
INSERT INTO employee VALUES(1,'Alice',250,TO_DATE('2025-02-01','YYYY-MM-DD'));

SELECT value 
FROM nls_session_parameters
WHERE parameter = 'NLS_DATE_FORMAT';

INSERT INTO employee VALUES(2,'bob',23245,'02-01-25');
INSERT INTO employee VALUES(3,'Charlie',77229,TO_DATE('22/12/2021','DD/MM/YYYY'));
--changing current NLS_DATE_FORMAT
ALTER SESSION SET NLS_DATE_FORMAT='DD-MM-YYYY';
INSERT INTO employee VALUES(4,'David',60000,'17-03-2002');
SELECT * FROM employee;
DROP TABLE employee;