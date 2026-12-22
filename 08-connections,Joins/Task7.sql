Airline Booking & Flight Management System
1. Database Tables (Schema Design)
1. AIRPORT
Column            Data Type
airport_id (PK)   INT
airport_name      VARCHAR(100)
city              VARCHAR(50)
country           VARCHAR(50)

 
2. AIRCRAFT
Column                Data Type
aircraft_id (PK)      INT
model                 VARCHAR(50)
total_seats           INT

 
3. FLIGHT
Column                  Data Type
flight_id (PK)          INT
flight_number           VARCHAR(20)
source_airport_id       INT
destination_airport_id  INT
departure_time          DATETIME
arrival_time            DATETIME
aircraft_id (FK)        INT

 
4. PASSENGER
Column                 Data Type
passenger_id (PK)      INT
first_name             VARCHAR(50)
last_name              VARCHAR(50)
gender                 CHAR(1)
date_of_birth          DATE
passport_number        VARCHAR(20)

5. BOOKING
Column                 Data Type
booking_id (PK)        INT
passenger_id (FK)      INT
flight_id (FK)         INT
booking_date           DATE
seat_number            VARCHAR(5)
booking_status         VARCHAR(20)

6. PAYMENT
Column                 Data Type
payment_id (PK)        INT
booking_id (FK)        INT
payment_date           DATE
amount                 DECIMAL(10,2)
payment_method         VARCHAR(30)

7. CREW
Column                Data Type
crew_id (PK)          INT
crew_name             VARCHAR(100)
role                  VARCHAR(50)

 
8. FLIGHT_CREW
Column                  Data Type
flight_id (FK)           INT
crew_id (FK)              INT



2. DDL QUESTIONS (CREATE, ALTER, DROP)
Create all tables with proper primary and foreign keys.
Add a new column email to the PASSENGER table.
Modify the data type of seat_number to VARCHAR(10).
Drop the PAYMENT table.
Rename table CREW to FLIGHT_CREW_MEMBER.


3. DML QUESTIONS (INSERT, UPDATE, DELETE)
Insert 5 records into AIRPORT and AIRCRAFT tables.
Insert flight and passenger details.
Update booking status to Cancelled for a given booking_id.
Increase payment amount by 10% for all bookings.
Delete passengers who have never made a booking.
 
4. SQL CLAUSES QUESTIONS
Display all flights departing from a specific city.
List passengers born after 1995.
Show total number of bookings per flight using GROUP BY.
Display flights with more than 50 bookings using HAVING.
Order passengers by last name in ascending order.

5. JOINS QUESTIONS
Display passenger name and flight number using INNER JOIN.
Show all flights and their passengers (include flights with no bookings) using LEFT JOIN.
List flights with payment details using JOIN between FLIGHT, BOOKING, PAYMENT.
Display crew members assigned to each flight.
Show passenger details along with airport source and destination.

6. SUBQUERIES QUESTIONS
Find passengers who booked the same flight more than once.
Display flights having bookings more than the average bookings per flight.
Find the most expensive booking.
List passengers who have never made any payment.
Display flight details for flights with maximum duration.
 
7. VIEWS QUESTIONS
Create a view showing passenger name, flight number, and seat number.
Create a view for all active bookings.
Create a view showing total revenue per flight.
Update data using a view.
Drop a view.
 
8. STORED PROCEDURES QUESTIONS
Create a procedure to book a flight for a passenger.
Create a procedure to display passenger booking history.
Create a procedure to cancel a booking.
Create a procedure to calculate total revenue for a flight.
Create a procedure to insert passenger details.
 
9. TRIGGERS QUESTIONS
Create a trigger to prevent booking if seat count exceeds aircraft capacity.
Create a trigger to automatically update booking status after payment.
Create a trigger to log deleted bookings into an audit table.
Create a trigger to prevent deleting flights that have bookings.
Create a trigger to update payment date automatically.



ANSWERS
create database tata;
use tata;

create table airport(
airport_id INT primary key,
airport_name  VARCHAR(100),
city    VARCHAR(50),
country VARCHAR(50));

-- 3. DML QUESTIONS (INSERT, UPDATE, DELETE)
-- Insert 5 records into AIRPORT and AIRCRAFT tables.

insert into airport values(1011, 'TATA','Chennai','India'),
(1012, 'INDIGO','Vishakapatnam','India'),
(1013, 'RAJIV GANGHI','Hyderabad','India'),
(1014, 'RENUGUNTA','Thirupathi','India'),
(1015, 'CHATHRAPTHI SHIVAJI','Mumbai','India');

create table aircraft(
aircraft_id INT primary key,
model VARCHAR(50),
total_seats   INT);

insert into aircraft values(101, 'AirbusA320',180),
(102,'Boeing737-800',189),
(103,'Airbus A321',220),
(104,'Boeing 777-300ER'	,396),
(105, 'Boeing 787 Dreamliner',290);

create table flight(
flight_id  INT primary key,
flight_number  VARCHAR(20),
aircraft_id  INT,
source_airport_id  INT,
destination_airport_id  INT,
departure_time  DATETIME,
arrival_time    DATETIME,
foreign key (aircraft_id) references aircraft(aircraft_id) );
select * from flight;

insert into flight values
(1,'AI101', 101, 1, 2, '2026-12-25 08:00:00', '2026-12-25 10:30:00'),
(2,'6E205', 102, 2, 3, '2026-12-25 11:00:00', '2026-12-25 01:30:00'),
(3,'UK450', 103, 3, 4, '2026-12-26 06:30:00', '2026-12-26 09:15:00'),
(4,'SG320', 104, 4, 5, '2026-12-26 03:00:00', '2026-12-26 05:20:00'),
(5,'AI505', 105, 5, 1, '2026-12-27 09:00:00', '2026-12-27 11:45:00');

