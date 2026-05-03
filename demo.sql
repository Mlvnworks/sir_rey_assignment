-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: May 03, 2026 at 06:27 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `demo`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_check_campus_duplicate` (IN `p_campusName` VARCHAR(120), IN `p_campusID` INT)   BEGIN
    IF p_campusID = 0 THEN
        SELECT COUNT(*) as cnt FROM campus 
        WHERE campusName = p_campusName AND dateDeleted IS NULL;
    ELSE
        SELECT COUNT(*) as cnt FROM campus 
        WHERE campusName = p_campusName 
        AND campusID != p_campusID AND dateDeleted IS NULL;
    END IF;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_check_course_duplicate` (IN `p_courseName` VARCHAR(120), IN `p_courseID` INT)   BEGIN
    IF p_courseID = 0 THEN
        SELECT COUNT(*) as cnt FROM course 
        WHERE courseName = p_courseName AND dateDeleted IS NULL;
    ELSE
        SELECT COUNT(*) as cnt FROM course 
        WHERE courseName = p_courseName 
        AND courseID != p_courseID AND dateDeleted IS NULL;
    END IF;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_check_enrollment_duplicate` (IN `p_enrollmentNo` VARCHAR(50), IN `p_enrollmentID` INT)   BEGIN
    IF p_enrollmentID = 0 THEN
        SELECT COUNT(*) as cnt FROM enrollment 
        WHERE enrollmentNo = p_enrollmentNo AND dateDeleted IS NULL;
    ELSE
        SELECT COUNT(*) as cnt FROM enrollment 
        WHERE enrollmentNo = p_enrollmentNo 
        AND enrollmentID != p_enrollmentID AND dateDeleted IS NULL;
    END IF;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_check_role_duplicate` (IN `p_roleName` VARCHAR(80), IN `p_roleID` INT)   BEGIN
    IF p_roleID = 0 THEN
        SELECT COUNT(*) as cnt FROM role 
        WHERE roleName = p_roleName AND dateDeleted IS NULL;
    ELSE
        SELECT COUNT(*) as cnt FROM role 
        WHERE roleName = p_roleName 
        AND roleID != p_roleID AND dateDeleted IS NULL;
    END IF;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_check_student_duplicate` (IN `p_studentNo` VARCHAR(50), IN `p_email` VARCHAR(120), IN `p_studentID` INT)   BEGIN
    IF p_studentID = 0 THEN
        SELECT COUNT(*) as cnt FROM students 
        WHERE (studentNo = p_studentNo OR email = p_email) AND dateDeleted IS NULL;
    ELSE
        SELECT COUNT(*) as cnt FROM students 
        WHERE (studentNo = p_studentNo OR email = p_email) 
        AND studentID != p_studentID AND dateDeleted IS NULL;
    END IF;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_check_user_duplicate` (IN `p_fullName` VARCHAR(120), IN `p_username` VARCHAR(80), IN `p_email` VARCHAR(120), IN `p_userID` INT)   BEGIN
    IF p_userID = 0 THEN
        SELECT COUNT(*) as cnt FROM users 
        WHERE (fullName = p_fullName OR username = p_username OR email = p_email) 
        AND dateDeleted IS NULL;
    ELSE
        SELECT COUNT(*) as cnt FROM users 
        WHERE (fullName = p_fullName OR username = p_username OR email = p_email) 
        AND userID != p_userID AND dateDeleted IS NULL;
    END IF;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_count_campuses` ()   BEGIN
    SELECT COUNT(campusID) as cnt FROM campus WHERE dateDeleted IS NULL;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_count_courses` ()   BEGIN
    SELECT COUNT(courseID) as cnt FROM course WHERE dateDeleted IS NULL;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_count_enrollments` ()   BEGIN
    SELECT COUNT(enrollmentID) as cnt FROM enrollment WHERE dateDeleted IS NULL;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_count_roles` ()   BEGIN
    SELECT COUNT(roleID) as cnt FROM role WHERE dateDeleted IS NULL;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_count_students` ()   BEGIN
    SELECT COUNT(studentID) as cnt FROM students WHERE dateDeleted IS NULL;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_count_users` ()   BEGIN
    SELECT COUNT(userID) as cnt FROM users WHERE dateDeleted IS NULL;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_create_campus` (IN `p_campusName` VARCHAR(120), IN `p_campusDesc` VARCHAR(255))   BEGIN
    INSERT INTO campus (campusName, campusDesc) 
    VALUES (p_campusName, p_campusDesc);
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_create_course` (IN `p_courseName` VARCHAR(120), IN `p_courseDesc` VARCHAR(255))   BEGIN
    INSERT INTO course (courseName, courseDesc) 
    VALUES (p_courseName, p_courseDesc);
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_create_enrollment` (IN `p_enrollmentNo` VARCHAR(50), IN `p_studentName` VARCHAR(120), IN `p_courseName` VARCHAR(120), IN `p_campusName` VARCHAR(120), IN `p_status` VARCHAR(30))   BEGIN
    INSERT INTO enrollment (enrollmentNo, studentName, courseName, campusName, status) 
    VALUES (p_enrollmentNo, p_studentName, p_courseName, p_campusName, p_status);
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_create_role` (IN `p_roleName` VARCHAR(80), IN `p_roleDesc` VARCHAR(255))   BEGIN
    INSERT INTO role (roleName, roleDesc) 
    VALUES (p_roleName, p_roleDesc);
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_create_student` (IN `p_studentNo` VARCHAR(50), IN `p_fullName` VARCHAR(120), IN `p_email` VARCHAR(120), IN `p_yearLevel` VARCHAR(30))   BEGIN
    INSERT INTO students (studentNo, fullName, email, yearLevel) 
    VALUES (p_studentNo, p_fullName, p_email, p_yearLevel);
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_create_user` (IN `p_fullName` VARCHAR(120), IN `p_username` VARCHAR(80), IN `p_email` VARCHAR(120), IN `p_password` VARCHAR(255))   BEGIN
    INSERT INTO users (fullName, username, email, password) 
    VALUES (p_fullName, p_username, p_email, p_password);
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_delete_campus` (IN `p_campusID` INT, IN `p_dateDeleted` DATE)   BEGIN
    UPDATE campus SET dateDeleted = p_dateDeleted WHERE campusID = p_campusID;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_delete_course` (IN `p_courseID` INT, IN `p_dateDeleted` DATE)   BEGIN
    UPDATE course SET dateDeleted = p_dateDeleted WHERE courseID = p_courseID;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_delete_enrollment` (IN `p_enrollmentID` INT, IN `p_dateDeleted` DATE)   BEGIN
    UPDATE enrollment SET dateDeleted = p_dateDeleted WHERE enrollmentID = p_enrollmentID;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_delete_role` (IN `p_roleID` INT, IN `p_dateDeleted` DATE)   BEGIN
    UPDATE role SET dateDeleted = p_dateDeleted WHERE roleID = p_roleID;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_delete_student` (IN `p_studentID` INT, IN `p_dateDeleted` DATE)   BEGIN
    UPDATE students SET dateDeleted = p_dateDeleted WHERE studentID = p_studentID;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_delete_user` (IN `p_userID` INT, IN `p_dateDeleted` DATE)   BEGIN
    UPDATE users SET dateDeleted = p_dateDeleted WHERE userID = p_userID;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_all_campuses` ()   BEGIN
    SELECT * FROM campus WHERE dateDeleted IS NULL ORDER BY campusID DESC;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_all_courses` ()   BEGIN
    SELECT * FROM course WHERE dateDeleted IS NULL ORDER BY courseID DESC;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_all_enrollments` ()   BEGIN
    SELECT * FROM enrollment WHERE dateDeleted IS NULL ORDER BY enrollmentID DESC;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_all_roles` ()   BEGIN
    SELECT * FROM role WHERE dateDeleted IS NULL ORDER BY roleID DESC;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_all_students` ()   BEGIN
    SELECT * FROM students WHERE dateDeleted IS NULL ORDER BY studentID DESC;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_all_users` ()   BEGIN
    SELECT * FROM users WHERE dateDeleted IS NULL ORDER BY userID DESC;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_campus` (IN `p_campusID` INT)   BEGIN
    SELECT * FROM campus WHERE campusID = p_campusID;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_course` (IN `p_courseID` INT)   BEGIN
    SELECT * FROM course WHERE courseID = p_courseID;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_enrollment` (IN `p_enrollmentID` INT)   BEGIN
    SELECT * FROM enrollment WHERE enrollmentID = p_enrollmentID;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_role` (IN `p_roleID` INT)   BEGIN
    SELECT * FROM role WHERE roleID = p_roleID;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_student` (IN `p_studentID` INT)   BEGIN
    SELECT * FROM students WHERE studentID = p_studentID;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_user` (IN `p_userID` INT)   BEGIN
    SELECT * FROM users WHERE userID = p_userID;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_login_user` (IN `p_email` VARCHAR(100))   BEGIN
    SELECT 
        userID, 
        email, 
        fullName, 
        password, 
        dateDeleted
    FROM users 
    WHERE email = p_email AND dateDeleted IS NULL
    LIMIT 1;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_update_campus` (IN `p_campusID` INT, IN `p_campusName` VARCHAR(120), IN `p_campusDesc` VARCHAR(255))   BEGIN
    UPDATE campus 
    SET campusName = p_campusName, 
        campusDesc = p_campusDesc 
    WHERE campusID = p_campusID;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_update_course` (IN `p_courseID` INT, IN `p_courseName` VARCHAR(120), IN `p_courseDesc` VARCHAR(255))   BEGIN
    UPDATE course 
    SET courseName = p_courseName, 
        courseDesc = p_courseDesc 
    WHERE courseID = p_courseID;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_update_enrollment` (IN `p_enrollmentID` INT, IN `p_enrollmentNo` VARCHAR(50), IN `p_studentName` VARCHAR(120), IN `p_courseName` VARCHAR(120), IN `p_campusName` VARCHAR(120), IN `p_status` VARCHAR(30))   BEGIN
    UPDATE enrollment 
    SET enrollmentNo = p_enrollmentNo, 
        studentName = p_studentName, 
        courseName = p_courseName, 
        campusName = p_campusName, 
        status = p_status 
    WHERE enrollmentID = p_enrollmentID;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_update_role` (IN `p_roleID` INT, IN `p_roleName` VARCHAR(80), IN `p_roleDesc` VARCHAR(255))   BEGIN
    UPDATE role 
    SET roleName = p_roleName, 
        roleDesc = p_roleDesc 
    WHERE roleID = p_roleID;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_update_student` (IN `p_studentID` INT, IN `p_studentNo` VARCHAR(50), IN `p_fullName` VARCHAR(120), IN `p_email` VARCHAR(120), IN `p_yearLevel` VARCHAR(30))   BEGIN
    UPDATE students 
    SET studentNo = p_studentNo, 
        fullName = p_fullName, 
        email = p_email, 
        yearLevel = p_yearLevel 
    WHERE studentID = p_studentID;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_update_user` (IN `p_userID` INT, IN `p_fullName` VARCHAR(120), IN `p_username` VARCHAR(80), IN `p_email` VARCHAR(120))   BEGIN
    UPDATE users 
    SET fullName = p_fullName, 
        username = p_username, 
        email = p_email 
    WHERE userID = p_userID;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `campus`
--

CREATE TABLE `campus` (
  `campusID` int(11) NOT NULL,
  `campusName` varchar(120) NOT NULL,
  `campusDesc` varchar(255) NOT NULL,
  `dateCreated` timestamp NOT NULL DEFAULT current_timestamp(),
  `dateDeleted` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `campus`
--

INSERT INTO `campus` (`campusID`, `campusName`, `campusDesc`, `dateCreated`, `dateDeleted`) VALUES
(1, 'Tallavera Campus', 'Extension campus', '2026-03-29 04:52:34', NULL),
(2, 'Cabanatuan Campus', 'main campus', '2026-03-29 04:52:34', NULL),
(4, 'gtz', 'asjd\'', '2026-03-29 06:31:56', '2026-03-29'),
(6, 'test', 'test', '2026-04-18 06:39:04', '2026-04-18');

-- --------------------------------------------------------

--
-- Table structure for table `course`
--

CREATE TABLE `course` (
  `courseID` int(11) NOT NULL,
  `courseName` varchar(120) NOT NULL,
  `courseDesc` varchar(255) NOT NULL,
  `dateCreated` timestamp NOT NULL DEFAULT current_timestamp(),
  `dateDeleted` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `course`
--

INSERT INTO `course` (`courseID`, `courseName`, `courseDesc`, `dateCreated`, `dateDeleted`) VALUES
(1, 'Bachelor of Science in Information Technology', 'Four-year IT degree program', '2026-03-29 04:52:34', NULL),
(2, 'Bachelor of Science in Computer Science', 'Four-year CS degree program', '2026-03-29 04:52:34', NULL),
(3, 'beeds', 'ajsdashdjassd', '2026-03-29 06:30:52', '2026-03-29'),
(6, 'test', 'test', '2026-03-29 06:35:41', '2026-04-18');

-- --------------------------------------------------------

--
-- Table structure for table `enrollment`
--

CREATE TABLE `enrollment` (
  `enrollmentID` int(11) NOT NULL,
  `enrollmentNo` varchar(50) NOT NULL,
  `studentName` varchar(120) NOT NULL,
  `courseName` varchar(120) NOT NULL,
  `campusName` varchar(120) NOT NULL,
  `status` varchar(30) NOT NULL,
  `dateCreated` timestamp NOT NULL DEFAULT current_timestamp(),
  `dateDeleted` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `enrollment`
--

INSERT INTO `enrollment` (`enrollmentID`, `enrollmentNo`, `studentName`, `courseName`, `campusName`, `status`, `dateCreated`, `dateDeleted`) VALUES
(1, 'ENR-2026-0001', 'John Dela Cruz', 'Bachelor of Science in Information Technology', 'Main Campus', 'Pending', '2026-03-29 04:52:34', NULL),
(2, 'ENR-2026-0002', 'Anna Reyes', 'Bachelor of Science in Computer Science', 'North Campus', 'Enrolled', '2026-03-29 04:52:34', NULL),
(3, 'test', 'test', 'test', 'test', 'Enrolled', '2026-04-18 06:40:50', '2026-04-18');

-- --------------------------------------------------------

--
-- Table structure for table `role`
--

CREATE TABLE `role` (
  `roleID` int(11) NOT NULL,
  `roleName` varchar(80) NOT NULL,
  `roleDesc` varchar(255) NOT NULL,
  `dateCreated` timestamp NOT NULL DEFAULT current_timestamp(),
  `dateDeleted` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `role`
--

INSERT INTO `role` (`roleID`, `roleName`, `roleDesc`, `dateCreated`, `dateDeleted`) VALUES
(1, 'Administrator', 'Manages the entire system', '2026-03-29 04:52:34', NULL),
(2, 'Registrars', 'testingjhkaj', '2026-03-29 04:52:34', '2026-05-03'),
(6, 'test', 'test', '2026-05-03 04:14:42', '2026-05-03'),
(7, 'ni', 'ni', '2026-05-03 04:18:21', '2026-05-03'),
(8, 'hehe', 'hehe', '2026-05-03 04:20:47', '2026-05-03');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `studentID` int(11) NOT NULL,
  `studentNo` varchar(50) NOT NULL,
  `fullName` varchar(120) NOT NULL,
  `email` varchar(120) NOT NULL,
  `yearLevel` varchar(30) NOT NULL,
  `dateCreated` timestamp NOT NULL DEFAULT current_timestamp(),
  `dateDeleted` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`studentID`, `studentNo`, `fullName`, `email`, `yearLevel`, `dateCreated`, `dateDeleted`) VALUES
(1, '2026-0001', 'John Dela Cruz', 'john.delacruz@studentmail.com', '1st Year', '2026-03-29 04:52:34', NULL),
(2, '2026-0002', 'test', 'anna.reyes@gmail.com', '2nd Year', '2026-03-29 04:52:34', NULL),
(3, '2026-0003', 'test', 'test@gmai.com', 'test', '2026-04-18 06:40:08', '2026-04-18');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `userID` int(11) NOT NULL,
  `fullName` varchar(120) NOT NULL,
  `username` varchar(80) NOT NULL,
  `email` varchar(120) NOT NULL,
  `password` varchar(255) NOT NULL,
  `dateCreated` timestamp NOT NULL DEFAULT current_timestamp(),
  `dateDeleted` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`userID`, `fullName`, `username`, `email`, `password`, `dateCreated`, `dateDeleted`) VALUES
(1, 'System Admin', 'admin', 'admin@gmail.com', '$2y$12$wDBls6U2zkpglGkxYRoyHOIO3deiix.DZjq/qIY.bmu5QmtpnDBtq', '2026-03-29 04:52:34', NULL),
(13, 'test1', 'test', 'test@gmai.com', '$2y$10$mV5EaNbFPTYwekUVdf/a/eQ82zmPjvZd8rFn08n2sTwAWdRDHzEsC', '2026-04-19 06:30:11', '2026-04-19'),
(14, 'Melvin Agustin', 'mlvn', 'angel@gmail.com', '$2y$10$yiwmArox1.3AO8RDIrCzgeLSjgHnkRBNTSHdhzAEN7.WPPIuUVytG', '2026-04-19 07:36:30', '2026-04-19'),
(15, 'Angel Manzano1', 'angel', 'newuser@gmail.com', '$2y$10$z9vMZUTIqOyEcCRejX53ke8HGEGv3w8dBz4oi2p4g5fnevR1mo3ge', '2026-04-19 07:39:27', '2026-04-19'),
(16, 'juybin', 'juybin', 'juybin@gmail.com', '$2y$10$jU79xGUwpBCGi6BTqaE0qO29s2K9RG0BbgiLoVn.XgRZg7vQBEG9S', '2026-04-19 08:05:03', '2026-04-19'),
(17, 'jake', 'jake', 'jake@gmail.com', '$2y$10$tiw35Ts8lq1Q.eRRtfuCGOypPw1BaGhuRXeLEN/.YZDAAHZ.9J1/e', '2026-04-19 08:06:53', '2026-04-19'),
(18, 'Rey John Aguilar', 'rey@gmail.com', 'rey@gmail.com', '$2y$10$ftQKrevhdaS9YrdntFefVemsndDovFOjie2XtKbHSf2WVKLQsSGAK', '2026-04-19 08:16:22', '2026-04-19'),
(19, 'jhajka', 'aoiaoia\\', 'jhkhjk@gmail.com', '$2y$10$QwvxzyEw6mFaUVsiLy3J1eCmmZjPhu1y7d7ZwSXlBbIc.ftFezfk.', '2026-04-19 08:17:01', '2026-05-03'),
(20, 'hello', 'testing', 'hello@gmail.com', '$2y$10$4AyGdZKwOnSTbTOcruEwjOhkDmSWxZhjXWfvAMaEp4XchaqQQvOUS', '2026-05-03 04:06:54', '2026-05-03');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `campus`
--
ALTER TABLE `campus`
  ADD PRIMARY KEY (`campusID`),
  ADD UNIQUE KEY `uq_campus_campusName` (`campusName`);

--
-- Indexes for table `course`
--
ALTER TABLE `course`
  ADD PRIMARY KEY (`courseID`),
  ADD UNIQUE KEY `uq_course_courseName` (`courseName`);

--
-- Indexes for table `enrollment`
--
ALTER TABLE `enrollment`
  ADD PRIMARY KEY (`enrollmentID`),
  ADD UNIQUE KEY `uq_enrollment_enrollmentNo` (`enrollmentNo`);

--
-- Indexes for table `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`roleID`),
  ADD UNIQUE KEY `uq_role_roleName` (`roleName`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`studentID`),
  ADD UNIQUE KEY `uq_students_studentNo` (`studentNo`),
  ADD UNIQUE KEY `uq_students_email` (`email`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`userID`),
  ADD UNIQUE KEY `uq_users_username` (`username`),
  ADD UNIQUE KEY `uq_users_email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `campus`
--
ALTER TABLE `campus`
  MODIFY `campusID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `course`
--
ALTER TABLE `course`
  MODIFY `courseID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `enrollment`
--
ALTER TABLE `enrollment`
  MODIFY `enrollmentID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `role`
--
ALTER TABLE `role`
  MODIFY `roleID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `studentID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `userID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
