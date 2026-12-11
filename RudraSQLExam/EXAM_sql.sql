Create database Exam;/*creating database*/
use exam;/*Using Exam*/

-- Creating Events table
CREATE TABLE Events (
    event_id INT PRIMARY KEY,
    event_name VARCHAR(100),
    event_date DATE,
    venue_id INT,
    organizer_id INT,
    ticket_price DECIMAL(10,2),
    total_seats INT,
    available_seats INT
);

-- Creating Venues Table  
CREATE TABLE Venues (
    venue_id INT PRIMARY KEY,
    venue_name VARCHAR(100),
    location VARCHAR(100),
    capacity INT
);

-- Creating Organizers Table
CREATE TABLE Organizers (
    organizer_id INT PRIMARY KEY,
    organizer_name VARCHAR(100),
    contact_email VARCHAR(100),
    phone_number VARCHAR(15)
);

-- Creating Attendees table
CREATE TABLE Attendees (
    attendee_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone_number VARCHAR(15)
);

-- Creating Tickets table
CREATE TABLE Tickets (
    ticket_id INT PRIMARY KEY AUTO_INCREMENT,
    event_id INT,
    attendee_id INT,
    booking_date DATE,
    status VARCHAR(20) CHECK (status IN ('Confirmed', 'Cancelled', 'Pending')),
    FOREIGN KEY (event_id) REFERENCES Events(event_id),
    FOREIGN KEY (attendee_id) REFERENCES Attendees(attendee_id),
    UNIQUE (event_id, attendee_id)
);

-- Creating Payments table
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    ticket_id INT,
    amount_paid DECIMAL(10,2),
    payment_status VARCHAR(20) CHECK (payment_status IN ('Success', 'Failed', 'Pending')),
    payment_date DATE,
    FOREIGN KEY (ticket_id) REFERENCES Tickets(ticket_id)
);

-- Inserting data in Venues table
INSERT INTO Venues VALUES
	(501,'M.G Ground','Surat',420),
    (502,'P.G Ground','Surat',450),
    (503,'M.G Ground','Surat',200),
	(504,'M.G Ground','Surat',420),
    (505,'M.G Ground','Surat',450),
    (506,'M.G Ground','Surat',200),
	(507,'M.G Ground','Surat',420),
    (508,'M.G Ground','Surat',450),
    (509,'M.G Ground','Surat',200);
    
-- Inserting data in Organizers table
INSERT INTO Organizers VALUES
	(601,'John','John@gmail.com',987565217),
    (602,'Eleven','Eleven@gmail.com',908565217),
    (603,'Will','Will@gmail.com',978756217),
	(604,'Mike','Mike@gmail.com',608755217),
    (605,'Lucas','Lucas@gmail.com',908765219),
    (606,'Bren','Bren@gmail.com',908757217),
	(607,'Steve','Steve@gmail.com',988755217),
    (608,'Hamilton','Hamilton@gmail.com',948765217),
    (609,'Rosberg','Rosberg@gmail.com',948756217);
    
-- Inserting data in Attendees table
INSERT INTO Attendees VALUES
	(701,'Wick','Wick@gmail.com',987505217),
    (702,'Jack','Jack@gmail.com',908555217),
    (703,'kite','kite@gmail.com',972756217),
	(704,'Mike','Mike@gmail.com',608745217),
    (705,'Lucas','Lucas@gmail.com',408765219),
    (706,'Nico','Nico@gmail.com',908797217),
	(707,'Steve','Steve@gmail.com',968755217),
    (708,'Hamil','Hamil@gmail.com',968765217),
    (709,'Ross','Ross@gmail.com',948556217);
    
-- Inserting data in Events table
INSERT INTO Events VALUES 
	(1,'Concert','2026-12-22',501,601,1200,450,420),
    (2,'Music Fest','2026-12-12',502,602,800,500,450),
    (3,'Art Expo','2026-12-25',503,603,500,200,200),
	(4,'Car Expo','2027-1-2',504,604,1200,450,420),
    (5,'Jewel Fest','2026-12-16',505,605,800,500,450),
    (6,'Art Expo','2026-12-2',506,606,500,200,200),
	(7,'Concert','2026-12-22',507,607,1200,450,420),
    (8,'Music Fest','2026-11-22',508,608,800,500,450),
    (9,'Bike Expo','2026-12-22',509,609,500,200,200);
    
-- Inserting data in Tickets table
INSERT INTO Tickets VALUES
	(801,1,701,'2026-12-20','Confirmed'),
    (802,2,702,'2026-12-21','Pending'),
    (803,3,703,'2026-12-22','Cancelled'),
	(804,4,704,'2026-12-25','Pending'),
    (805,5,705,'2026-12-02','Confirmed'),
    (806,6,706,'2026-11-22','Confirmed'),
	(807,7,707,'2026-10-12','Confirmed'),
    (808,8,708,'2026-10-28','Confirmed'),
    (809,9,709,'2026-12-09','Cancelled');	
    