-- Display all flights departing from a specific city.
SELECT f.*
FROM flight f
JOIN airport a
ON f.source_airport_id = a.airport_id
WHERE a.city = 'Hyderabad';

create table passenger(
passenger_id INT primary key,
first_name  VARCHAR(50),
last_name  VARCHAR(50),
gender    CHAR(1),
date_of_birth  DATE,
passport_number  VARCHAR(20));

INSERT INTO passenger
(passenger_id, first_name, last_name, gender, date_of_birth, passport_number)
VALUES
(1, 'Ravi', 'Kumar', 'M', '1998-05-14', 'P1234567'),
(2, 'Priya', 'Sharma', 'F', '2000-09-21', 'P2345678'),
(3, 'Arjun', 'Reddy', 'M', '1997-11-08', 'P3456789'),
(4, 'Neha', 'Gupta', 'F', '2001-02-17', 'P4567890'),
(5, 'Karan', 'Singh', 'M', '1999-07-30', 'P5678901');

select * from passenger;
-- Create all tables with proper primary and foreign keys.
-- Add a new column email to the PASSENGER table.
alter table passenger add column email varchar(30);

-- Delete passengers who have never made a booking.
DELETE FROM passenger
WHERE passenger_id NOT IN (
    SELECT passenger_id
    FROM booking
);  

-- List passengers born after 1995.
select * from passenger where date_of_birth>1995;

-- Order passengers by last name in ascending order.
select * from passenger order by last_name;

-- Display passenger name and flight number using INNER JOIN.
SELECT
    p.first_name,
    p.last_name,
    f.flight_number
FROM passenger p
INNER JOIN booking b
ON p.passenger_id = b.passenger_id
INNER JOIN flight f
ON b.flight_id = f.flight_id;

-- Show all flights and their passengers (include flights with no bookings) using LEFT JOIN.
SELECT
    f.flight_number,
    p.first_name,
    p.last_name
FROM flight f
LEFT JOIN booking b
ON f.flight_id = b.flight_id
LEFT JOIN passenger p
ON b.passenger_id = p.passenger_id;

-- ist flights with payment details using JOIN between FLIGHT, BOOKING, PAYMENT.
SELECT
    f.flight_number,
    p.payment_id,
    p.payment_date,
    p.amount,
    p.payment_method
FROM flight f
INNER JOIN booking b
ON f.flight_id = b.flight_id
INNER JOIN payment p
ON b.booking_id = p.booking_id;

-- Display crew members assigned to each flight.
SELECT
    f.flight_number,
    c.crew_name,
    c.role
FROM flight f
INNER JOIN flight_crew fc
ON f.flight_id = fc.flight_id
INNER JOIN flight_crew_member c
ON fc.crew_id = c.crew_id;

-- Show passenger details along with airport source and destination.
SELECT
    p.first_name,
    p.last_name,
    s.airport_name AS source_airport,
    d.airport_name AS destination_airport
FROM passenger p
INNER JOIN booking b
ON p.passenger_id = b.passenger_id
INNER JOIN flight f
ON b.flight_id = f.flight_id
INNER JOIN airport s
ON f.source_airport_id = s.airport_id
INNER JOIN airport d
ON f.destination_airport_id = d.airport_id;

create table booking(
booking_id INT primary key,
passenger_id  INT,
flight_id INT,
booking_date  DATE,
seat_number   VARCHAR(5),
booking_status   VARCHAR(20),
foreign key (passenger_id) references passenger(passenger_id),
foreign key (flight_id) references flight(flight_id) );

-- Modify the data type of seat_number to VARCHAR(10)
alter table booking modify column seat_number varchar(10);

-- Update booking status to Cancelled for a given booking_id.
update booking set booking_status ="cancelled" where booking_id = 5;
select * from booking;

-- Show total number of bookings per flight using GROUP BY.
select * from flight inner join booking;
SELECT
    f.flight_id,
    f.flight_number,
    COUNT(b.booking_id) AS total_bookings
FROM flight f
INNER JOIN booking b
ON f.flight_id = b.flight_id
GROUP BY f.flight_id, f.flight_number;

-- Display flights with more than 50 bookings using HAVING.
SELECT
    f.flight_id,
    f.flight_number,
    COUNT(b.booking_id) AS total_bookings
FROM flight f
INNER JOIN booking b
ON f.flight_id = b.flight_id
GROUP BY f.flight_id, f.flight_number
HAVING COUNT(b.booking_id) > 50;

create table payment(
payment_id  INT primary key,
booking_id  INT,
payment_date  DATE,
amount  DECIMAL(10,2),
payment_method VARCHAR(30),
foreign key (booking_id) references booking(booking_id));

-- Drop the PAYMENT table.
drop table payment;

-- Increase payment amount by 10% for all bookings.
UPDATE payment SET amount = amount * 1.10;

create table crew(
crew_id INT primary key,
crew_name   VARCHAR(100),
role   VARCHAR(50) );

-- Rename table CREW to FLIGHT_CREW_MEMBER.
rename table crew to flight_crew_member;

create table flight_crew(
flight_id  INT,
crew_id INT,
PRIMARY KEY (flight_id, crew_id),
foreign key (flight_id) references flight(flight_id),
foreign key (crew_id) references crew(crew_id));

 
