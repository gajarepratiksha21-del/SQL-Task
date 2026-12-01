create database  company_db;
show tables;
use company_db;

-- 16. Create the employee_info table with appropriate constraints.
-- Employee ID, Employee Name, Email, Salary, Department
create table employee_info(eid int primary key,ename varchar(25),email varchar(25) unique,
						   salary decimal(10,2),dep varchar(20));

-- 17. Create the department_info table with appropriate constraints.
-- Department ID, Department Name, Location
create table department_info(did int primary key,dname varchar(20),
                             location varchar(20));

-- 18. Create the project_info table with appropriate constraints.
-- Project ID, Project Name, Budget, Duration
create table project_info(pid int primary key ,pname varchar(25),
                          budget decimal(10,2),duration int);

-- 19. Display all tables.
show tables;
-- 20. Describe all three tables
desc employee_info;
desc department_info;
desc project_info;
-- 21. Add a mobile_no column to employee_info.
alter table employee_info add column mobile_no int;
-- 22. Add a DEFAULT value for the department column.
alter table department_info alter dname set default 'IT';
alter table employee_info alter dep set default 'IT';
-- 23. Modify the datatype or size of the project_name column.
alter table project_info modify pname varchar(50);
-- 24. Change department to department_name.
alter table department_info rename column dname to department_name;
