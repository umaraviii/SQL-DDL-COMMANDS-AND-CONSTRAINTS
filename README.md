Employee Database Management System
A beginner-friendly SQL project that creates and manages an employee database using MySQL. It demonstrates database creation, table relationships, constraints, schema changes, data insertion, and basic inspection queries.
Project Overview
The project creates an EMPLOYEE database with three related tables:
- Departments – stores department IDs and department names.
- Location – stores location IDs and location names.
- Employees – stores employee details and links each employee to a department and a location.
Database Structure
1. Departments
Column	Data type	Constraints
department_id	INT	Primary key
department_name	VARCHAR(100)	NOT NULL, UNIQUE


2. Location
Column	Data type	Constraints
location_id	INT	Primary key
location_name	VARCHAR(100)	NOT NULL


3. Employees
Column	Data type	Constraints
employee_id	INT	Primary key
full_name	VARCHAR(100)	NOT NULL
gender	VARCHAR(10)	—
age	INT	CHECK (age >= 18)
hire_date	DATE	NOT NULL
designation	VARCHAR(100)	NOT NULL
salary	DECIMAL(10,2)	CHECK (salary >= 0)
department_id	INT	Foreign key → Departments.department_id
location_id	INT	Foreign key → Location.location_id
email	VARCHAR(100)	Added using ALTER TABLE


SQL Concepts Demonstrated
- Creating and selecting a database (CREATE DATABASE, USE)
- Creating tables with primary keys and foreign keys
- Applying constraints such as NOT NULL, UNIQUE, and CHECK
- Modifying a table with ALTER TABLE
- Renaming a column
- Inserting records into related tables
- Viewing table information with SHOW TABLES, SHOW CREATE TABLE, and DESC
- Retrieving employee records with SELECT
Requirements
- MySQL 8.0 or later
- A MySQL client, such as MySQL Workbench or the MySQL command-line client
How to Run
1. Install and open MySQL.
2. Open the file SQL Assignment.sql in MySQL Workbench or another MySQL client.
3. Execute the SQL script.
4. The script creates the database, creates the tables, alters the Employees table, inserts sample records, and runs basic inspection queries.
Alternatively, from a terminal, run:
mysql -u your_username -p < "SQL Assignment.sql"
Replace your_username with your MySQL username. Enter your password when prompted.
Sample Data
The script inserts:
- 4 departments: HR, IT, Finance, and Marketing
- 3 locations: Chennai, Bangalore, and Hyderabad
- 4 employees: Arun, Priya, Rahul, and Sneha
The employee records reference the department and location tables through foreign keys.
Example Query
To view all employee records:
SELECT * FROM Employees;
To inspect the Employees table structure:
DESC Employees;
Repository Contents
.
├── SQL Assignment.sql
└── README.md
Notes
- Run the script in MySQL; it uses MySQL-specific commands such as SHOW TABLES and DESC.
- The column employee_name is renamed to full_name in the script.
- The email column is added to the Employees table, but the sample INSERT statements do not populate it.
