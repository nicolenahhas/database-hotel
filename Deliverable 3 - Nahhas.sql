--Nicole Nahhas
-- IT 202
-- Deliverable 3


-- Create the database for hotel system
CREATE DATABASE Hotel;

-- Create table and identify its attributes
-- Tables being created are hotel, hotel chain, employees, department, bookings, guests, and rooms

create table Hotel (
	Hotel_ID int,
	Hotel_name varchar(75),
	Floor_count int,
	Room_capacity int,
	Hotel_chain_ID int,
	primary key (Hotel_ID),
	foreign key(Hotel_chain_ID)
		REFERENCES Hotel_Chain(Hotel_chain_ID)
);

create table Hotel_Chain (
	Hotel_chain_ID int,
	Chain_location varchar(75),
	Chain_phoneNum varchar(75),
	primary key(Hotel_chain_ID)
);

create table Department (
	Department_ID int,
	Department_name varchar(75),
	primary key(Department_ID)
);

create table Employees (
	Employee_ID int,
	Emp_firstName varchar(75),
	Emp_lastName varchar(75),
	Emp_address varchar(75),
	Emp_phoneNum varchar(75),
	Department_ID int,
	Hotel_ID int,
	primary key(Employee_ID),
	foreign key(Department_ID)
		REFERENCES Department(Department_ID),
	foreign key(Hotel_ID)
		REFERENCES Hotel(Hotel_ID)
);

create table Rooms (
	Room_ID varchar(10),
	Room_type varchar(75),
	Room_cost DECIMAL,
	Floor_number int,
	Room_number int,
	primary key (Room_ID)
);

create table Guests (
	Guest_ID varchar(10),
	G_firstName varchar(75),
	G_lastName varchar(75),
	G_cardNum varchar(75),
	G_phoneNum varchar(75),
	G_Address varchar(75),
	Room_ID varchar(10),
	Primary key(Guest_ID),
	foreign key (Room_ID)
		REFERENCES Rooms(Room_ID)
);

create table Bookings (
	Booking_ID int,
	Booking_date Date,
	Duration_stay int,
	Check_IN_date Date,
	Check_OUT_date Date,
	Total_rooms int,
	Total_price DECIMAL,
	Payment_type varchar(75),
	Guest_ID varchar(10),
	Hotel_ID int,
	primary key(Booking_ID),
	foreign key(Guest_ID)
		REFERENCES Guests(Guest_ID),
	foreign key(Hotel_ID)
		REFERENCES Hotel(Hotel_ID)
);



--Inserting values in the tables - example data is 3 values each 

--Hotel data
INSERT INTO Hotel(Hotel_ID, Hotel_name, Floor_count, Room_capacity, Hotel_chain_ID)
VALUES (101, 'Sunset', '50', '100', 201);
INSERT INTO Hotel(Hotel_ID, Hotel_name, Floor_count, Room_capacity, Hotel_chain_ID)
VALUES (102, 'Starlight', '70', '140', 202);
INSERT INTO Hotel(Hotel_ID, Hotel_name, Floor_count, Room_capacity, Hotel_chain_ID)
VALUES (103, 'Evening', '30', '60', 203);

--Hotel chain data
INSERT INTO Hotel_Chain (Hotel_chain_ID, Chain_location, Chain_phoneNum)
VALUES (201, 'Florida', '586-692-3520');
INSERT INTO Hotel_Chain (Hotel_chain_ID, Chain_location, Chain_phoneNum)
VALUES (202, 'Michigan', '586-268-5656');
INSERT INTO Hotel_Chain (Hotel_chain_ID, Chain_location, Chain_phoneNum)
VALUES (203, 'Texas', '414-684-6984');

--Employee data
INSERT INTO Employees (Employee_ID, Emp_firstName, Emp_lastName, Emp_address, Emp_phoneNum, Department_ID, Hotel_ID)
VALUES (1122, 'Janice', 'Cooper','3412 Vargis Cir Windsor Mill, Maryland' ,'410-944-4151' , 10, 102);
INSERT INTO Employees (Employee_ID, Emp_firstName, Emp_lastName, Emp_address, Emp_phoneNum, Department_ID, Hotel_ID)
VALUES (1133, 'George', 'Kliene', '6 Brook Ln Westport, Connecticut', '203-255-4837', 30, 101);
INSERT INTO Employees (Employee_ID, Emp_firstName, Emp_lastName, Emp_address, Emp_phoneNum, Department_ID, Hotel_ID)
VALUES (1144, 'Karen', 'Roberts', '2954 Middlebrook Rd Staunton, Virginia' ,'540-887-8174', 20, 103);

--Department data
INSERT INTO Department (Department_ID, Department_name)
VALUES (10, 'Cleaning');
INSERT INTO Department (Department_ID, Department_name)
VALUES (20, 'Maintenance');
INSERT INTO Department (Department_ID, Department_name)
VALUES (30, 'Management');

--Booking data
INSERT INTO Bookings (Booking_ID, Booking_date, Duration_stay, Check_IN_date, Check_OUT_date, Total_rooms, Total_price, Payment_type, Guest_ID, Hotel_ID)
VALUES ( 301, '2023-1-12', '3', '2023-06-25', '2023-06-28', '1', '$300', 'card', 'G106', 101);
INSERT INTO Bookings (Booking_ID, Booking_date, Duration_stay, Check_IN_date, Check_OUT_date, Total_rooms, Total_price, Payment_type, Guest_ID, Hotel_ID)
VALUES ( 302, '2023-03-05', '2', '2023-10-27', '2023-10-29', '1', '$100', 'card', 'G104', 102);
INSERT INTO Bookings (Booking_ID, Booking_date, Duration_stay, Check_IN_date, Check_OUT_date, Total_rooms, Total_price, Payment_type, Guest_ID, Hotel_ID)
VALUES ( 303, '2023-06-22', '10', '2023-09-05', '2023-09-14', '1', '$200', 'card', 'G105', 103);


--Guest data
INSERT INTO Guests (Guest_ID, G_firstName, G_lastName, G_cardNum, G_phoneNum, G_Address, Room_ID)
VALUES ('G104', 'David', 'Garden', 'CC22', '903-645-3512', '105 Hughes Ave Daingerfield, Texas', 'C22');
INSERT INTO Guests (Guest_ID, G_firstName, G_lastName, G_cardNum, G_phoneNum, G_Address, Room_ID)
VALUES ('G105', 'Zayne', 'Lender', 'CD4', '425-396-7869', '6701 Elderberry Ave SE Snoqualmie, Washington', 'D4');
INSERT INTO Guests (Guest_ID, G_firstName, G_lastName, G_cardNum, G_phoneNum, G_Address, Room_ID)
VALUES ('G106', 'Harper', 'Cook', 'CF10', '703-830-5046', '4627 Baugher Dr Centreville, Virginia', 'F10');

--Room data
INSERT INTO Rooms (Room_ID, Room_type, Room_cost, Floor_number, Room_number)
VALUES ('C22', 'single','$100', '3', '22');
INSERT INTO Rooms (Room_ID, Room_type, Room_cost, Floor_number, Room_number)
VALUES ('D4', 'double','$200', '4', '4');
INSERT INTO Rooms (Room_ID, Room_type, Room_cost, Floor_number, Room_number)
VALUES ('F10', 'suit','$300', '6', '10');