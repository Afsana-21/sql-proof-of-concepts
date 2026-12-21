1. 🏥 Hospital Management Database
DDL Commands
CREATE DATABASE
CREATE TABLE — create 6–8 related tables
ALTER TABLE ADD COLUMN
ALTER TABLE MODIFY COLUMN
ALTER TABLE DROP COLUMN
RENAME TABLE
TRUNCATE TABLE
DROP TABLE
DML Commands
INSERT — insert 15–20 records into each table
UPDATE — perform at least 10 different updates
DELETE — perform at least 10 different deletes
Tables: Patients, Doctors, Departments, Appointments, Medicines, Rooms, Bills

create database valini;
use valini;
create table Patients(
    pat_id int,
    pat_name varchar(40),
    pat_num bigint,
    pat_weight char(3));

-- ALTER TABLE ADD COLUMN
alter table Patients add column pat_height int;
alter table Patients add column pat_num int;

-- ALTER TABLE MODIFY COLUMN
alter table Patients modify column pat_weight float;

-- ALTER TABLE DROP COLUMN
alter table Patients drop column pat_num;

INSERT INTO Patients VALUES
(101, 'Rahul Sharma', 9876543210, 68.5, 175),
(102, 'Priya Reddy', 9876543211, 55.2, 162),
(103, 'Arjun Kumar', 9876543212, 74.8, 180),
(104, 'Sneha Patel', 9876543213, 60.4, 165),
(105, 'Mohammed Ali', 9876543214, 82.1, 178),
(106, 'Ananya Gupta', 9876543215, 50.9, 158),
(107, 'Rohit Verma', 9876543216, 69.3, 172),
(108, 'Kavya Nair', 9876543217, 57.8, 160),
(109, 'Vikram Singh', 9876543218, 85.6, 183),
(110, 'Meera Joshi', 9876543219, 63.7, 168);
select * from patients;

set sql_safe_updates=0; 
update Patients set pat_name="Rohit" where pat_name="Rahul sharma";
update patients set pat_num=9876543200 where pat_num=9876543210;
update patients set pat_weight="58.9", pat_height="166" where pat_id=109;
update patients set pat_name="arjun",pat_height="177" where pat_id= 103;

set autocommit=0;
delete from Patients where pat_id="101";
delete from patients where pat_num=9876543214;
delete from patients where pat_name="meera joshi";
delete from patients where pat_weight="85.6"; 
rollback;

create table Doctors(
    doc_id int,
    doc_name varchar(30),
    doc_spl varchar(40),
    doc_salary bigint,
    doc_num bigint);

INSERT INTO doctors VALUES
(101, 'Rahul Sharma', 'Cardiology', 120000, 9876543210),
(102, 'Priya Reddy', 'Neurology', 135000, 9876543211),
(103, 'Arjun Kumar', 'Orthopedics', 110000, 9876543212),
(104, 'Sneha Patel', 'Pediatrics', 95000, 9876543213),
(105, 'Mohammed Ali', 'General Medicine', 100000, 9876543214),
(106, 'Ananya Gupta', 'Dermatology', 105000, 9876543215),
(107, 'Rohit Verma', 'ENT', 98000, 9876543216),
(108, 'Kavya Nair', 'Gynecology', 125000, 9876543217 ),
(109, 'Vikram Singh', 'Oncology', 145000, 9876543218),
(110, 'Meera Joshi', 'Ophthalmology', 102000, 9876543219);


update doctors set doc_salary="50000" where doc_name="Kavya nair";
update doctors set doc_spl="ENT" where doc_id="102";
update doctors set doc_spl="Medicine",doc_name="Sayed Ali" where doc_name="Mohammed Ali";
update doctors set doc_id= '111' where doc_num="9876543219";

delete from doctors where doc_id="108";
delete from doctors where doc_name="rohit verma";
delete from doctors where doc_salary="105000";
delete from doctors where doc_spl="Gynecology";

-- RENAME TABLE
rename table Doctors to doctor;

-- TRUNCATE TABLE
truncate table doctor;

-- DROP TABLE
drop table doctor;

create table Departments(
    s_no int,
    dep_id int,
    dep_name varchar(40),
    head_dep varchar(40),
    contact bigint);

insert into departments(dep_id,dep_name) values
(101	,"Cardiology"),
(102	,'Neurology'),
(103	,'Orthopedics'),
(104	,'Pediatrics'),
(105	,'General Medicine'),
(106	,'Dermatology'),
(107	,'Gynecology'),
(108	,'Oncology'),
(109	,'Ophthalmology'),
(110	,'ENT'),
(111	,'Emergency'),
(112	,'Radiology'),
(113	,'Psychiatry'),
(114	,'Urology'),
(115	,'Dentistry');

update departments set contact="9994446666" where contact is null;
update departments set s_no="1" where s_no is null;

delete from departments where dep_id is null;
delete from departments where dep_name="Dentistry";

create table Appointments(
    app_id int,
    app_date date,
    pat_id int,
    doc_id int,
    status text);
    
create table Medicines(
    app_id int,
    app_date date,
    pat_id int,
    doc_id int,
    status text);

create table Rooms(
    room_id int,
    room_num int,
    room_type varchar(40),
    floor_num int,
    bed_count int,
    availability varchar(40));


    



