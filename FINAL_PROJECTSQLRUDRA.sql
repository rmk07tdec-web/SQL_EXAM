Create database Final_Project;/*creating database*/
use Final_Project;/*using the database*/

CREATE TABLE Events (
    event_id INT PRIMARY KEY,
    event_name VARCHAR(25) NOT NULL,
    event_date DATE NOT NULL,
    venue_id INT,
    organizer_id INT,
    ticket_price INT(8),
    total_seats INT,
    available_seats INT,
    FOREIGN KEY (venue_id) REFERENCES Venues(venue_id),
    FOREIGN KEY (organizer_id) REFERENCES Organizers(organizer_id)
);

CREATE TABLE Venues (
    venue_id INT PRIMARY KEY,
    venue_name VARCHAR(25) NOT NULL,
    location VARCHAR(35) NOT NULL,
    Capacity INT
);

CREATE TABLE Organizers(
    organizer_id INT PRIMARY KEY,
    organizer_name VARCHAR(25) NOT NULL,
    contact_email VARCHAR(35) NOT NULL,
    phone_number INT(10) UNIQUE NOT NULL
);

CREATE TABLE Attendees(
    attendee_id INT PRIMARY KEY,
    name VARCHAR(25) NOT NULL,
    email VARCHAR(35) NOT NULL,
    phone_number INT(10) UNIQUE NOT NULL
);

CREATE TABLE Tickets(
    ticket_id INT PRIMARY KEY,
    event_id INT,
    attendee_id INT,
    booking_date DATE NOT NULL,
    status VARCHAR(20) CHECK (status IN ('Confirmed', 'Cancelled', 'Pending')),
    FOREIGN KEY (event_id) REFERENCES Events(event_id),
    FOREIGN KEY (attendee_id) REFERENCES Attendees(attendee_id)
);	
	
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    ticket_id INT NOT NULL,
    amount_paid INT(10) NOT NULL,
    payment_status VARCHAR(20) CHECK (payment_status IN ('Success', 'Failed', 'Pending')),
    payment_date DATE,
    FOREIGN KEY (ticket_id) REFERENCES Tickets(ticket_id)
);

-- Insert multiple events at once
INSERT INTO Events (
    event_id, 
    event_name, 
    event_date, 
    ticket_price, 
    total_seats, 
    available_seats
) 
VALUES 
	(1,'Concert','2026-12-22',1200,450,420),
    (2,'Music Fest','2026-12-12',800,500,450),
    (3,'Art Expo','2026-12-25',500,200,200),
	(4,'Car Expo','2027-1-2',1200,450,420),
    (5,'Jewel Fest','2026-12-16',800,500,450),
    (6,'Art Expo','2026-12-2',500,200,200),
	(7,'Concert','2026-12-22',1200,450,420),
    (8,'Music Fest','2026-11-22',800,500,450),
    (9,'Bike Expo','2026-12-22',500,200,200);
    
-- Insert multiple venues at once
INSERT INTO Venues (
	venue_id ,
    venue_name,
    location,
    Capacity 
) 
VALUES 
	(501,'M.G Ground','Surat',420),
    (502,'P.G Ground','Surat',450),
    (503,'M.G Ground','Surat',200),
	(504,'M.G Ground','Surat',420),
    (505,'M.G Ground','Surat',450),
    (506,'M.G Ground','Surat',200),
	(507,'M.G Ground','Surat',420),
    (508,'M.G Ground','Surat',450),
    (509,'M.G Ground','Surat',200);
    
-- Insert multiple organizers at once
INSERT INTO Organizers (
    organizer_id,
    organizer_name,
    contact_email,
    phone_number)
VALUES 
	(601,'John','John@gmail.com',987565217),
    (602,'Eleven','Eleven@gmail.com',908565217),
    (603,'Will','Will@gmail.com',978756217),
	(604,'Mike','Mike@gmail.com',608755217),
    (605,'Lucas','Lucas@gmail.com',908765219),
    (606,'Bren','Bren@gmail.com',908757217),
	(607,'Steve','Steve@gmail.com',988755217),
    (608,'Hamilton','Hamilton@gmail.com',948765217),
    (609,'Rosberg','Rosberg@gmail.com',948756217);

-- Insert multiple attendees at once
INSERT INTO attendees (
	attendee_id,
    name,
    email,
    phone_number)
VALUES 
	(701,'Wick','Wick@gmail.com',987505217),
    (702,'Jack','Jack@gmail.com',908555217),
    (703,'kite','kite@gmail.com',972756217),
	(704,'Mike','Mike@gmail.com',608745217),
    (705,'Lucas','Lucas@gmail.com',408765219),
    (706,'Nico','Nico@gmail.com',908797217),
	(707,'Steve','Steve@gmail.com',968755217),
    (708,'Hamil','Hamil@gmail.com',968765217),
    (709,'Ross','Ross@gmail.com',948556217);
	
-- Insert multiple tickets at once
INSERT INTO tickets (
	ticket_id,
    booking_date,
    status)
VALUES 
	(801,'2026-12-20','Confirmed'),
    (802,'2026-12-21','Pending'),
    (803,'2026-12-22','Cancelled'),
	(804,'2026-12-25','Pending'),
    (805,'2026-12-02','Confirmed'),
    (806,'2026-11-22','Confirmed'),
	(807,'2026-10-12','Confirmed'),
    (808,'2026-10-28','Confirmed'),
    (809,'2026-12-09','Cancelled');	
    
-- Insert multiple payments at once

INSERT INTO payments (
payment_id, 
ticket_id, 
amount_paid,
payment_status,
payment_date)
VALUES
	(901,801,1200,'Success','2026-12-20'),
    (902,802,0,'Pending','2026-12-21'),
    (903,803,0,'Failed','2026-12-22'),
	(904,804,0,'Pending','2026-12-25'),
    (905,805,500,'Success','2026-12-02'),
    (906,806,1200,'Success','2026-11-22'),
	(907,807,800,'Success','2026-10-12'),
    (908,808,1200,'Success','2026-10-28'),
    (909,809,500,'Success','2026-12-09');	 

-- 1.Implement CRUD Operations
Select * from attendees; 
Select * from organizers;
Select * from events; 
Select * from tickets; 
Select * from venues; 
Select * from payments; 

-- 2.Implement SQL Clauses
Select *,event_name from events where event_date>current_date(); /*Upcoming events*/


