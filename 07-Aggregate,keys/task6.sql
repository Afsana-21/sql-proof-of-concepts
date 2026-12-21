
CREATE TABLE Employees (
EmpID INT PRIMARY KEY,
Name VARCHAR(50),
Department VARCHAR(30),
Salary DECIMAL(10,2),
Age INT,
City VARCHAR(30),
JoiningDate DATE
);


INSERT INTO Employees VALUES
(101, 'Alice', 'HR', 45000, 25, 'Hyderabad', '2022-01-10'),
(102, 'Bob', 'IT', 70000, 30, 'Chennai', '2021-06-15'),
(103, 'Charlie', 'Finance', 55000, 28, 'Bangalore', '2020-08-20'),
(104, 'David', 'IT', 80000, 35, 'Hyderabad', '2019-03-12'),
(105, 'Eva', 'HR', 48000, 27, 'Mumbai', '2023-02-18'),
(106, 'Frank', 'Sales', 60000, 31, 'Delhi', '2021-11-25'),
(107, 'Grace', 'Finance', 75000, 29, 'Chennai', '2018-09-10'),
(108, 'Henry', 'Sales', 52000, 26, 'Bangalore', '2022-07-05'),
(109, 'Ivy', 'IT', 90000, 32, 'Mumbai', '2017-05-30'),
(110, 'Jack', 'HR', 47000, 24, 'Delhi', '2023-01-12');


Write a query to find the total salary of all employees.
Write a query to find the average salary of employees.
Write a query to find the highest salary in the Employees table.
Write a query to find the lowest salary in the Employees table.
Write a query to count the total number of employees.
Write a query to count the number of employees in each department.
Write a query to find the total salary paid in each department.
Write a query to find the average salary of employees in each department.
Write a query to display the maximum salary in each department.
Write a query to display the minimum salary in each department.
Write a query to find the total sales for each product.
Write a query to find the average marks of students in each subject.
Write a query to display departments where the average salary is greater than 60,000.
Write a query to display products whose total sales exceed 1,00,000.
Write a query to find the total number of orders placed by each customer.
Write a query to find the customer who has placed the maximum number of orders.
Write a query to find the total revenue generated each month.
Write a query to display classes having more than 30 students.
Write a query to find the highest marks scored in each subject.
Write a query to find the total quantity sold for each product where the total quantity is greater than 100.

rename table employees to emp;


-- Write a query to find the total salary of all employees.
select sum(salary) from emp;

-- Write a query to find the average salary of employees.
select avg(salary) from emp;

-- Write a query to find the highest salary in the Employees table.
select max(salary) from emp;

-- Write a query to find the lowest salary in the Employees table.
select min(salary) from emp;

-- Write a query to count the total number of employees.
select * from emp;
select count(*) from emp;

-- Write a query to count the number of employees in each department.
select  department,count(*)  as emp_count  from emp group by department ;

-- Write a query to find the total salary paid in each department.
select department,sum(salary) from emp group by department;

-- Write a query to find the average salary of employees in each department.
select department, avg(salary) from emp group by department;

-- Write a query to display the maximum salary in each department.
select department, max(salary) from emp group by department;

-- Write a query to display the minimum salary in each department.
select department, min(salary) from emp group by department;

-- Write a query to find the total sales for each product.
select * from emp;

-- Write a query to display departments where the average salary is greater than 60,000
select department ,avg(salary)  from emp group by department having avg(salary)> 60000;

CREATE TABLE e_commerce_orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    product_name VARCHAR(100),
    quantity INT,
    price DECIMAL(10, 2),
    total_amount DECIMAL(10, 2),
    order_date DATE
);

-- Insert sample data (20 rows) with customer names like Ravi
INSERT INTO e_commerce_orders (order_id, customer_name, product_name, quantity, price, total_amount, order_date)
VALUES
(1, 'Ravi Kumar', 'Smartphone', 1, 699.99, 699.99, '2025-10-01'),
(2, 'Amit Sharma', 'Laptop', 1, 999.99, 999.99, '2025-10-02'),
(3, 'Raj Patel', 'Headphones', 2, 49.99, 99.98, '2025-10-03'),
(4, 'Neha Gupta', 'Smartwatch', 1, 199.99, 199.99, '2025-10-04'),
(5, 'Priya Mehta', 'Tablet', 1, 329.99, 329.99, '2025-10-05'),
(6, 'Vikram Singh', 'Keyboard', 1, 89.99, 89.99, '2025-10-06'),
(7, 'Sonia Reddy', 'Mouse', 2, 19.99, 39.98, '2025-10-07'),
(8, 'Ravi Sharma', 'Monitor', 1, 249.99, 249.99, '2025-10-08'),
(9, 'Ananya Iyer', 'Phone Case', 3, 15.99, 47.97, '2025-10-09'),
(10, 'Karan Joshi', 'Smartphone', 2, 699.99, 1399.98, '2025-10-10'),
(11, 'Maya Desai', 'Gaming Console', 1, 399.99, 399.99, '2025-10-11'),
(12, 'Rohit Kapoor', 'Speakers', 2, 79.99, 159.98, '2025-10-12'),
(13, 'Simran Chawla', 'Laptop', 1, 849.99, 849.99, '2025-10-13'),
(14, 'Amitabh Reddy', 'Smartwatch', 1, 199.99, 199.99, '2025-10-14'),
(15, 'Tanya Gupta', 'Smartphone', 1, 799.99, 799.99, '2025-10-15'),
(16, 'Harish Kaur', 'Tablet', 1, 299.99, 299.99, '2025-10-16'),
(17, 'Deepak Singh', 'Keyboard', 2, 69.99, 139.98, '2025-10-17'),
(18, 'Neelam Verma', 'Headphones', 1, 89.99, 89.99, '2025-10-18'),
(19, 'Kunal Joshi', 'Gaming Console', 1, 499.99, 499.99, '2025-10-19'),
(20, 'Pooja Shah', 'Monitor', 1, 199.99, 199.99, '2025-10-20');

rename table e_commerce_orders to orders;

select * from orders;
-- Write a query to display products whose total sales exceed 1,00,000
select * from orders where total_amount<100000;

-- Write a query to find the total number of orders placed by each customer.
select * from orders;
select customer_name, count(*) as total_orders from orders group by customer_name;

-- Write a query to find the customer who has placed the maximum number of orders
SELECT customer_name,COUNT(*) AS total_orders FROM orders
GROUP BY customer_name
ORDER BY total_orders DESC;

-- Write a query to find the total revenue generated each month.
select * from orders;

SELECT MONTH(order_date) AS month,
       SUM(total_amount) AS revenue
FROM orders
GROUP BY MONTH(order_date);

-- Write a query to find the total quantity sold for each product where the total quantity is greater than 100.
select product_name, sum(quantity) from orders group by product_name having sum(quantity)>100 ; 
