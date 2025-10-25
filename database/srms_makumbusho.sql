

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";



DROP TABLE IF EXISTS `tbl_announcements`;
CREATE TABLE IF NOT EXISTS `tbl_announcements` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(90) COLLATE utf8mb4_general_ci NOT NULL,
  `announcement` longtext COLLATE utf8mb4_general_ci NOT NULL,
  `create_date` datetime NOT NULL,
  `level` int NOT NULL COMMENT '0 = Teachers, 1 = Student, 2 = Both',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



DROP TABLE IF EXISTS `tbl_classes`;
CREATE TABLE IF NOT EXISTS `tbl_classes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(90) COLLATE utf8mb4_general_ci NOT NULL,
  `registration_date` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_classes`
--

INSERT INTO `tbl_classes` (`id`, `name`, `registration_date`) VALUES
(3, 'Form One 2024', '2024-03-18 12:41:05'),
(4, 'Form Two 2024', '2024-03-18 12:41:20'),
(5, 'Form Three (Science)  2024', '2024-03-18 12:42:31'),
(6, 'Form Three (Arts)  2024', '2024-03-18 12:42:41'),
(7, 'Form Four (Science)  2024', '2024-03-18 12:42:53'),
(8, 'Form four (Arts)  2024', '2024-03-18 12:43:09');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_division_system`
--

DROP TABLE IF EXISTS `tbl_division_system`;
CREATE TABLE IF NOT EXISTS `tbl_division_system` (
  `division` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `min` int NOT NULL,
  `max` int NOT NULL,
  `min_point` int NOT NULL,
  `max_point` int NOT NULL,
  `points` int NOT NULL,
  PRIMARY KEY (`division`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_division_system`
--

INSERT INTO `tbl_division_system` (`division`, `min`, `max`, `min_point`, `max_point`, `points`) VALUES
('0', 0, 29, 34, 35, 5),
('1', 75, 100, 7, 17, 1),
('2', 65, 74, 18, 21, 2),
('3', 45, 64, 22, 25, 3),
('4', 30, 44, 26, 33, 4);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_exam_results`
--

DROP TABLE IF EXISTS `tbl_exam_results`;
CREATE TABLE IF NOT EXISTS `tbl_exam_results` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `class` int NOT NULL,
  `subject_combination` int NOT NULL,
  `term` int NOT NULL,
  `score` double NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `student` (`student`),
  KEY `class` (`class`),
  KEY `subject_combination` (`subject_combination`),
  KEY `term` (`term`)
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_exam_results`
--

INSERT INTO `tbl_exam_results` (`id`, `student`, `class`, `subject_combination`, `term`, `score`) VALUES
(5, 'RG001', 3, 1, 1, 78)

-- --------------------------------------------------------

--
-- Table structure for table `tbl_grade_system`
--

DROP TABLE IF EXISTS `tbl_grade_system`;
CREATE TABLE IF NOT EXISTS `tbl_grade_system` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `min` double NOT NULL,
  `max` double NOT NULL,
  `remark` varchar(90) COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_grade_system`
--

INSERT INTO `tbl_grade_system` (`id`, `name`, `min`, `max`, `remark`) VALUES
(1, 'A', 75, 100, 'Excellent'),
(2, 'B', 65, 74, 'Very Good'),
(3, 'C', 45, 64, 'Good'),
(4, 'D', 30, 44, 'Satisfactory'),
(5, 'F', 0, 29, 'Fail');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_login_sessions`
--

