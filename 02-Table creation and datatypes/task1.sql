
TASK: Create table for 
1-emp
2-student
3-Amazon
4-Hospital
practice number and string datatype

-- create table for emp,student,amazon,hospital

create table emp(
emp_id int,
emp_name varchar(20),
emp_branch char(20),
emp_mobile bigint,
emp_salary int,
emp_address text);

create table student(
stu_id int,
stu_name varchar(20),
stu_branch char(20),
stu_mobile bigint,
stu_address text);

create table amazon(
cus_id int,
cus_name varchar(20),
cus_address text,
cus_pincode char(6),
cus_mobile bigint);

create table hospital(
doc_id int,
doc_name varchar(20),
doc_specialist char(30),
doc_salary int,
doc_mobile bigint,
doc_address text);