-- Inserting data in Payments table
INSERT INTO Payments VALUES
	(901,801,1200,'Success','2026-12-20'),
    (902,802,0,'Pending','2026-12-21'),
    (903,803,0,'Failed','2026-12-22'),
	(904,804,0,'Pending','2026-12-25'),
    (905,805,500,'Success','2026-12-02'),
    (906,806,1200,'Success','2026-11-22'),
	(907,807,800,'Success','2026-10-12'),
    (908,808,1200,'Success','2026-10-28'),
    (909,809,500,'Success','2026-12-09');	
    

-- Tasks

-- 1: Implement CRUD Operations
UPDATE Events
SET ticket_price = 600
WHERE event_id = 1;
SELECT *
FROM Events
WHERE event_name = 'Music Fest';
DELETE FROM Attendees
WHERE attendee_id = 709;

-- 2. Use SQL Clauses
-- Get upcoming events for a specific city
SELECT *
FROM Events
WHERE event_date >= CURDATE(); 
-- Retrieve top 5 highest revenue-generating events
SELECT event_id,event_name,
ticket_price*(total_seats-available_seats)AS revenue
FROM Events
ORDER BY revenue DESC
LIMIT 5;
-- Find attendees who booked tickets in the last 7 days
SELECT *
FROM Tickets
WHERE booking_date >= CURDATE() - INTERVAL 7 DAY;

-- 3.Apply SQL Operators
-- Events scheduled in December AND having more than 50% available seats
SELECT *
FROM Events
WHERE MONTH(event_date) = 12
AND available_seats > total_seats;
-- List ticket bookings that are Confirmed OR Pending
SELECT *
FROM Tickets
WHERE status = 'Confirmed'
OR status = 'Pending';
-- Identify events that are NOT fully booked
SELECT *
FROM Events
WHERE NOT available_seats = 0;

-- 4.Sorting and Grouping Data
-- Sort events by date in ascending order
SELECT *
FROM Events
ORDER BY event_date ASC;
-- Count the number of attendees per event
SELECT event_id,COUNT(*) AS total_attendees
FROM Tickets
GROUP BY event_id;

-- 5.Use Aggregate Functions
-- Calculate total revenue from successful payments
SELECT SUM(amount_paid) AS total_revenue
FROM Payments
WHERE payment_status = 'Success';
-- Calculate average ticket price
SELECT AVG(ticket_price) AS average_ticket_price
FROM Events;

-- 7.Implement Joins
-- INNER JOIN – Event details with venue information
SELECT Events.event_name,
       Venues.venue_name,
       Venues.location
FROM Events
INNER JOIN Venues
ON Events.venue_id = Venues.venue_id;
-- LEFT JOIN – Attendees who booked tickets but did not complete payment
SELECT Attendees.name,
Payments.payment_status
FROM Attendees
LEFT JOIN Payments
ON Attendees.attendee_id = Tickets.attendee_id;
-- RIGHT JOIN – Events without any attendees
SELECT Events.event_name,
       Tickets.ticket_id
FROM Tickets
RIGHT JOIN Events
ON Tickets.event_id = Events.event_id
WHERE Tickets.ticket_id IS NULL;

-- 8. Use Subqueries
-- Identify attendees who booked tickets for multiple events
SELECT *
FROM Attendees
WHERE attendee_id = (
    SELECT attendee_id
    FROM Tickets
    GROUP BY attendee_id
    HAVING COUNT(event_id) > 1
);
-- Retrieve organizers who have managed more than 3 events
SELECT organizer_id,COUNT(*) AS total_events
FROM Events
GROUP BY organizer_id
HAVING COUNT(*) > 3;

-- 9. Implement Date and Time Functions
-- Extract month from event_date
SELECT MONTH(event_date) AS event_month
FROM Events;
-- Calculate days remaining for upcoming events
SELECT DATEDIFF(event_date,CURDATE()) AS days_remaining
FROM Events
WHERE event_date >= CURDATE();
-- Format Payment Date
SELECT DATE_FORMAT(payment_date,'%Y-%m-%d')
AS formatted_date FROM Payments;

-- 10.Use String Manipulation Functions
-- Convert organizer names to uppercase
SELECT UPPER(organizer_name)
FROM Organizers;
-- Remove extra spaces from attendee names
SELECT TRIM(name)
FROM Attendees;

-- 11. Implement Window Functions
-- Rank events based on total revenue earned
SELECT ticket_price * (total_seats - available_seats) AS revenue,
RANK() OVER (
order by ticket_price * (total_seats - available_seats) DESC
) AS revenue_rank
FROM Events;
-- Display cumulative sum of ticket sales
SELECT payment_id,SUM(amount_paid) 
OVER () AS cumulative_sales
FROM Payments;

-- 12.Apply SQL CASE Expressions
-- Categorize events based on ticket sales
SELECT event_name,total_seats,available_seats,
       CASE
           WHEN available_seats < total_seats * 0.20 THEN 'High Demand'
           WHEN available_seats <= total_seats * 0.50 THEN 'Moderate Demand'
           ELSE 'Low Demand'
       END AS demand_status
FROM Events;
-- Assign payment statuses
SELECT payment_id,payment_status,
       CASE
           WHEN payment_status = 'Success' THEN 'Successful'
           WHEN payment_status = 'Failed'  THEN 'Failed'
           ELSE 'Pending'
       END AS final_status
FROM Payments;

	
