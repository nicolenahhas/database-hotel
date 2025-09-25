-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 25, 2025 at 04:54 PM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 8.2.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hotel`
--

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `Booking_ID` int(11) NOT NULL,
  `Booking_date` date DEFAULT NULL,
  `Duration_stay` int(11) DEFAULT NULL,
  `Check_IN_date` date DEFAULT NULL,
  `Check_OUT_date` date DEFAULT NULL,
  `Total_rooms` int(11) DEFAULT NULL,
  `Total_price` decimal(10,0) DEFAULT NULL,
  `Payment_type` varchar(75) DEFAULT NULL,
  `Guest_ID` varchar(10) DEFAULT NULL,
  `Hotel_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`Booking_ID`, `Booking_date`, `Duration_stay`, `Check_IN_date`, `Check_OUT_date`, `Total_rooms`, `Total_price`, `Payment_type`, `Guest_ID`, `Hotel_ID`) VALUES
(301, '2023-01-12', 3, '2023-06-25', '2023-06-28', 1, '0', 'card', 'G106', 101),
(302, '2023-03-05', 2, '2023-10-27', '2023-10-29', 1, '0', 'card', 'G104', 102),
(303, '2023-06-22', 10, '2023-09-05', '2023-09-14', 1, '0', 'card', 'G105', 103);

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `Department_ID` int(11) NOT NULL,
  `Department_name` varchar(75) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`Department_ID`, `Department_name`) VALUES
(10, 'Cleaning'),
(20, 'Maintenance'),
(30, 'Management');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `Employee_ID` int(11) NOT NULL,
  `Emp_firstName` varchar(75) DEFAULT NULL,
  `Emp_lastName` varchar(75) DEFAULT NULL,
  `Emp_address` varchar(75) DEFAULT NULL,
  `Emp_phoneNum` varchar(75) DEFAULT NULL,
  `Department_ID` int(11) DEFAULT NULL,
  `Hotel_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`Employee_ID`, `Emp_firstName`, `Emp_lastName`, `Emp_address`, `Emp_phoneNum`, `Department_ID`, `Hotel_ID`) VALUES
(1122, 'Janice', 'Cooper', '3412 Vargis Cir Windsor Mill, Maryland', '410-944-4151', 10, 102),
(1133, 'George', 'Kliene', '6 Brook Ln Westport, Connecticut', '203-255-4837', 30, 101),
(1144, 'Karen', 'Roberts', '2954 Middlebrook Rd Staunton, Virginia', '540-887-8174', 20, 103);

-- --------------------------------------------------------

--
-- Table structure for table `guests`
--

CREATE TABLE `guests` (
  `Guest_ID` varchar(10) NOT NULL,
  `G_firstName` varchar(75) DEFAULT NULL,
  `G_lastName` varchar(75) DEFAULT NULL,
  `G_cardNum` varchar(75) DEFAULT NULL,
  `G_phoneNum` varchar(75) DEFAULT NULL,
  `G_Address` varchar(75) DEFAULT NULL,
  `Room_ID` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `guests`
--

INSERT INTO `guests` (`Guest_ID`, `G_firstName`, `G_lastName`, `G_cardNum`, `G_phoneNum`, `G_Address`, `Room_ID`) VALUES
('G104', 'David', 'Garden', 'CC22', '903-645-3512', '105 Hughes Ave Daingerfield, Texas', 'C22'),
('G105', 'Zayne', 'Lender', 'CD4', '425-396-7869', '6701 Elderberry Ave SE Snoqualmie, Washington', 'D4'),
('G106', 'Harper', 'Cook', 'CF10', '703-830-5046', '4627 Baugher Dr Centreville, Virginia', 'F10');

-- --------------------------------------------------------

--
-- Table structure for table `hotel`
--

CREATE TABLE `hotel` (
  `Hotel_ID` int(11) NOT NULL,
  `Hotel_name` varchar(75) DEFAULT NULL,
  `Floor_count` int(11) DEFAULT NULL,
  `Room_capacity` int(11) DEFAULT NULL,
  `Hotel_chain_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hotel`
--

INSERT INTO `hotel` (`Hotel_ID`, `Hotel_name`, `Floor_count`, `Room_capacity`, `Hotel_chain_ID`) VALUES
(101, 'Sunset', 50, 100, 201),
(102, 'Starlight', 70, 140, 202),
(103, 'Evening', 30, 60, 203);

-- --------------------------------------------------------

--
-- Table structure for table `hotel_chain`
--

CREATE TABLE `hotel_chain` (
  `Hotel_chain_ID` int(11) NOT NULL,
  `Chain_location` varchar(75) DEFAULT NULL,
  `Chain_phoneNum` varchar(75) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hotel_chain`
--

INSERT INTO `hotel_chain` (`Hotel_chain_ID`, `Chain_location`, `Chain_phoneNum`) VALUES
(201, 'Florida', '586-692-3520'),
(202, 'Michigan', '586-268-5656'),
(203, 'Texas', '414-684-6984');

-- --------------------------------------------------------

--
-- Table structure for table `rooms`
--

CREATE TABLE `rooms` (
  `Room_ID` varchar(10) NOT NULL,
  `Room_type` varchar(75) DEFAULT NULL,
  `Room_cost` decimal(10,0) DEFAULT NULL,
  `Floor_number` int(11) DEFAULT NULL,
  `Room_number` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rooms`
--

INSERT INTO `rooms` (`Room_ID`, `Room_type`, `Room_cost`, `Floor_number`, `Room_number`) VALUES
('C22', 'single', '100', 3, 22),
('D4', 'double', '200', 4, 4),
('F10', 'suit', '300', 6, 10);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`Booking_ID`),
  ADD KEY `Guest_ID` (`Guest_ID`),
  ADD KEY `Hotel_ID` (`Hotel_ID`);

--
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`Department_ID`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`Employee_ID`),
  ADD KEY `Department_ID` (`Department_ID`),
  ADD KEY `Hotel_ID` (`Hotel_ID`);

--
-- Indexes for table `guests`
--
ALTER TABLE `guests`
  ADD PRIMARY KEY (`Guest_ID`),
  ADD KEY `Room_ID` (`Room_ID`);

--
-- Indexes for table `hotel`
--
ALTER TABLE `hotel`
  ADD PRIMARY KEY (`Hotel_ID`),
  ADD KEY `Hotel_chain_ID` (`Hotel_chain_ID`);

--
-- Indexes for table `hotel_chain`
--
ALTER TABLE `hotel_chain`
  ADD PRIMARY KEY (`Hotel_chain_ID`);

--
-- Indexes for table `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`Room_ID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`Guest_ID`) REFERENCES `guests` (`Guest_ID`),
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`Hotel_ID`) REFERENCES `hotel` (`Hotel_ID`);

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`Department_ID`) REFERENCES `department` (`Department_ID`),
  ADD CONSTRAINT `employees_ibfk_2` FOREIGN KEY (`Hotel_ID`) REFERENCES `hotel` (`Hotel_ID`);

--
-- Constraints for table `guests`
--
ALTER TABLE `guests`
  ADD CONSTRAINT `guests_ibfk_1` FOREIGN KEY (`Room_ID`) REFERENCES `rooms` (`Room_ID`);

--
-- Constraints for table `hotel`
--
ALTER TABLE `hotel`
  ADD CONSTRAINT `hotel_ibfk_1` FOREIGN KEY (`Hotel_chain_ID`) REFERENCES `hotel_chain` (`Hotel_chain_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