DROP TABLE IF EXISTS `tbl_login_sessions`;
CREATE TABLE IF NOT EXISTS `tbl_login_sessions` (
  `session_key` varchar(90) COLLATE utf8mb4_general_ci NOT NULL,
  `staff` int DEFAULT NULL,
  `student` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ip_address` varchar(90) COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `staff` (`staff`),
  KEY `student` (`student`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_login_sessions`
--

INSERT INTO `tbl_login_sessions` (`session_key`, `staff`, `student`, `ip_address`) VALUES
('F0CR75URR0OZR8P5OVWR', NULL, 'RG001', '127.0.0.1');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_school`
--

DROP TABLE IF EXISTS `tbl_school`;
CREATE TABLE IF NOT EXISTS `tbl_school` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `logo` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `result_system` int NOT NULL COMMENT '0 = Average, 1 = Division',
  `allow_results` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_school`
--

INSERT INTO `tbl_school` (`id`, `name`, `logo`, `result_system`, `allow_results`) VALUES
(1, 'MAKUMBUSHO SECONDARY SCHOOL', 'school_logo1711003619.png', 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_smtp`
--

DROP TABLE IF EXISTS `tbl_smtp`;
CREATE TABLE IF NOT EXISTS `tbl_smtp` (
  `id` int NOT NULL AUTO_INCREMENT,
  `server` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `port` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `encryption` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `status` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_smtp`
--

INSERT INTO `tbl_smtp` (`id`, `server`, `username`, `password`, `port`, `encryption`, `status`) VALUES
(1, 'smtp server here', 'smtp username here', 'smtp password here', '587', 'tls', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_staff`
--

DROP TABLE IF EXISTS `tbl_staff`;
CREATE TABLE IF NOT EXISTS `tbl_staff` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fname` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `lname` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `gender` varchar(6) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(90) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(90) COLLATE utf8mb4_general_ci NOT NULL,
  `level` int NOT NULL COMMENT '0 = Admin, 1 = Academic, 2 = Teacher',
  `status` int NOT NULL DEFAULT '1' COMMENT '0 = Blocked, 1 = Active',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_staff`
--

INSERT INTO `tbl_staff` (`id`, `fname`, `lname`, `gender`, `email`, `password`, `level`, `status`) VALUES
(1, 'Bwire', 'Mashauri', 'Male', 'bmashauri704@gmail.com', '$2y$10$l8XYJDrBHTyeZkpupiRhwey6jJihzku0bYXiVtBM5kDRz3sZvSpgC', 0, 1),


--
-- Table structure for table `tbl_students`
--

DROP TABLE IF EXISTS `tbl_students`;
CREATE TABLE IF NOT EXISTS `tbl_students` (
  `id` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `fname` varchar(70) COLLATE utf8mb4_general_ci NOT NULL,
  `mname` varchar(70) COLLATE utf8mb4_general_ci NOT NULL,
  `lname` varchar(70) COLLATE utf8mb4_general_ci NOT NULL,
  `gender` varchar(7) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(90) COLLATE utf8mb4_general_ci NOT NULL,
  `class` int NOT NULL,
  `password` varchar(90) COLLATE utf8mb4_general_ci NOT NULL,
  `level` int NOT NULL DEFAULT '3' COMMENT '3 = student',
  `display_image` varchar(50) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Blank',
  `status` int NOT NULL DEFAULT '1' COMMENT '0 = Disabled, 1 = Enabled',
  PRIMARY KEY (`id`),
  KEY `class` (`class`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_students`
--

INSERT INTO `tbl_students` (`id`, `fname`, `mname`, `lname`, `gender`, `email`, `class`, `password`, `level`, `display_image`, `status`) VALUES
('RG001', 'OSWARD', 'JORAM', 'SEBATWALE', 'Male', 'oswardj@srms.test', 3, '$2y$10$XIE1yTXiRYWKrW7.e.OjGeYy.B9guq/sLh9rqu47YO1/QR1ZX93VW', 3, 'avator_1710936891.jpg', 1),


--
-- Table structure for table `tbl_subjects`
--

DROP TABLE IF EXISTS `tbl_subjects`;
CREATE TABLE IF NOT EXISTS `tbl_subjects` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(90) COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_subjects`
--

INSERT INTO `tbl_subjects` (`id`, `name`) VALUES
(3, 'Mathematics'),
(4, 'English'),
(5, 'Tamil'),
(6, 'Geography'),
(7, 'History'),
(8, 'Civics'),
(9, 'Sinhala'),
(10, 'P.T'),
(11, 'P.T.S'),
(12, 'Religion'),
(15, 'IT');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_subject_combinations`
--

DROP TABLE IF EXISTS `tbl_subject_combinations`;
CREATE TABLE IF NOT EXISTS `tbl_subject_combinations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `class` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `subject` int NOT NULL,
  `teacher` int NOT NULL,
  `reg_date` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `class` (`class`),
  KEY `teacher` (`teacher`),
  KEY `subject` (`subject`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_subject_combinations`
--

INSERT INTO `tbl_subject_combinations` (`id`, `class`, `subject`, `teacher`, `reg_date`) VALUES
(1, 'a:2:{i:0;s:1:\"3\";i:1;s:1:\"4\";}', 9, 3, '2024-03-18 13:45:03'),
(2, 'a:2:{i:0;s:1:\"3\";i:1;s:1:\"4\";}', 11, 4, '2024-03-18 14:01:12'),
(3, 'a:2:{i:0;s:1:\"3\";i:1;s:1:\"4\";}', 8, 5, '2024-03-18 14:01:28'),
(4, 'a:2:{i:0;s:1:\"3\";i:1;s:1:\"4\";}', 4, 6, '2024-03-18 14:02:09'),
(5, 'a:2:{i:0;s:1:\"3\";i:1;s:1:\"4\";}', 6, 7, '2024-03-18 14:02:29'),
(6, 'a:2:{i:0;s:1:\"3\";i:1;s:1:\"4\";}', 5, 13, '2024-03-18 14:03:00'),
(7, 'a:2:{i:0;s:1:\"3\";i:1;s:1:\"4\";}', 3, 9, '2024-03-18 14:03:15'),
(8, 'a:2:{i:0;s:1:\"3\";i:1;s:1:\"4\";}', 10, 11, '2024-03-18 14:03:47'),
(9, 'a:2:{i:0;s:1:\"3\";i:1;s:1:\"4\";}', 7, 16, '2024-03-18 14:04:12'),
(10, 'a:4:{i:0;s:1:\"5\";i:1;s:1:\"6\";i:2;s:1:\"7\";i:3;s:1:\"8\";}', 9, 3, '2024-03-18 14:06:29'),
(11, 'a:2:{i:0;s:1:\"5\";i:1;s:1:\"7\";}', 11, 20, '2024-03-18 14:07:07'),
(12, 'a:4:{i:0;s:1:\"5\";i:1;s:1:\"6\";i:2;s:1:\"7\";i:3;s:1:\"8\";}', 8, 17, '2024-03-18 14:07:31'),
(13, 'a:4:{i:0;s:1:\"5\";i:1;s:1:\"6\";i:2;s:1:\"7\";i:3;s:1:\"8\";}', 4, 13, '2024-03-18 14:07:57'),
(14, 'a:4:{i:0;s:1:\"5\";i:1;s:1:\"6\";i:2;s:1:\"7\";i:3;s:1:\"8\";}', 6, 7, '2024-03-18 14:08:22'),
(15, 'a:4:{i:0;s:1:\"5\";i:1;s:1:\"6\";i:2;s:1:\"7\";i:3;s:1:\"8\";}', 7, 5, '2024-03-18 14:09:03'),
(16, 'a:4:{i:0;s:1:\"5\";i:1;s:1:\"6\";i:2;s:1:\"7\";i:3;s:1:\"8\";}', 5, 21, '2024-03-18 14:10:00'),
(17, 'a:2:{i:0;s:1:\"6\";i:1;s:1:\"8\";}', 12, 6, '2024-03-18 14:10:40'),
(18, 'a:4:{i:0;s:1:\"5\";i:1;s:1:\"6\";i:2;s:1:\"7\";i:3;s:1:\"8\";}', 3, 10, '2024-03-18 14:11:01');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_terms`
--

DROP TABLE IF EXISTS `tbl_terms`;
CREATE TABLE IF NOT EXISTS `tbl_terms` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(90) COLLATE utf8mb4_general_ci NOT NULL,
  `status` int NOT NULL DEFAULT '1' COMMENT '	0 = Disabled , 1 = Enabled',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_terms`
--

INSERT INTO `tbl_terms` (`id`, `name`, `status`) VALUES
(1, 'Midterm March 2024', 1),
(2, 'Terminal June 2024', 1),
(3, 'Midterm September 2024', 1),
(4, 'Annual November 2024', 1);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tbl_exam_results`
--
ALTER TABLE `tbl_exam_results`
  ADD CONSTRAINT `tbl_exam_results_ibfk_1` FOREIGN KEY (`student`) REFERENCES `tbl_students` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tbl_exam_results_ibfk_2` FOREIGN KEY (`class`) REFERENCES `tbl_classes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tbl_exam_results_ibfk_3` FOREIGN KEY (`subject_combination`) REFERENCES `tbl_subject_combinations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tbl_exam_results_ibfk_4` FOREIGN KEY (`term`) REFERENCES `tbl_terms` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tbl_login_sessions`
--
ALTER TABLE `tbl_login_sessions`
  ADD CONSTRAINT `tbl_login_sessions_ibfk_1` FOREIGN KEY (`staff`) REFERENCES `tbl_staff` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tbl_login_sessions_ibfk_2` FOREIGN KEY (`student`) REFERENCES `tbl_students` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tbl_students`
--
ALTER TABLE `tbl_students`
  ADD CONSTRAINT `tbl_students_ibfk_1` FOREIGN KEY (`class`) REFERENCES `tbl_classes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tbl_subject_combinations`
--
ALTER TABLE `tbl_subject_combinations`
  ADD CONSTRAINT `tbl_subject_combinations_ibfk_2` FOREIGN KEY (`subject`) REFERENCES `tbl_subjects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tbl_subject_combinations_ibfk_3` FOREIGN KEY (`teacher`) REFERENCES `tbl_staff` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;
