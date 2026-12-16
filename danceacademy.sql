-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 26, 2025 at 02:38 PM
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
-- Database: `danceacademy`
--

-- --------------------------------------------------------

--
-- Table structure for table `contact_requests`
--

CREATE TABLE `contact_requests` (
  `id` int(200) NOT NULL,
  `name` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `request` text NOT NULL,
  `submitted_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_requests`
--

INSERT INTO `contact_requests` (`id`, `name`, `email`, `request`, `submitted_at`) VALUES
(1, 'Hitha', 'student2@gmail.com', 'Are online classes available?', '2025-06-07 20:26:25');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_dance_categories`
--

CREATE TABLE `tbl_dance_categories` (
  `category_id` int(200) NOT NULL,
  `category_name` varchar(200) NOT NULL,
  `category_image` varchar(200) NOT NULL,
  `tag_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_dance_categories`
--

INSERT INTO `tbl_dance_categories` (`category_id`, `category_name`, `category_image`, `tag_name`) VALUES
(1, 'Indian Classical Dance', 'categories/classical.jpg', 'Popular'),
(2, 'Folk ', 'categories/folk.jpg', 'Ancient'),
(3, 'Hip-hop', 'categories/pop-hip.jpg', 'Trending');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_dance_forms`
--

CREATE TABLE `tbl_dance_forms` (
  `dance_id` int(200) NOT NULL,
  `dance_name` varchar(200) NOT NULL,
  `category_id` int(200) NOT NULL,
  `price` int(200) NOT NULL,
  `dance_image` varchar(200) NOT NULL,
  `tag_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_dance_forms`
--

INSERT INTO `tbl_dance_forms` (`dance_id`, `dance_name`, `category_id`, `price`, `dance_image`, `tag_name`) VALUES
(1, 'Bharathanatyam', 1, 500, 'uploads/bharatha.jpg', ''),
(2, 'Hula', 2, 250, 'uploads/hula.jpg', ''),
(3, 'Lock Hip-hop', 3, 1000, 'uploads/lock-hip.jpg', '');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_enrollment`
--

CREATE TABLE `tbl_enrollment` (
  `id` int(100) NOT NULL,
  `student_name` varchar(100) NOT NULL,
  `user_id` int(100) NOT NULL,
  `category_id` int(100) NOT NULL,
  `dance_id` int(100) NOT NULL,
  `price` int(100) NOT NULL,
  `instructor_id` int(100) NOT NULL,
  `shift` varchar(100) NOT NULL,
  `payment_method` varchar(100) NOT NULL,
  `payment_status` varchar(100) NOT NULL,
  `address` text NOT NULL,
  `date_of_join` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_enrollment`
--

INSERT INTO `tbl_enrollment` (`id`, `student_name`, `user_id`, `category_id`, `dance_id`, `price`, `instructor_id`, `shift`, `payment_method`, `payment_status`, `address`, `date_of_join`) VALUES
(1, 'Student1', 4, 1, 1, 500, 1, 'morning', 'cash', 'pending', 'Koramangal, Bangalore', '2025-06-07');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_feedback`
--

CREATE TABLE `tbl_feedback` (
  `id` int(100) NOT NULL,
  `feedback` text NOT NULL,
  `user_id` int(100) NOT NULL,
  `user_role_id` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_feedback`
--

INSERT INTO `tbl_feedback` (`id`, `feedback`, `user_id`, `user_role_id`) VALUES
(1, 'Wonderful instructors, great experienced trainer!', 4, 3);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_instructors`
--

CREATE TABLE `tbl_instructors` (
  `instructor_id` int(200) NOT NULL,
  `user_id` int(200) NOT NULL,
  `instructor_name` varchar(200) NOT NULL,
  `age` int(200) NOT NULL,
  `gender` varchar(200) NOT NULL,
  `user_role_id` int(200) NOT NULL,
  `experience` int(200) NOT NULL,
  `dance_form` varchar(200) NOT NULL,
  `address` text NOT NULL,
  `instructor_image` varchar(200) NOT NULL,
  `doj` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_instructors`
--

INSERT INTO `tbl_instructors` (`instructor_id`, `user_id`, `instructor_name`, `age`, `gender`, `user_role_id`, `experience`, `dance_form`, `address`, `instructor_image`, `doj`) VALUES
(1, 2, 'Instructor1', 25, 'Female', 0, 5, 'Bharathanatyam', 'Bangalore', 'uploads/teach.jpg', '2025-06-07'),
(2, 3, 'Instructor2', 30, 'Male', 0, 10, 'Lock Hip-hop', 'Mangalore', 'uploads/teach2.jpg', '2025-06-07');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_instructor_dance_forms`
--

CREATE TABLE `tbl_instructor_dance_forms` (
  `id` int(200) NOT NULL,
  `instructor_role_id` int(200) NOT NULL,
  `dance_id` int(100) NOT NULL,
  `dance_name` varchar(200) NOT NULL,
  `user_id` int(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_students`
--

CREATE TABLE `tbl_students` (
  `student_id` int(200) NOT NULL,
  `user_id` int(200) NOT NULL,
  `student_name` varchar(200) NOT NULL,
  `age` int(200) NOT NULL,
  `gender` varchar(200) NOT NULL,
  `user_role_id` int(200) NOT NULL,
  `address` text NOT NULL,
  `student_image` varchar(200) NOT NULL,
  `doj` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_students`
--

INSERT INTO `tbl_students` (`student_id`, `user_id`, `student_name`, `age`, `gender`, `user_role_id`, `address`, `student_image`, `doj`) VALUES
(1, 4, 'Student1', 18, 'Female', 3, 'Nelamangala ,Bangalore', 'uploads/student_image2.jpg', '2025-06-07'),
(2, 5, 'Student2', 25, 'Female', 3, 'Hyderabad', 'uploads/teach1.jpg', '2025-06-07');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_users`
--

CREATE TABLE `tbl_users` (
  `user_id` int(200) NOT NULL,
  `username` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `password` varchar(200) NOT NULL,
  `mobile` varchar(200) NOT NULL,
  `user_role_id` int(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_users`
--

INSERT INTO `tbl_users` (`user_id`, `username`, `email`, `password`, `mobile`, `user_role_id`) VALUES
(1, 'Admin', 'admin@gmail.com', 'd033e22ae348aeb5660fc2140aec35850c4da997', '9019591824', 1),
(2, 'Instructor1', 'instructor1@gmail.com', '4a67db0ba98f14d11918581cd704818439b8eb5c', '9845988176', 2),
(3, 'Instructor2', 'instructor2@gmail.com', '15f833275fca057c1fe730b38303ad7e048e6075', '9880977089', 2),
(4, 'Student1', 'student1@gmail.com', '2439e0457579ab4fd962cbd80b9206aca794cc38', '9876543210', 3),
(5, 'Student2', 'student2@gmail.com', 'c241e7b7811ffbe3faba5b193717a46f9643eab1', '9087654321', 3);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `contact_requests`
--
ALTER TABLE `contact_requests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_dance_categories`
--
ALTER TABLE `tbl_dance_categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `tbl_dance_forms`
--
ALTER TABLE `tbl_dance_forms`
  ADD PRIMARY KEY (`dance_id`);

--
-- Indexes for table `tbl_enrollment`
--
ALTER TABLE `tbl_enrollment`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_instructors`
--
ALTER TABLE `tbl_instructors`
  ADD PRIMARY KEY (`instructor_id`);

--
-- Indexes for table `tbl_instructor_dance_forms`
--
ALTER TABLE `tbl_instructor_dance_forms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_students`
--
ALTER TABLE `tbl_students`
  ADD PRIMARY KEY (`student_id`);

--
-- Indexes for table `tbl_users`
--
ALTER TABLE `tbl_users`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `contact_requests`
--
ALTER TABLE `contact_requests`
  MODIFY `id` int(200) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_dance_categories`
--
ALTER TABLE `tbl_dance_categories`
  MODIFY `category_id` int(200) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_dance_forms`
--
ALTER TABLE `tbl_dance_forms`
  MODIFY `dance_id` int(200) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_enrollment`
--
ALTER TABLE `tbl_enrollment`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_instructors`
--
ALTER TABLE `tbl_instructors`
  MODIFY `instructor_id` int(200) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_instructor_dance_forms`
--
ALTER TABLE `tbl_instructor_dance_forms`
  MODIFY `id` int(200) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_students`
--
ALTER TABLE `tbl_students`
  MODIFY `student_id` int(200) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_users`
--
ALTER TABLE `tbl_users`
  MODIFY `user_id` int(200) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
