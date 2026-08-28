-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 09, 2026 at 06:39 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `student_discipline_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `assigned_staff`
--

CREATE TABLE `assigned_staff` (
  `d_assign_id` int(11) NOT NULL,
  `d_staff_id` varchar(50) NOT NULL,
  `d_role` varchar(100) NOT NULL,
  `d_assigned_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `d_phone_number` varchar(20) NOT NULL,
  `d_email` varchar(150) NOT NULL,
  `d_status` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `assigned_staff`
--

INSERT INTO `assigned_staff` (`d_assign_id`, `d_staff_id`, `d_role`, `d_assigned_at`, `d_phone_number`, `d_email`, `d_status`) VALUES
(1, '123456', 'Yearly Incharge', '2025-11-20 14:55:37', '08248289043', 'thanush205@gmail.com', 1),
(2, 'CSE001', 'Department Incharge', '2025-11-20 14:58:05', '082482890434', 'thanush205@gmail.com', 1);

-- --------------------------------------------------------

--
-- Table structure for table `deleted_discipline`
--

CREATE TABLE `deleted_discipline` (
  `deleted_id` bigint(20) UNSIGNED NOT NULL,
  `s_id` bigint(20) UNSIGNED NOT NULL,
  `sreg_no` varchar(255) NOT NULL,
  `s_name` varchar(255) NOT NULL,
  `year` varchar(4) NOT NULL,
  `batch` varchar(20) NOT NULL,
  `dept` varchar(255) NOT NULL,
  `entry_date` datetime NOT NULL,
  `entry_time` time DEFAULT NULL,
  `issue_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('Closed','Pending') DEFAULT 'Pending',
  `close_date` datetime DEFAULT NULL,
  `occurrence` bigint(20) DEFAULT NULL,
  `file_upload` varchar(255) DEFAULT NULL,
  `action_taken` varchar(255) DEFAULT NULL,
  `mentor` varchar(255) DEFAULT NULL,
  `advisor` varchar(255) DEFAULT NULL,
  `high_alert` tinyint(1) NOT NULL DEFAULT 0,
  `academic_year` varchar(15) DEFAULT NULL,
  `semester` int(11) DEFAULT NULL,
  `t_id` bigint(20) UNSIGNED DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `entered_by` varchar(100) DEFAULT NULL,
  `sem_status` tinyint(4) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `deleted_discipline`
--

INSERT INTO `deleted_discipline` (`deleted_id`, `s_id`, `sreg_no`, `s_name`, `year`, `batch`, `dept`, `entry_date`, `entry_time`, `issue_id`, `status`, `close_date`, `occurrence`, `file_upload`, `action_taken`, `mentor`, `advisor`, `high_alert`, `academic_year`, `semester`, `t_id`, `remarks`, `entered_by`, `sem_status`) VALUES
(1, 45, '927623BCS001', 'Aarav', 'III', '2023-2027', 'CSE', '2025-11-20 00:00:00', NULL, 95, 'Pending', NULL, 1, NULL, 'warned', 'Dr. Meena', NULL, 0, '2025-2026', 5, 1, 'Seen in cafe', 'Mr.S.Nandhakumar', 0),
(2, 0, '927623BCS001', 'Aarav', 'III', '2023-2027', 'CSE', '2025-11-20 00:00:00', NULL, 95, 'Pending', NULL, 1, NULL, 'warned', 'Dr. Meena', NULL, 0, '2025-2026', 5, 1, 'Seen in cafe', 'Mr.S.Nandhakumar', 0),
(3, 25, '927622BCS011', 'Ahan', 'IV', '2022-2026', 'CSE', '2025-11-20 00:00:00', NULL, 21, 'Closed', '2025-11-25 00:00:00', 1, 'discipline/normal_records/1764060088_IMG-20251025-WA0014.JPG', 'Allowed them to attend class with a warning.', 'Dr. Meena', NULL, 0, '2025-2026', 7, NULL, NULL, 'Mr.S.Nandhakumar', 0),
(4, 0, '927622BCS011', 'Ahan', 'IV', '2022-2026', 'CSE', '2025-11-20 00:00:00', NULL, 21, 'Closed', '2025-11-25 00:00:00', 1, 'discipline/normal_records/1764060088_IMG-20251025-WA0014.JPG', 'Allowed them to attend class with a warning.', 'Dr. Meena', NULL, 0, '2025-2026', 7, NULL, NULL, 'Mr.S.Nandhakumar', 0),
(5, 0, '927623BAM005', 'Sujith R', 'IV', '2023-2027', 'AIML', '2026-01-23 10:50:00', NULL, 17, 'Pending', NULL, 1, NULL, NULL, 'Dr. Latha', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0),
(6, 0, '927623BEC001', 'Gayathri M', 'IV', '2023-2027', 'ECE', '2026-01-23 07:36:21', NULL, 17, 'Pending', NULL, 1, NULL, NULL, 'Dr. Karthika', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0),
(7, 0, '927623BAM002', 'Preethi S', 'IV', '2023-2027', 'AIML', '2026-01-23 07:44:49', NULL, 22, 'Pending', NULL, 2, NULL, NULL, 'Dr. Latha', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0),
(8, 0, '927623BAM005', 'Sujith R', 'IV', '2023-2027', 'AIML', '2026-01-23 07:43:38', NULL, 17, 'Pending', NULL, 2, NULL, NULL, 'Dr. Latha', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0),
(9, 0, '927623BAM005', 'Sujith R', 'IV', '2023-2027', 'AIML', '2026-01-23 07:37:11', NULL, 17, 'Pending', NULL, 1, NULL, NULL, 'Dr. Latha', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0),
(10, 0, '927623BCS002', 'Priya', 'III', '2023-2027', 'CSE', '2026-01-22 08:57:02', NULL, 17, 'Pending', '2026-01-24 08:58:00', 1, NULL, 'zdfr', 'Dr. Meena', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0),
(11, 0, '927623BCS003', 'Rahul', 'III', '2023-2027', 'CSE', '2026-01-20 09:00:32', NULL, 17, 'Pending', '2026-01-24 11:14:27', 1, NULL, 'dvbdbdf', 'Dr. Meena', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0),
(12, 8, '927623BAD003', 'Nisha R', 'IV', '2023-2027', 'AIDS', '2026-01-24 12:36:22', NULL, 20, 'Pending', NULL, 5, NULL, NULL, 'Dr. Rajesh', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0),
(13, 0, '927623BAD003', 'Nisha R', 'IV', '2023-2027', 'AIDS', '2026-01-24 12:36:22', NULL, 20, 'Pending', NULL, 5, NULL, NULL, 'Dr. Rajesh', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0),
(14, 0, '927623BCS001', 'Aarav', '', '2023-2027', 'CSE', '2026-01-26 00:00:00', NULL, NULL, '', NULL, NULL, 'discipline/high_alerts/1769405427_1769328107275.jpg', 'jijbdd', 'Dr. Meena', 'Nityashree', 1, NULL, NULL, NULL, NULL, NULL, 0),
(15, 0, '927623CSE001', 'Sneha R', 'IV', '2021–2025', 'Computer Science', '2026-02-06 10:34:23', NULL, 19, 'Pending', NULL, 1, NULL, NULL, 'CSE002', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0),
(16, 0, '927623CSE001', 'Sneha R', 'IV', '2021–2025', 'CSE', '2026-02-06 13:39:18', NULL, 19, '', NULL, 1, NULL, NULL, 'Karthick', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0);

-- --------------------------------------------------------

--
-- Table structure for table `high_alert`
--

CREATE TABLE `high_alert` (
  `h_id` bigint(20) UNSIGNED NOT NULL,
  `sreg_no` varchar(255) NOT NULL,
  `enquiry_date` datetime DEFAULT NULL,
  `suspension_sdate` datetime DEFAULT NULL,
  `suspension_edate` datetime DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `s_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `high_alert`
--

INSERT INTO `high_alert` (`h_id`, `sreg_no`, `enquiry_date`, `suspension_sdate`, `suspension_edate`, `reason`, `s_id`) VALUES
(16, '927623BCS005', '2026-02-02 00:00:00', '2026-01-31 00:00:00', '2026-02-28 00:00:00', 'Ragging', 2);

-- --------------------------------------------------------

--
-- Table structure for table `issue_table`
--

CREATE TABLE `issue_table` (
  `i_id` bigint(20) UNSIGNED NOT NULL,
  `issue_name` varchar(255) NOT NULL,
  `i_status` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `issue_table`
--

INSERT INTO `issue_table` (`i_id`, `issue_name`, `i_status`) VALUES
(17, 'mobile usage', 1),
(18, 'Bunking', 0),
(19, 'Late Comer', 1),
(20, 'Improper Dress Code', 1),
(21, 'Beard Unshaven', 1),
(22, 'Student Conflict', 1),
(23, 'Student Misconduct', 1),
(91, 'highalert', 0),
(92, 'time based', 0),
(93, 'Others', 0),
(95, 'Timebased', 0),
(111, 'Unauthorized roaming', 1);

-- --------------------------------------------------------

--
-- Table structure for table `regular_discipline`
--

CREATE TABLE `regular_discipline` (
  `s_id` bigint(20) UNSIGNED NOT NULL,
  `sreg_no` varchar(255) NOT NULL,
  `s_name` varchar(255) NOT NULL,
  `year` varchar(4) NOT NULL,
  `batch` varchar(20) NOT NULL,
  `dept` varchar(255) NOT NULL,
  `entry_date` datetime NOT NULL,
  `entry_time` time DEFAULT NULL,
  `issue_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('Closed','Pending','locked','rejected') DEFAULT 'Pending',
  `previous_status` varchar(50) DEFAULT NULL,
  `requested_at` datetime DEFAULT NULL,
  `unlocked_at` datetime DEFAULT NULL,
  `feedback` text DEFAULT NULL,
  `close_date` datetime DEFAULT NULL,
  `occurrence` bigint(20) DEFAULT NULL,
  `file_upload` varchar(255) DEFAULT NULL,
  `action_taken` varchar(255) DEFAULT NULL,
  `mentor` varchar(255) DEFAULT NULL,
  `advisor` varchar(255) DEFAULT NULL,
  `high_alert` tinyint(1) NOT NULL DEFAULT 0,
  `academic_year` varchar(15) DEFAULT NULL,
  `semester` int(11) DEFAULT NULL,
  `t_id` bigint(20) UNSIGNED DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `entered_by` varchar(100) DEFAULT NULL,
  `sem_status` tinyint(1) NOT NULL DEFAULT 0,
  `rejection_feedback` text NOT NULL DEFAULT '' COMMENT 'discipline coordinator unlock rejection feedback stores here'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `regular_discipline`
--

INSERT INTO `regular_discipline` (`s_id`, `sreg_no`, `s_name`, `year`, `batch`, `dept`, `entry_date`, `entry_time`, `issue_id`, `status`, `previous_status`, `requested_at`, `unlocked_at`, `feedback`, `close_date`, `occurrence`, `file_upload`, `action_taken`, `mentor`, `advisor`, `high_alert`, `academic_year`, `semester`, `t_id`, `remarks`, `entered_by`, `sem_status`, `rejection_feedback`) VALUES
(2, '927623CSE002', 'Karthik R', 'IV', '2021-2025', 'CSE', '2026-02-06 13:42:54', '13:42:00', 17, 'locked', 'Pending', '2026-04-09 10:04:25', NULL, 'Student absent', NULL, 1, NULL, NULL, 'Gowtham', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(3, '927623CSE001', 'Sneha R', 'IV', '2021–2025', 'CSE', '2026-02-13 09:33:19', '09:32:00', 20, 'locked', 'Pending', '2026-04-02 10:38:16', NULL, 'academic holiday', '2026-04-02 10:33:40', 2, NULL, 'warned and action taken', 'Karthick', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(4, '927623CSE001', 'Sneha R', 'IV', '2021–2025', 'CSE', '2026-04-02 10:08:25', '10:08:00', 19, 'Pending', NULL, NULL, NULL, NULL, '2026-04-02 10:28:33', 3, NULL, 'warned with parents', 'Karthick', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(5, '927623CSE002', 'Karthik R', 'IV', '2021-2025', 'CSE', '2026-04-02 10:25:56', '10:24:00', 17, 'Pending', 'Locked', '2026-04-09 10:01:04', '2026-04-09 10:01:15', 'student leave for 3 days', '2026-04-09 10:02:09', 2, NULL, 'Warned not to do it again', 'Gowtham', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(6, '927623CSE001', 'Sneha R', 'IV', '2021–2025', 'CSE', '2026-03-26 10:31:08', '10:30:00', 19, 'Pending', 'Locked', '2026-04-02 10:32:40', '2026-04-02 10:45:48', 'academic holiday for 3 days', NULL, 4, NULL, NULL, 'Karthick', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(7, '927623CSE004', 'Vikram S', 'IV', '2021-2025', 'CSE', '2026-03-26 10:46:47', '10:46:00', 23, 'locked', 'Pending', '2026-04-02 10:47:14', NULL, 'academic holiday for 3 days', NULL, 1, NULL, NULL, 'Meera', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(8, '927623CSE001', 'Sneha R', 'III', '2023-2027', 'CSE', '2026-04-02 10:51:41', '10:51:00', 17, 'Pending', NULL, NULL, NULL, NULL, NULL, 5, NULL, NULL, 'Karthick', NULL, 0, '2025-2026', 6, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(9, '927624CSE003', 'Meena P', 'II', '2024-2028', 'CSE', '2026-04-02 11:36:49', '11:36:00', 17, 'Pending', NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, 'Gowtham', NULL, 0, '2025-2026', 4, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(10, '927624CSE003', 'Meena P', 'II', '2024-2028', 'CSE', '2026-04-02 11:59:51', '11:59:00', 19, 'Closed', 'Locked', '2026-04-09 10:00:40', '2026-04-09 10:01:20', 'leave for 1 week', '2026-04-09 10:02:45', 2, 'discipline/normal_records/1775709165_TIH-od.jpeg', 'warned with parents', 'Priya S', NULL, 0, '2025-2026', 4, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(11, '927624CSE003', 'Meena P', 'II', '2024-2028', 'CSE', '2026-04-01 12:00:26', '12:00:00', 20, 'Pending', 'Locked', '2026-04-09 10:03:16', '2026-04-09 10:04:43', 'leave for 2 weeks', '2026-04-09 10:05:15', 3, NULL, 'warned to come in proper dress code', 'Priya S', NULL, 0, '2025-2026', 4, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(12, '927624CSE003', 'Meena P', 'II', '2024-2028', 'CSE', '2026-04-01 14:18:29', '14:18:00', 20, 'Pending', NULL, NULL, NULL, NULL, NULL, 4, NULL, NULL, 'Priya S', NULL, 0, '2025-2026', 4, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(13, '927623CSE001', 'Sneha R', 'III', '2023-2027', 'CSE', '2026-03-31 14:19:07', '14:16:00', 17, 'Pending', NULL, NULL, NULL, NULL, NULL, 6, NULL, NULL, 'Priya S', NULL, 0, '2025-2026', 6, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(14, '927623CSE005', 'Pooja K', 'IV', '2021-2025', 'CSE', '2026-03-30 14:20:34', '14:19:00', 111, 'Pending', NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, 'Priya S', NULL, 0, '2025-2026', 8, 2, 'roaming  during class hours', 'Mr.S.Nandhakumar', 0, ''),
(15, '927624CSE003', 'Meena P', 'II', '2024-2028', 'CSE', '2026-03-30 14:22:19', '14:22:00', 17, 'Pending', NULL, NULL, NULL, NULL, NULL, 5, NULL, NULL, 'Priya S', NULL, 0, '2025-2026', 4, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(16, '927623CSE004', 'Vikram S', 'IV', '2021-2025', 'CSE', '2026-03-28 14:22:47', '14:26:00', 21, 'Pending', NULL, NULL, NULL, NULL, NULL, 2, NULL, NULL, 'Kalaiarasan', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(17, '927624CSE003', 'Meena P', 'II', '2024-2028', 'CSE', '2026-03-30 14:24:24', '14:23:00', 19, 'Pending', NULL, NULL, NULL, NULL, NULL, 6, NULL, NULL, 'Priya S', NULL, 0, '2025-2026', 4, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(18, '927624CSE003', 'Meena P', 'II', '2024-2028', 'CSE', '2026-03-27 14:24:42', '14:24:00', 19, 'Pending', NULL, NULL, NULL, NULL, NULL, 7, NULL, NULL, 'Priya S', NULL, 0, '2025-2026', 4, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(19, '927623CSE004', 'Vikram S', 'IV', '2021-2025', 'CSE', '2026-03-27 14:26:38', '14:26:00', 17, 'Pending', NULL, NULL, NULL, NULL, NULL, 3, NULL, NULL, 'Kalaiarasan', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(20, '927623CSE005', 'Pooja K', 'IV', '2021-2025', 'CSE', '2026-03-26 14:27:28', '14:27:00', 111, 'Pending', NULL, NULL, NULL, NULL, NULL, 2, NULL, NULL, 'Priya S', NULL, 0, '2025-2026', 8, 3, 'roaming during class hours', 'Mr.S.Nandhakumar', 0, ''),
(21, '927623CSE004', 'Vikram S', 'IV', '2021-2025', 'CSE', '2026-04-02 16:57:43', '16:55:00', 21, 'Pending', NULL, NULL, NULL, NULL, NULL, 4, NULL, NULL, 'Kalaiarasan', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(22, '927623CSE002', 'Karthik R', 'IV', '2021-2025', 'CSE', '2026-03-24 16:59:22', '16:59:00', 17, 'Pending', NULL, NULL, NULL, NULL, NULL, 3, NULL, NULL, 'Kalaiarasan', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(23, '927623CSE002', 'Karthik R', 'IV', '2021-2025', 'CSE', '2026-04-08 09:51:31', '09:50:00', 17, 'Pending', NULL, NULL, NULL, NULL, NULL, 4, NULL, NULL, 'Kalaiarasan', NULL, 0, '2025-2026', 8, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(24, '927623CSE003', 'Prabha K', 'III', '2023-2027', 'CSE', '2026-04-08 09:59:08', '09:54:00', 17, 'Pending', NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, 'CSE003', NULL, 0, '2025-2026', 6, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(25, '927623CSE003', 'Prabha K', 'III', '2023-2027', 'CSE', '2026-04-04 15:17:50', '15:17:00', 19, 'Pending', NULL, NULL, NULL, NULL, NULL, 2, NULL, NULL, 'CSE003', NULL, 0, '2025-2026', 6, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(26, '927623CSE003', 'Prabha K', 'III', '2023-2027', 'CSE', '2026-04-04 15:20:29', '15:18:00', 23, 'Pending', NULL, NULL, NULL, NULL, NULL, 3, NULL, NULL, 'CSE003', NULL, 0, '2025-2026', 6, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(27, '927623CSE003', 'Prabha K', 'III', '2023-2027', 'CSE', '2026-04-03 15:23:32', '15:23:00', 22, 'Pending', NULL, NULL, NULL, NULL, NULL, 4, NULL, NULL, 'CSE003', NULL, 0, '2025-2026', 6, NULL, NULL, 'Mr.S.Nandhakumar', 0, ''),
(28, '927623CSE003', 'Prabha K', 'III', '2023-2027', 'CSE', '2026-04-06 15:24:31', '15:24:00', 22, 'Pending', NULL, NULL, NULL, NULL, NULL, 5, NULL, NULL, 'CSE003', NULL, 0, '2025-2026', 6, NULL, NULL, 'Mr.S.Nandhakumar', 0, '');

--
-- Triggers `regular_discipline`
--
DELIMITER $$
CREATE TRIGGER `tigger_set_year_before_update` BEFORE UPDATE ON `regular_discipline` FOR EACH ROW BEGIN
    SET NEW.year = CASE
        WHEN NEW.batch = '2022-2026' THEN 'IV'
        WHEN NEW.batch = '2023-2027' THEN 'III'
        WHEN NEW.batch = '2024-2028' THEN 'II'
        WHEN NEW.batch = '2025-2029' THEN 'I'
        ELSE NEW.year
    END;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_move_to_deleted` BEFORE DELETE ON `regular_discipline` FOR EACH ROW BEGIN
    INSERT INTO deleted_discipline
    (
        sreg_no, s_name, year, batch, dept, entry_date,
        issue_id, status, close_date, occurrence, file_upload,
        action_taken, mentor, advisor, high_alert, academic_year,
        semester, t_id, remarks, entered_by
    )
    VALUES
    (
        OLD.sreg_no, OLD.s_name, OLD.year, OLD.batch, OLD.dept, OLD.entry_date,
        OLD.issue_id, OLD.status, OLD.close_date, OLD.occurrence, OLD.file_upload,
        OLD.action_taken, OLD.mentor, OLD.advisor, OLD.high_alert, OLD.academic_year,
        OLD.semester, OLD.t_id, OLD.remarks, OLD.entered_by
    );
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trig_set_year_before_update` BEFORE UPDATE ON `regular_discipline` FOR EACH ROW BEGIN
    SET NEW.year = CASE
        WHEN NEW.batch = '2022-2026' THEN 'IV'
        WHEN NEW.batch = '2023-2027' THEN 'III'
        WHEN NEW.batch = '2024-2028' THEN 'II'
        WHEN NEW.batch = '2025-2029' THEN 'I'
        ELSE NEW.year
    END;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trigger_set_year_before_update` BEFORE UPDATE ON `regular_discipline` FOR EACH ROW BEGIN
    SET NEW.year = CASE
        WHEN NEW.batch = '2022-2026' THEN 'IV'
        WHEN NEW.batch = '2023-2027' THEN 'III'
        WHEN NEW.batch = '2024-2028' THEN 'II'
        WHEN NEW.batch = '2025-2029' THEN 'I'
        ELSE NEW.year
    END;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `facbefore` int(11) NOT NULL,
  `fac_id` varchar(50) NOT NULL,
  `fac_name` varchar(100) NOT NULL,
  `department` varchar(100) NOT NULL,
  `status` tinyint(1) DEFAULT 1,
  `designation` varchar(100) NOT NULL,
  `role` varchar(50) NOT NULL,
  `pass` varchar(255) NOT NULL,
  `additional_role` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `email` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`facbefore`, `fac_id`, `fac_name`, `department`, `status`, `designation`, `role`, `pass`, `additional_role`, `created_at`, `email`) VALUES
(1, '123456', 'Nandhakumar', 'DD', 1, 'Assistant Professor', 'staff', '123456', 'Discipline Coordinator', '2025-11-20 12:43:41', NULL),
(2, 'CSE001', 'Kalaiarasan', 'CSE', 1, 'Assistant Professor', 'staff', 'CSE001', 'Staff', '2025-11-20 14:54:12', NULL),
(8, 'BIT001', 'Arunagirinathan K', 'Information Technology', 1, 'Assistant Professor', 'staff', 'BIT001', 'Staff', '2026-02-06 03:33:41', 'arun.k@college.edu'),
(9, 'CSE002', 'Priya S', 'Computer Science', 1, 'Associate Professor', 'staff', 'CSE0002', 'Department Incharge', '2026-02-06 03:33:41', 'priya.s@college.edu'),
(10, 'ECE001', 'Ramesh M', 'Electronics and Communication', 1, 'Professor', 'staff', 'ECE001', 'Staff', '2026-02-06 03:33:41', 'ramesh.m@college.edu'),
(11, 'MEC001', 'Kavitha R', 'Mechanical Engineering', 1, 'Assistant Professor', 'staff', 'MEC001', 'Staff', '2026-02-06 03:33:41', 'kavitha.r@college.edu'),
(12, 'CIV001', 'Suresh P', 'Civil Engineering', 1, 'Associate Professor', 'staff', 'CIV001', 'Staff', '2026-02-06 03:33:41', 'suresh.p@college.edu'),
(13, 'BIT002', 'Ajay Kumar', 'Information Technology', 1, '', '', '', NULL, '2026-02-07 23:21:37', NULL),
(14, 'CSE003', 'Sneha R', 'Computer Science', 1, '', '', '', NULL, '2026-02-07 23:21:37', NULL),
(15, 'ECE002', 'Vignesh M', 'Electronics', 1, '', '', '', NULL, '2026-02-07 23:21:37', NULL),
(16, 'MEC002', 'Divya K', 'Mechanical Engineering', 1, '', '', '', NULL, '2026-02-07 23:21:37', NULL),
(17, 'CIV002', 'Rahul S', 'Civil Engineering', 1, '', '', '', NULL, '2026-02-07 23:21:37', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `uid` int(11) NOT NULL,
  `sid` varchar(100) NOT NULL,
  `sname` varchar(100) NOT NULL,
  `batch` varchar(20) NOT NULL,
  `dept` varchar(100) NOT NULL,
  `section` varchar(20) DEFAULT NULL,
  `mentor` varchar(100) DEFAULT NULL,
  `status` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`uid`, `sid`, `sname`, `batch`, `dept`, `section`, `mentor`, `status`) VALUES
(1, '927623BIT001', 'Ajay Kumar', '2021–2025', 'IT', 'A', 'BIT001', 0),
(2, '927623CSE001', 'Sneha R', '2023-2027', 'CSE', 'B', 'CSE002', 0),
(3, '927624ECE001', 'Vignesh M', '2024-2028', 'ECE', 'A', 'ECE001', 0),
(4, '927623MEC001', 'Divya K', '2022–2026', 'Mechanical', 'C', 'MEC001', 0),
(5, '927623CIV001', 'Rahul S', '2021–2025', 'Civil', 'A', 'CIV001', 0),
(48, '927623BIT002', 'Arun K', '2021-2025', 'IT', 'B', 'BIT001', 0),
(49, '927623BIT003', 'Priya S', '2021-2025', 'IT', 'C', 'BIT002', 0),
(50, '927623CSE002', 'Karthik R', '2021-2025', 'CSE', 'A', 'CSE001', 0),
(51, '927624CSE003', 'Meena P', '2024-2028', 'CSE', 'C', 'CSE002', 0),
(52, '927623ECE002', 'Suresh M', '2020-2024', 'ECE', 'B', 'ECE001', 0),
(53, '927623ECE003', 'Nandhini R', '2020-2024', 'ECE', 'C', 'ECE002', 0),
(54, '927623MEC002', 'Ravi K', '2022-2026', 'Mechanical', 'A', 'MEC001', 0),
(55, '927623MEC003', 'Anitha S', '2022-2026', 'Mechanical', 'B', 'MEC002', 0),
(56, '927623CIV002', 'Bala M', '2021-2025', 'Civil', 'B', 'CIV001', 0),
(57, '927623CIV003', 'Kavya R', '2021-2025', 'Civil', 'C', 'CIV002', 0),
(58, '927623BIT004', 'Sanjay T', '2021-2025', 'IT', 'A', 'BIT002', 0),
(59, '927623BIT005', 'Divya L', '2021-2025', 'IT', 'B', 'BIT001', 0),
(60, '927623CSE004', 'Vikram S', '2021-2025', 'CSE', 'B', 'CSE001', 0),
(61, '927623CSE005', 'Pooja K', '2021-2025', 'CSE', 'A', 'CSE002', 0),
(62, '927623ECE004', 'Harish G', '2020-2024', 'ECE', 'A', 'ECE001', 0),
(63, '927623ECE005', 'Deepa S', '2020-2024', 'ECE', 'B', 'ECE002', 0),
(64, '927623MEC004', 'Manoj R', '2022-2026', 'Mechanical', 'C', 'MEC001', 0),
(65, '927623MEC005', 'Keerthi P', '2022-2026', 'Mechanical', 'A', 'MEC002', 0),
(66, '927623CIV004', 'Ramesh K', '2021-2025', 'Civil', 'A', 'CIV001', 0),
(67, '927623CIV005', 'Sandhya M', '2021-2025', 'Civil', 'B', 'CIV002', 0),
(68, '927623BIT006', 'Ajith R', '2021-2025', 'IT', 'C', 'BIT001', 0),
(69, '927623BIT007', 'Swathi V', '2021-2025', 'IT', 'A', 'BIT002', 0),
(70, '927623CSE006', 'Kishore M', '2021-2025', 'CSE', 'C', 'CSE001', 0),
(71, '927623CSE007', 'Revathi S', '2021-2025', 'CSE', 'B', 'CSE002', 0),
(72, '927623ECE006', 'Vasanth K', '2020-2024', 'ECE', 'C', 'ECE001', 0),
(73, '927623ECE007', 'Priyanka R', '2020-2024', 'ECE', 'A', 'ECE002', 0),
(74, '927623MEC006', 'Naveen S', '2022-2026', 'Mechanical', 'B', 'MEC001', 0),
(75, '927623MEC007', 'Sharmila T', '2022-2026', 'Mechanical', 'C', 'MEC002', 0),
(76, '927623CIV006', 'Arthi P', '2021-2025', 'Civil', 'C', 'CIV001', 0),
(77, '927623CIV007', 'Gokul S', '2021-2025', 'Civil', 'A', 'CIV002', 0),
(78, '927623BIT008', 'Sathish M', '2021-2025', 'IT', 'B', 'BIT001', 0),
(79, '927623BIT009', 'Nisha K', '2021-2025', 'IT', 'C', 'BIT002', 0),
(80, '927623CSE008', 'Pradeep R', '2021-2025', 'CSE', 'A', 'CSE001', 0),
(81, '927623CSE009', 'Anu S', '2021-2025', 'CSE', 'C', 'CSE002', 0),
(82, '927623ECE008', 'Aravind P', '2020-2024', 'ECE', 'B', 'ECE001', 0),
(83, '927623ECE009', 'Lakshmi R', '2020-2024', 'ECE', 'C', 'ECE002', 0),
(84, '927623MEC008', 'Surya K', '2022-2026', 'Mechanical', 'A', 'MEC001', 0),
(85, '927623MEC009', 'Kavitha M', '2022-2026', 'Mechanical', 'B', 'MEC002', 0),
(86, '927623CIV008', 'Suresh R', '2021-2025', 'Civil', 'B', 'CIV001', 0),
(87, '927623CIV009', 'Megha S', '2021-2025', 'Civil', 'C', 'CIV002', 0),
(88, '927623BIT010', 'Vignesh R', '2021-2025', 'IT', 'A', 'BIT001', 0),
(89, '927623CSE010', 'Sneha K', '2021-2025', 'CSE', 'B', 'CSE002', 0),
(90, '927623CSE003', 'Prabha K', '2023-2027', 'CSE', 'A', 'CSE003', 0);

-- --------------------------------------------------------

--
-- Table structure for table `timing_table`
--

CREATE TABLE `timing_table` (
  `t_id` bigint(20) UNSIGNED NOT NULL,
  `timing_name` varchar(255) NOT NULL,
  `t_status` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `timing_table`
--

INSERT INTO `timing_table` (`t_id`, `timing_name`, `t_status`) VALUES
(1, '09:00 AM - 09:20 AM', 1),
(2, '11:05 AM - 11:20 AM', 1),
(3, '02:00 PM - 02:20 PM', 1),
(4, '04:20 PM - 04:40 PM', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `assigned_staff`
--
ALTER TABLE `assigned_staff`
  ADD PRIMARY KEY (`d_assign_id`),
  ADD KEY `fk_assigned_staff_staff` (`d_staff_id`);

--
-- Indexes for table `deleted_discipline`
--
ALTER TABLE `deleted_discipline`
  ADD PRIMARY KEY (`deleted_id`);

--
-- Indexes for table `high_alert`
--
ALTER TABLE `high_alert`
  ADD PRIMARY KEY (`h_id`),
  ADD KEY `fk_highalert_regular` (`s_id`);

--
-- Indexes for table `issue_table`
--
ALTER TABLE `issue_table`
  ADD PRIMARY KEY (`i_id`),
  ADD UNIQUE KEY `issue_name` (`issue_name`);

--
-- Indexes for table `regular_discipline`
--
ALTER TABLE `regular_discipline`
  ADD PRIMARY KEY (`s_id`),
  ADD KEY `idx_sreg_no` (`sreg_no`),
  ADD KEY `idx_batch` (`batch`),
  ADD KEY `idx_issue_id` (`issue_id`),
  ADD KEY `idx_occurence` (`occurrence`),
  ADD KEY `idx_mentor` (`mentor`),
  ADD KEY `fk_timing_id` (`t_id`),
  ADD KEY `sem_status_idx` (`sem_status`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`facbefore`),
  ADD UNIQUE KEY `fac_id` (`fac_id`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`uid`),
  ADD KEY `idx_sid` (`sid`),
  ADD KEY `fk_student_mentor` (`mentor`);

--
-- Indexes for table `timing_table`
--
ALTER TABLE `timing_table`
  ADD PRIMARY KEY (`t_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `assigned_staff`
--
ALTER TABLE `assigned_staff`
  MODIFY `d_assign_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `deleted_discipline`
--
ALTER TABLE `deleted_discipline`
  MODIFY `deleted_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `high_alert`
--
ALTER TABLE `high_alert`
  MODIFY `h_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `issue_table`
--
ALTER TABLE `issue_table`
  MODIFY `i_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=112;

--
-- AUTO_INCREMENT for table `regular_discipline`
--
ALTER TABLE `regular_discipline`
  MODIFY `s_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `facbefore` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `student`
--
ALTER TABLE `student`
  MODIFY `uid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- AUTO_INCREMENT for table `timing_table`
--
ALTER TABLE `timing_table`
  MODIFY `t_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `student`
--
ALTER TABLE `student`
  ADD CONSTRAINT `fk_student_mentor` FOREIGN KEY (`mentor`) REFERENCES `staff` (`fac_id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
