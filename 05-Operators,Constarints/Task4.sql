
Task 1: Create a Student Table
Create a table Students with the following requirements:
student_id → Auto-incrementing primary key
email → Must be unique
name → Cannot be null
age → Must be between 18 and 30
city → Default value should be 'Hyderabad'

Task 2: Create an Employee Table
Create a table Employees with:
emp_id → Auto-incrementing primary key
emp_name → Not null
email → Unique
salary → Must be greater than 15000
joining_date → Default current date

Task 3: Product Management
Create a table Products with:
product_id → Auto-incrementing primary key
product_name → Not null
barcode → Unique
price → Must be greater than 0
stock → Default 0

Bonus Task
Write a single CREATE TABLE statement for a Customers table that uses all five constraints:
AUTO_INCREMENT
PRIMARY KEY
UNIQUE
NOT NULL
CHECK
DEFAULT
Then insert sample records to demonstrate each constraint.



Create table students(
student_id int auto_increment primary key,
email varchar(50) unique,
name varchar(50) not null,
Age int check(age>=18 and age<=30),
city varchar(40) default "Hyderabad");



Create table employee(
emp_id int auto_increment primary key,
emp_name varchar(30) not null,
email varchar(40) unique,
salary bigint check(salary >15000),
joining_date date default (CURRENT_DATE)
);

Task 3: Product Management
Create a table Products with:
product_id → Auto-incrementing primary key
product_name → Not null
barcode → Unique
price → Must be greater than 0
stock → Default 0


create table product(
pro_id int auto_increment primary key,
pro_name varchar(50) not null,
barcode varchar(70) unique,
price bigint check(price >0),
stock int default '0');



create table cutomers(
s_no int auto_increment unique,
cus_name varchar(50) not null,
cus_id int primary key,
orders int check (orders>0),
address varchar(100) default 'chittoor',
mobile bigint);