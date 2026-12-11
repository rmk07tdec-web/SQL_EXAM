Event Management System Database:-
This repository contains the database schema design and SQL scripts required to implement an Event Management System as specified in the Practical Exam .

Database Schema:-
1. Events
• event_id (Primary Key)
• event_name
• event_date
• venue_id (Foreign Key referencing Venues.venue_id)
• organizer_id (Foreign Key referencing Organizers.organizer_id)
• ticket_price
• total_seats
• available_seats
2. Venues
• venue_id (Primary Key)
• venue_name
• location
• capacity
3. Organizers
• organizer_id (Primary Key)
• organizer_name
• contact_email
• phone_number
4. Attendees
• attendee_id (Primary Key)
• name
• email
• phone_number
5. Tickets
• ticket_id (Primary Key)
• event_id (Foreign Key referencing Events.event_id)
• attendee_id (Foreign Key referencing Attendees.attendee_id)
• booking_date
• status (Confirmed, Cancelled, Pending)
6. Payments
• payment_id (Primary Key)
• ticket_id (Foreign Key referencing Tickets.ticket_id)
• amount_paid
• payment_status (Success, Failed, Pending)
• payment_date

🛠️ Tasks & Functionalities:-

1. CRUD Operations
• Add, update, delete, and search capabilities for events, venues, organizers, attendees, and ticket bookings.

2. SQL Clauses (WHERE, HAVING, LIMIT)
• Retrieve upcoming events taking place in a specific city.
• Fetch the top 5 highest revenue-generating events.
• Locate attendees who have booked tickets within the last 7 days.

3. SQL Operators (AND, OR, NOT)
• Filter events scheduled in December that have more than 50% available seats remaining.
• Find attendees who have either booked a ticket OR currently have a pending payment status.
• Identify all events that are NOT fully booked.

4. Sorting & Grouping Data (ORDER BY, GROUP BY)
• Sort events by date in ascending chronological order.
• Calculate the total count of attendees for each event.
• Display the cumulative revenue generated per individual event.

5. Aggregate Functions
• Compute total overall revenue generated across all events.
• Isolate the specific event with the highest total number of attendees.
• Calculate the average ticket price across the entire platform.

6. Relational Integrity & Constraints
• Enforce rules ensuring attendees cannot purchase duplicate tickets for the exact same event multiple times.
• Maintain a strict foreign key mapping linking payments to their corresponding valid tickets.

7. Joins Exploration
• INNER JOIN: Combine full event details side-by-side with related venue information.
• LEFT JOIN: Identify all attendees who booked a ticket but have not finalized a matching payment.
• RIGHT JOIN: Highlight events that currently have zero attendee bookings.
• FULL OUTER JOIN: Uncover a complete mapping of attendees who haven't booked tickets along with tickets unlinked to attendees.

8. Subqueries
• Extract events that have managed to generate revenue figures above the baseline average ticket sales.
• Pinpoint attendees who have actively booked tickets across multiple distinct events.
• Identify high-volume organizers who have managed more than 3 unique events.

9. Date & Time Functions
• Isolate the month portion from event_date columns to gauge performance trends over time.
• Dynamically compute the absolute number of days remaining until an upcoming event occurs.
• Standardize and format all payment_date columns to the uniform YYYY-MM-DD HH:MM:SS format standard.

10. String Manipulation Functions
• Transform all database records for organizer names into standard uppercase formatting.
• Clean and strip extraneous padding spaces from attendee names using TRIM().
• Sanitize email field anomalies by replacing any existing NULL records with the string "Not Provided".

11. Advanced Window Functions
• Generate a competitive numerical ranking of events based strictly on total revenue metrics earned.
• Display a progressive, running cumulative sum total representing ticket sales over time.
• Calculate and track the running total of registered attendees grouped per event.

12. SQL CASE Expressions
• Event Classification: Group events dynamically into distinct demand tiers based on relative seed capacities:
 • "High Demand": when available_seats fall strictly below 20% of total_seats.
 • "Moderate Demand": when available_seats sit comfortably BETWEEN 20% and 50% of total_seats.
 • "Low Demand": default condition for all other space scenarios.
• Payment Normalization: Recast payment flag types cleanly into custom text strings:
 • Returns "Successful" if payment_status = 'Success'.
 • Returns "Failed" if payment_status = 'Failed'.
 • Returns "Pending" under any alternative status context.

 

