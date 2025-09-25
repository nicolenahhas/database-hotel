--Nicole Nahhas
-- IT 202
-- Deliverable 4

--Query 1
	--All information from the Department table.
SELECT * FROM Department;

--Query 2
	-- Selects all the information from the Bookings and Guests tables.

SELECT * FROM Bookings
INNER JOIN Guests
ON Bookings.Guest_ID = Guests.Guest_ID;

--Query 3
	--The number of floors and rooms available in each hotel.
SELECT Hotel_name, Floor_count, Room_capacity
FROM Hotel;

--Query 4
	-- The total number of rooms booked and their booking dates in the Hotel with the ID 102.
SELECT SUM(Total_rooms) AS 'Total Rooms Booked'
FROM Bookings 
WHERE Booking_date LIKE '2023-10-02' AND Hotel_ID = 102;

--Query 5
	-- The number of bookings during the year 2023 in the hotel with the ID 103.
SELECT count(*) AS 'Total Bookings' 			
FROM Bookings
WHERE YEAR(Booking_date) = 2023 AND Hotel_ID = 103;

--Query 6
	-- The total number of hotels under the hotel chain ID 201.
SELECT count(*) AS 'Total Hotels' 
FROM Hotel_Chain 
WHERE Hotel_chain_ID = 201;

--Query 7
	--Get the guest name and contact information for guests checking in on the 9th month (September).
SELECT G_firstName, G_lastName,G_phoneNum
FROM Guests
WHERE Guest_ID IN 
	( SELECT distinct Guest_ID 		
		FROM Bookings
		WHERE MONTH(Check_IN_date) = 09);	

