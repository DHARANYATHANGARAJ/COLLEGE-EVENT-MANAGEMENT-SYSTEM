-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 10, 2025 at 12:18 PM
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
-- Database: `event_manage`
--

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `date` date NOT NULL,
  `time` time NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `location` varchar(150) NOT NULL,
  `created_by` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `title`, `date`, `time`, `image_url`, `location`, `created_by`) VALUES
(1, 'Hackaton', '2025-05-12', '12:20:00', 'https://i.pinimg.com/736x/6d/ca/fb/6dcafb8fcaf60c99b0f699e272725dac.jpg', 'RK-214 M.KUMARASAMY COLLEGE OF ENGINEERING KARUR', 2),
(2, 'workshop on AI', '2025-05-12', '09:30:00', 'https://i.pinimg.com/736x/27/bd/86/27bd86d665c89526762174a9f287fc9b.jpg', 'APJ-014 MKCE KARUR', 2),
(5, 'Tech fest', '2025-05-29', '09:28:00', 'https://i.pinimg.com/736x/fc/15/53/fc1553a862298705d356d491ed254be1.jpg', 'rk-314', 2);

-- --------------------------------------------------------

--
-- Table structure for table `hall_allocations`
--

CREATE TABLE `hall_allocations` (
  `id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `hall_name` varchar(100) NOT NULL,
  `allocated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `event_id` int(11) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `student_id`, `message`, `created_at`, `event_id`, `timestamp`) VALUES
(1, 0, 'the timing of the hackaton have been changed to 14:00', '2025-05-08 06:21:39', 1, '2025-05-08 06:21:39'),
(2, 0, 'the timing has been changed', '2025-05-08 06:24:58', 2, '2025-05-08 06:24:58'),
(3, 0, 'the timing has changed to 19:00', '2025-05-08 08:53:09', 2, '2025-05-08 08:53:09'),
(4, 0, 'hiii', '2025-05-08 13:25:12', 2, '2025-05-08 13:25:12'),
(5, 0, 'hiiii', '2025-05-08 16:54:29', 1, '2025-05-08 16:54:29');

-- --------------------------------------------------------

--
-- Table structure for table `registrations`
--

CREATE TABLE `registrations` (
  `id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `registration_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `name` varchar(255) DEFAULT NULL,
  `roll_number` varchar(50) DEFAULT NULL,
  `department` varchar(255) DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `team_member_name` varchar(255) DEFAULT NULL,
  `how_many_team_members` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `registrations`
--

INSERT INTO `registrations` (`id`, `event_id`, `student_id`, `registration_date`, `name`, `roll_number`, `department`, `phone_number`, `team_member_name`, `how_many_team_members`) VALUES
(1, 1, 1, '2025-05-03 14:57:50', NULL, NULL, NULL, NULL, NULL, NULL),
(2, 2, 1, '2025-05-05 13:31:30', NULL, NULL, NULL, NULL, NULL, NULL),
(4, 1, 4, '2025-05-08 05:14:50', NULL, NULL, NULL, NULL, NULL, NULL),
(5, 1, 5, '2025-05-08 05:33:56', NULL, NULL, NULL, NULL, NULL, NULL),
(6, 2, 5, '2025-05-08 06:23:16', NULL, NULL, NULL, NULL, NULL, NULL),
(7, 2, 6, '2025-05-08 08:52:31', NULL, NULL, NULL, NULL, NULL, NULL),
(8, 2, 7, '2025-05-08 13:24:37', NULL, NULL, NULL, NULL, NULL, NULL),
(11, 1, 5, '2025-05-08 18:24:32', 'ABHI YAMINI P', '927623BAM001', 'cse', '7200559153', 'abhi yazhini p', 2),
(12, 1, 5, '2025-05-08 18:24:50', 'ABHI YAMINI P', '927623BAM001', 'cse', '7200559153', 'abhi yazhini p', 2),
(13, 1, 5, '2025-05-08 18:26:34', 'ABHI YAMINI P', '927623BAM001', 'cse', '7200559153', 'abhi yazhini p', 2);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('student','faculty') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `created_at`) VALUES
(1, 'ABHI YAMINI P', 'yam@22', '$2y$10$ftkoYESzIidsMvavfQuQaucLGn9zhf7JYhsEU4TAPPqbRPFEJkVXy', 'student', '2025-05-03 14:53:40'),
(2, 'mini', 'min@22', '$2y$10$CeBUkRAeozZvv6SP1vfs8OUHG44AM25AyjtYgyOnDvkUApu2caaf2', 'faculty', '2025-05-03 14:54:32'),
(3, 'yamini', 'yam@02', '$2y$10$YPAlAnjRO9Nndfi17f0r2e4e0etuOYJywAcQOePD0kXCKQyB7ioaK', 'student', '2025-05-08 04:17:57'),
(4, 'abhi', 'abhi@22', '$2y$10$0nZNQ9JxaNcRpeRjt2kud.sRByibiB7IjlivPZ1dUq4WzpP1A/s1C', 'student', '2025-05-08 04:19:17'),
(5, 'yamini', 'yamini@22', '$2y$10$KGJOKKrLabnbzAfBmwkCneKiEzUWLrJXWr7Cq7/a/0qkDrnEdyCRm', 'student', '2025-05-08 05:32:08'),
(6, 'aruna', 'aruna@22', '$2y$10$Jgb92deIaEWjrspFbrGlRufYTi0jX6s3fVK4CGQyWdyw.f3TCWkt.', 'student', '2025-05-08 08:52:07'),
(7, 'yazhini', 'yazhini@22', '$2y$10$WslmoIVcBk1jJImIjnmDCeDzrJmoLJbX5Pc7uHDJOdTYqEQXz2CYS', 'student', '2025-05-08 13:24:09');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `hall_allocations`
--
ALTER TABLE `hall_allocations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_id` (`event_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `registrations`
--
ALTER TABLE `registrations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_id` (`event_id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `hall_allocations`
--
ALTER TABLE `hall_allocations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `registrations`
--
ALTER TABLE `registrations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `events_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hall_allocations`
--
ALTER TABLE `hall_allocations`
  ADD CONSTRAINT `hall_allocations_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `registrations`
--
ALTER TABLE `registrations`
  ADD CONSTRAINT `registrations_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `registrations_ibfk_2` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
