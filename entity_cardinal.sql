CREATE TABLE users(
    user_id INT PRIMARY KEY,
    user_name VARCHAR(50),
    email VARCHAR(100),
    date_of_birth DATE,
    age INT
);

CREATE TABLE contest(
    cont_id INT PRIMARY KEY,
    cont_name VARCHAR(50),
    date_of_conduction DATE,
    no_of_challenges INT
);

CREATE TABLE challenges(
    cha_id INT PRIMARY KEY,
    cha_name VARCHAR(50),
    score INT,
    contest_id INT,
    FOREIGN KEY (contest_id) REFERENCES contest(cont_id)
);

DROP TABLE users;
DROP TABLE contest;
DROP TABLE challenges;
    