
CREATE DATABASE IF NOT EXISTS mydatabase;

USE mydatabase;

CREATE TABLE employees (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    department VARCHAR(100),
    salary DECIMAL(10,2)
);

INSERT INTO employees (name, department, salary)
VALUES
('John', 'AWS', 50000),
('David', 'Database', 60000),
('Smith', 'DevOps', 55000);

SELECT * FROM employees;
    