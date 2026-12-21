TASK

CREATE ATLEAST 5 TABLES
ADD TWO COLUMNS AT LAST
ADD TWO COLUMNS AT MIDDLE
ADD TWO COLUMNS AT FIRST
RENAME THE TABLE NAME
TRUNCATE THE TABLE
DROP THE TABLE
DROP THE DATABASE

create database move;
use move;

create table stu(
stu_id int,
stu_name varchar(50),
branch varchar(40),
phone bigint);

-- ADD TWO COLUMNS AT LAST
alter table stu add column email varchar(50);
alter table stu add column linkdein varchar(50);
select * from stu;


create table teacher(
tea_id int,
tea_name varchar(50),
subject varchar(30),
phone bigint);

-- ADD TWO COLUMNS AT MIDDLE
alter table teacher add column gender varchar(20) after tea_name;
alter table teacher add column address text after subject;
select * from teacher;


create table staff(
emp_id int,
emp_name varchar(40),
salary bigint,
phone bigint);

-- ADD TWO COLUMNS AT FIRST
alter table staff add column s_no int  first;
alter table staff add column expe int first;
select * from staff;



create table sports(
stu_id int,
stu_name varchar(50),
sports varchar(40),
branch varchar(40),
phone bigint);

-- RENAME THE TABLE NAME
rename table sports to sport;
select * from sport;



create table tax(
home_no int,
address text,
mobile_no bigint,
pincode char(6));

-- TRUNCATE THE TABLE
truncate table tax;
select  * from tax;

-- DROP THE TABLE
drop table tax;
select * from tax;

drop database move;