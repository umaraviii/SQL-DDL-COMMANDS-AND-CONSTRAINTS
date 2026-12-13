CREATE DATABASE EMPLOYEE;

USE EMPLOYEE;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Location (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(100) NOT NULL
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    age INT CHECK (age >= 18),
    hire_date DATE NOT NULL,
    designation VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) CHECK (salary >= 0),
    department_id INT,
    location_id INT,

    CONSTRAINT fk_department
    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id),

    CONSTRAINT fk_location
    FOREIGN KEY (location_id)
    REFERENCES Location(location_id)
);

ALTER TABLE Employees
ADD email VARCHAR(100);


ALTER TABLE Employees
RENAME COLUMN employee_name TO full_name;


SHOW TABLES;
SHOW CREATE TABLE Employees;

INSERT INTO Departments
(department_id, department_name)
VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance'),
(4, 'Marketing');


INSERT INTO Location
(location_id, location_name)
VALUES
(101, 'Chennai'),
(102, 'Bangalore'),
(103, 'Hyderabad');


INSERT INTO Employees
(employee_id, full_name, gender, age,
hire_date, designation, salary, department_id, location_id)
VALUES
(1, 'Arun', 'Male', 25, '2022-06-15',
 'Data Analyst', 45000, 2, 101),

(2, 'Priya', 'Female', 28, '2021-03-10',
 'HR Manager', 55000, 1, 102),

(3, 'Rahul', 'Male', 30, '2020-01-20',
 'Accountant', 50000, 3, 103),

(4, 'Sneha', 'Female', 26, '2023-07-05',
 'Marketing Executive', 40000, 4, 101);
 
SELECT *FROM Employees;

DESC Departments;
DESC location;
DESC employees;

