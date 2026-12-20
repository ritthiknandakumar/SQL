CREATE DATABASE MOVIES;
USE MOVIES;
CREATE TABLE MovieBookings(
BookingID int,MovieName varchar(40),
Genre varchar(30),Tickets int,
Ticketprice int,paymentmethod varchar(50),
status varchar(30),rating decimal(2,1));
INSERT INTO MovieBookings
VALUES
(401, 'Leo', 'Action', 4, 250, 'UPI', 'Confirmed', 4.5),
(402, 'Jailer', 'Action', 2, 300, 'Card', 'Confirmed', 4.7),
(403, 'Good Night', 'Comedy', 3, 180, 'Cash', 'Cancelled', NULL),
(404, 'Vikram', 'Action', 5, 280, 'UPI', 'Confirmed', 4.9),
(405, 'Love Today', 'Romance', 2, 200, 'UPI', 'Pending', NULL),
(406, 'Doctor', 'Comedy', 6, 220, 'Card', 'Confirmed', 4.3),
(407, 'Master', 'Action', 1, 250, 'Cash', 'Confirmed', 4.1),
(408, 'Dada', 'Romance', 4, 190, 'Card', 'Pending', NULL),
(409, 'Don', 'Comedy', 3, 210, 'UPI', 'Confirmed', 4.2),
(410, 'Kaithi', 'Thriller', 5, 260, 'UPI', 'Confirmed', 4.8);
SELECT * FROM MovieBookings
WHERE Status = 'Confirmed'
AND Genre IN ('Action', 'Thriller')
AND Tickets BETWEEN 2 AND 5
AND TicketPrice > 200
AND paymentMethod != 'Cash';
SELECT MovieName,Tickets,TicketPrice,
(Tickets * TicketPrice) AS Total_Amount
FROM MovieBookings
WHERE Status = 'Confirmed'
ORDER BY Total_Amount DESC
LIMIT 3;
SELECT SUM(Tickets) AS Total_Tickets_Sold,
SUM(Tickets * TicketPrice) AS Total_Booking_Revenue,
AVG(TicketPrice) AS Average_Ticket_Price,
MIN(TicketPrice) AS Minimum_Ticket_Price,
MAX(TicketPrice) AS Maximum_Ticket_Price
FROM MovieBookings
WHERE Status = 'Confirmed'
AND paymentMethod IN ('UPI', 'Card');
SELECT *
FROM MovieBookings
WHERE (MovieName LIKE '%a%' OR LENGTH(MovieName) = 3)
AND Rating IS NOT NULL
AND Genre != 'Romance'
ORDER BY Rating DESC; 
set SQL_SAFE_UPDATES=0;
UPDATE MovieBookings
SET TicketPrice = TicketPrice * 0.80
WHERE Status = 'Confirmed'
AND Tickets >= 4
AND paymentMethod = 'UPI'
AND Rating > 4.5;
INSERT INTO MovieBookings VALUES
(411, 'Amaran', 'Action', 3, 280, 'UPI', 'Pending', NULL);
SELECT (Tickets * TicketPrice) AS Total_Amount
FROM MovieBookings
WHERE Status = 'Pending'
AND (Tickets * TicketPrice) > 500;

