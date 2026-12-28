-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 28, 2026 at 02:20 PM
-- Server version: 8.4.7
-- PHP Version: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `flask_practice`
--

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
CREATE TABLE IF NOT EXISTS `students` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Major` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `GPA` decimal(3,2) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=MyISAM AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`ID`, `Name`, `Major`, `GPA`) VALUES
(1, 'Ahmed Ali', 'Computer Science', 3.85),
(2, 'Sara Hassan', 'Information Technology', 3.92),
(3, 'Mohammad Khaled', 'Computer Science', 3.45),
(4, 'Lina Ahmad', 'Software Engineering', 3.75),
(5, 'Omar Samir', 'Information Technology', 2.95),
(6, 'Maya Ibrahim', 'Computer Science', 3.98),
(7, 'Karim Nasser', 'Business Administration', 3.20),
(8, 'Nour Fadi', 'Computer Science', 3.65),
(9, 'Rami George', 'Software Engineering', 2.80),
(10, 'Leen Tarek', 'Information Technology', 3.55),
(11, 'Hassan Mahmoud', 'Computer Science', 3.10),
(12, 'Yara Khalil', 'Business Administration', 3.88),
(13, 'Ali Mostafa', 'Computer Science', 2.75),
(14, 'Jana Michel', 'Software Engineering', 3.95),
(15, 'Ziad Fouad', 'Information Technology', 3.40),
(16, 'Mariam Adel', 'Computer Science', 3.70),
(17, 'Fadi Ibrahim', 'Business Administration', 2.90),
(18, 'Rita Elias', 'Information Technology', 3.82),
(19, 'Tamer Hadi', 'Computer Science', 3.25),
(20, 'Dalia Wael', 'Software Engineering', 3.60),
(21, 'Joseph Nabil', 'Computer Science', 3.05),
(22, 'Farah Ahmad', 'Information Technology', 3.90),
(23, 'Bilal Omar', 'Computer Science', 2.65),
(24, 'Hiba Samer', 'Business Administration', 3.78),
(25, 'Tony Khalil', 'Software Engineering', 3.35),
(26, 'Salma Riad', 'Computer Science', 3.87),
(27, 'Maher Ali', 'Information Technology', 2.85),
(28, 'Mira Hassan', 'Computer Science', 3.50),
(29, 'Elias Karim', 'Software Engineering', 3.15),
(30, 'Aya Mohammad', 'Business Administration', 3.99),
(31, 'Khaled Sami', 'Computer Science', 3.30),
(32, 'Nancy George', 'Information Technology', 3.72),
(33, 'Samir Fares', 'Computer Science', 2.55),
(34, 'Lara Nasser', 'Software Engineering', 3.80),
(35, 'Wael Ahmad', 'Business Administration', 3.12),
(36, 'Rana Fadi', 'Computer Science', 3.68),
(37, 'George Michel', 'Information Technology', 2.70),
(38, 'Haneen Ali', 'Computer Science', 3.94),
(39, 'Bassem Tarek', 'Software Engineering', 3.42),
(40, 'Dina Hassan', 'Business Administration', 3.62),
(41, 'Nabil Omar', 'Computer Science', 2.45),
(42, 'Reem Khaled', 'Information Technology', 3.76),
(43, 'Samer Ibrahim', 'Computer Science', 3.18),
(44, 'Joud Karim', 'Software Engineering', 3.89),
(45, 'Fouad Nasser', 'Business Administration', 2.98),
(46, 'Mona Adel', 'Computer Science', 3.73),
(47, 'Tarek Samir', 'Information Technology', 3.08),
(48, 'Celine Rami', 'Software Engineering', 3.96),
(49, 'Hadi Mahmoud', 'Computer Science', 2.60),
(50, 'Rayan George', 'Business Administration', 3.84);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
