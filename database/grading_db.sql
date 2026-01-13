-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 07, 2025 at 06:32 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `grading_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `advisers`
--

CREATE TABLE `advisers` (
  `adviser_id` int(10) NOT NULL,
  `name` varchar(50) NOT NULL,
  `grade_id` varchar(5) NOT NULL,
  `section` varchar(20) NOT NULL,
  `program` varchar(5) NOT NULL,
  `school_year` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `ATT_ID` int(30) NOT NULL,
  `STUDENT_ID` int(30) NOT NULL,
  `SYI_ID` int(30) NOT NULL,
  `MONTH` varchar(15) NOT NULL,
  `DAYS_OF_CLASSES` int(5) NOT NULL,
  `DAYS_PRESENT` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`ATT_ID`, `STUDENT_ID`, `SYI_ID`, `MONTH`, `DAYS_OF_CLASSES`, `DAYS_PRESENT`) VALUES
(25, 2, 3, 'June', 0, 0),
(26, 2, 3, 'July', 0, 0),
(27, 2, 3, 'August', 0, 0),
(28, 2, 3, 'September', 0, 0),
(29, 2, 3, 'October', 0, 0),
(30, 2, 3, 'November', 0, 0),
(31, 2, 3, 'December', 0, 0),
(32, 2, 3, 'January', 0, 0),
(33, 2, 3, 'February', 0, 0),
(34, 2, 3, 'March', 0, 0),
(35, 2, 3, 'April', 0, 0),
(36, 2, 3, 'May', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `awss`
--

CREATE TABLE `awss` (
  `id` int(200) NOT NULL,
  `ff` int(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `data_b`
--

CREATE TABLE `data_b` (
  `db_id` int(10) NOT NULL,
  `db_name` varchar(50) NOT NULL,
  `date_added` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `data_base`
--

CREATE TABLE `data_base` (
  `db_id` int(10) NOT NULL,
  `dn_name` varchar(50) NOT NULL,
  `date_added` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `grade`
--

CREATE TABLE `grade` (
  `grade_id` int(10) NOT NULL,
  `grade` varchar(20) NOT NULL,
  `status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `grade`
--

INSERT INTO `grade` (`grade_id`, `grade`, `status`) VALUES
(1, '1CST(1 sem)', ''),
(2, '1CST(2 sem)', ''),
(3, '2CS(1 sem)', ''),
(4, '2CS(2 sem)', ''),
(5, '2CT(1 sem)', ''),
(6, '2CT(2 sem)', ''),
(7, '3CS(1 sem)', ''),
(8, '3CS(2 sem)', ''),
(9, '3CT(1 sem)', ''),
(10, '3CT(2 sem)', ''),
(11, '4CS(1 sem)', ''),
(12, '4CS(2 sem)', ''),
(13, '5CS(1 sem)', ''),
(14, '5CS(2 sem)', ''),
(15, '5CT(1 sem)', ''),
(16, '5CT(2 sem)', '');

-- --------------------------------------------------------

--
-- Table structure for table `grades_per_subject`
--

CREATE TABLE `grades_per_subject` (
  `ID` int(11) NOT NULL,
  `STUDENT_ID` int(30) NOT NULL,
  `YEAR` int(5) NOT NULL,
  `SUBJECT` varchar(20) NOT NULL,
  `PERIODIC_GRADING` int(5) NOT NULL,
  `GRADES` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `history_log`
--

CREATE TABLE `history_log` (
  `log_id` int(10) NOT NULL,
  `transaction` varchar(200) NOT NULL,
  `user_id` int(5) NOT NULL,
  `date_added` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `history_log`
--

INSERT INTO `history_log` (`log_id`, `transaction`, `user_id`, `date_added`) VALUES
(505, 'logged out', 1, '2025-08-09 15:19:34'),
(506, 'logged in', 1, '2025-08-09 15:19:47'),
(507, 'updated 29 in the student list', 1, '2025-08-09 15:21:01'),
(508, 'updated 29 in the student list', 1, '2025-08-09 15:21:04'),
(509, 'updated 29 in the student list', 1, '2025-08-09 15:21:12'),
(510, 'logged in', 1, '2025-08-09 15:26:35'),
(511, 'logged out', 1, '2025-08-09 15:28:07'),
(512, 'logged in', 10, '2025-08-09 15:28:14'),
(513, 'logged in', 1, '2025-08-10 14:59:31'),
(514, 'logged out', 1, '2025-08-10 15:00:36'),
(515, 'logged in', 8, '2025-08-10 15:00:42'),
(516, 'logged in', 8, '2025-08-11 16:48:35'),
(517, 'logged out', 8, '2025-08-11 16:56:00'),
(518, 'logged in', 1, '2025-08-11 16:56:10'),
(519, 'logged out', 1, '2025-08-11 16:56:48'),
(520, 'logged in', 8, '2025-08-11 16:56:55'),
(521, 'logged out', 8, '2025-08-11 17:03:08'),
(522, 'logged in', 12, '2025-08-11 17:03:18'),
(523, 'logged in', 12, '2025-08-11 17:06:24'),
(524, 'logged in', 1, '2025-08-11 22:02:23'),
(525, 'updated 6 in the curriculum list', 0, '2025-08-11 22:23:49'),
(526, 'updated 12 in the curriculum list', 0, '2025-08-11 22:23:55'),
(527, 'updated 3 in the curriculum list', 0, '2025-08-11 22:24:02'),
(528, 'updated 10 in the curriculum list', 0, '2025-08-11 22:24:07'),
(529, 'updated 5 in the curriculum list', 0, '2025-08-11 22:24:12'),
(530, 'updated 11 in the curriculum list', 0, '2025-08-11 22:24:21'),
(531, 'updated 4 in the curriculum list', 0, '2025-08-11 22:24:27'),
(532, 'updated 13 in the curriculum list', 0, '2025-08-11 22:24:34'),
(533, 'updated 14 in the curriculum list', 0, '2025-08-11 22:24:39'),
(534, 'updated 1 in the curriculum list', 0, '2025-08-11 22:24:43'),
(535, 'updated 2 in the curriculum list', 0, '2025-08-11 22:24:47'),
(536, 'updated 15 in the curriculum list', 0, '2025-08-11 22:24:52'),
(537, 'updated 7 in the curriculum list', 0, '2025-08-11 22:24:56'),
(538, 'updated 16 in the curriculum list', 0, '2025-08-11 22:25:00'),
(539, 'updated 8 in the curriculum list', 0, '2025-08-11 22:25:04'),
(540, 'updated 17 in the curriculum list', 0, '2025-08-11 22:25:07'),
(541, 'updated 9 in the curriculum list', 0, '2025-08-11 22:25:12'),
(542, 'updated 18 in the curriculum list', 0, '2025-08-11 22:25:15'),
(543, 'logged out', 1, '2025-08-11 22:27:53'),
(544, 'logged in', 12, '2025-08-11 22:28:04'),
(545, 'logged out', 12, '2025-08-11 22:36:40'),
(546, 'logged in', 12, '2025-08-11 22:36:57'),
(547, 'logged out', 12, '2025-08-11 23:36:58'),
(548, 'logged in', 1, '2025-08-11 23:37:09'),
(549, 'logged out', 1, '2025-08-11 23:43:00'),
(550, 'logged in', 15, '2025-08-11 23:43:09'),
(551, 'logged in', 12, '2025-08-11 23:44:14'),
(552, 'logged out', 12, '2025-08-11 23:46:22'),
(553, 'logged in', 1, '2025-08-11 23:46:30'),
(554, 'logged in', 15, '2025-08-11 23:47:59'),
(555, 'logged out', 15, '2025-08-11 23:49:02'),
(556, 'logged in', 1, '2025-08-11 23:49:09'),
(557, 'logged out', 1, '2025-08-11 23:55:52'),
(558, 'logged in', 19, '2025-08-11 23:56:15'),
(559, 'logged out', 19, '2025-08-12 00:01:19'),
(560, 'logged in', 1, '2025-08-12 00:01:27'),
(561, 'logged out', 1, '2025-08-12 00:03:19'),
(562, 'logged in', 19, '2025-08-12 00:03:30'),
(563, 'logged out', 19, '2025-08-12 00:03:59'),
(564, 'logged in', 1, '2025-08-12 00:04:25'),
(565, 'logged out', 1, '2025-08-12 00:09:05'),
(566, 'logged in', 21, '2025-08-12 00:09:16'),
(567, 'logged in', 19, '2025-08-14 09:42:07'),
(568, 'logged out', 19, '2025-08-14 09:42:25'),
(569, 'logged in', 1, '2025-08-14 09:42:48'),
(570, 'logged out', 1, '2025-08-14 09:44:01'),
(571, 'logged in', 21, '2025-08-14 09:44:11'),
(572, 'logged out', 21, '2025-08-14 09:44:37'),
(573, 'logged in', 1, '2025-08-14 09:44:45'),
(574, 'logged in', 1, '2025-08-14 09:50:51'),
(575, 'updated 21 in the subject list', 1, '2025-08-14 10:26:04'),
(576, 'updated 20 in the subject list', 1, '2025-08-14 10:27:09'),
(577, 'updated 4 in the subject list', 1, '2025-08-14 10:28:18'),
(578, 'updated 7 in the subject list', 1, '2025-08-14 10:28:29'),
(579, 'updated 8 in the subject list', 1, '2025-08-14 10:28:56'),
(580, 'updated 46 in the subject list', 1, '2025-08-14 10:29:07'),
(581, 'updated 47 in the subject list', 1, '2025-08-14 10:29:17'),
(582, 'updated 45 in the subject list', 1, '2025-08-14 10:29:28'),
(583, 'updated 43 in the subject list', 1, '2025-08-14 10:29:38'),
(584, 'updated 33 in the subject list', 1, '2025-08-14 10:29:49'),
(585, 'updated 32 in the subject list', 1, '2025-08-14 10:30:03'),
(586, 'updated 38 in the subject list', 1, '2025-08-14 10:30:23'),
(587, 'updated 39 in the subject list', 1, '2025-08-14 10:30:36'),
(588, 'updated 37 in the subject list', 1, '2025-08-14 10:30:49'),
(589, 'updated 36 in the subject list', 1, '2025-08-14 10:31:04'),
(590, 'updated 34 in the subject list', 1, '2025-08-14 10:31:19'),
(591, 'updated 35 in the subject list', 1, '2025-08-14 10:31:33'),
(592, 'updated 41 in the subject list', 1, '2025-08-14 10:31:45'),
(593, 'updated 40 in the subject list', 1, '2025-08-14 10:31:58'),
(594, 'updated 12 in the subject list', 1, '2025-08-14 10:32:12'),
(595, 'updated 11 in the subject list', 1, '2025-08-14 10:32:27'),
(596, 'updated 16 in the subject list', 1, '2025-08-14 10:33:43'),
(597, 'updated 15 in the subject list', 1, '2025-08-14 10:33:54'),
(598, 'updated 13 in the subject list', 1, '2025-08-14 10:34:07'),
(599, 'updated 14 in the subject list', 1, '2025-08-14 10:34:18'),
(600, 'updated 5 in the subject list', 1, '2025-08-14 10:34:30'),
(601, 'updated 3 in the subject list', 1, '2025-08-14 10:34:41'),
(602, 'updated 1 in the subject list', 1, '2025-08-14 10:34:52'),
(603, 'updated 26 in the subject list', 1, '2025-08-14 10:35:06'),
(604, 'updated 6 in the subject list', 1, '2025-08-14 10:35:21'),
(605, 'updated 29 in the subject list', 1, '2025-08-14 10:35:34'),
(606, 'updated 2 in the subject list', 1, '2025-08-14 10:35:47'),
(607, 'updated 9 in the subject list', 1, '2025-08-14 10:36:02'),
(608, 'updated 28 in the subject list', 1, '2025-08-14 10:36:19'),
(609, 'updated 27 in the subject list', 1, '2025-08-14 10:36:32'),
(610, 'updated 10 in the subject list', 1, '2025-08-14 10:36:44'),
(611, 'updated 44 in the subject list', 1, '2025-08-14 10:36:57'),
(612, 'updated 42 in the subject list', 1, '2025-08-14 10:37:12'),
(613, 'updated 49 in the subject list', 1, '2025-08-14 10:37:24'),
(614, 'updated 48 in the subject list', 1, '2025-08-14 10:37:42'),
(615, 'updated 17 in the subject list', 1, '2025-08-14 10:37:55'),
(616, 'updated 19 in the subject list', 1, '2025-08-14 10:38:08'),
(617, 'updated 18 in the subject list', 1, '2025-08-14 10:38:21'),
(618, 'updated 22 in the subject list', 1, '2025-08-14 10:38:32'),
(619, 'updated 23 in the subject list', 1, '2025-08-14 10:38:45'),
(620, 'updated 31 in the subject list', 1, '2025-08-14 10:39:00'),
(621, 'updated 30 in the subject list', 1, '2025-08-14 10:39:12'),
(622, 'logged in', 1, '2025-08-14 16:23:22'),
(623, 'added record of ', 0, '2025-08-14 16:38:21'),
(624, 'added record of ', 0, '2025-08-14 16:43:49'),
(625, 'logged out', 1, '2025-08-14 16:54:19'),
(626, 'logged in', 12, '2025-08-14 16:54:42'),
(627, 'logged out', 12, '2025-08-14 16:55:09'),
(628, 'logged in', 1, '2025-08-14 16:55:19'),
(629, 'logged out', 1, '2025-08-14 16:56:11'),
(630, 'logged in', 22, '2025-08-14 16:56:20'),
(631, 'logged out', 22, '2025-08-14 16:57:19'),
(632, 'logged in', 1, '2025-08-14 16:57:27'),
(633, 'added record of ', 0, '2025-08-14 16:58:26'),
(634, 'added record of ', 0, '2025-08-14 17:27:59'),
(635, 'logged in', 1, '2025-08-14 19:57:27'),
(636, 'added record of ', 0, '2025-08-14 20:22:47'),
(637, 'added record of ', 0, '2025-08-14 20:26:34'),
(638, 'added record of ', 0, '2025-08-14 20:28:42'),
(639, 'added record of ', 0, '2025-08-14 20:32:29'),
(640, 'updated 29 in the student list', 1, '2025-08-14 20:40:04'),
(641, 'added record of ', 0, '2025-08-14 20:40:59'),
(642, 'added Nang Thetar as new student', 1, '2025-08-14 21:32:42'),
(643, 'added record of ', 0, '2025-08-14 21:43:02'),
(644, 'added record of ', 0, '2025-08-14 21:44:48'),
(645, 'logged in', 1, '2025-08-14 22:06:49'),
(646, 'added Nang Thida as new student', 1, '2025-08-14 22:07:30'),
(647, 'added record of ', 0, '2025-08-14 22:08:11'),
(648, 'updated 34 in the student list', 1, '2025-08-14 22:12:04'),
(649, 'added record of ', 0, '2025-08-14 22:17:42'),
(650, 'updated 35 in the student list', 1, '2025-08-14 22:24:52'),
(651, 'added record of 35', 0, '2025-08-14 22:28:08'),
(652, 'added Nang Thida aye as new student', 1, '2025-08-14 22:45:12'),
(653, 'added record of ', 0, '2025-08-14 22:45:50'),
(654, 'added Nang Thida aye as new student', 1, '2025-08-14 22:53:56'),
(655, 'added record of ', 0, '2025-08-14 22:54:38'),
(656, 'added Nang Thida aye as new student', 1, '2025-08-14 22:56:24'),
(657, 'added record of ', 0, '2025-08-14 22:57:41'),
(658, 'added Nang Thetar as new student', 1, '2025-08-14 23:02:23'),
(659, 'added record of ', 0, '2025-08-14 23:03:05'),
(660, 'added Nang Su as new student', 1, '2025-08-14 23:05:48'),
(661, 'added record of ', 0, '2025-08-14 23:06:26'),
(662, 'added Nang San as new student', 1, '2025-08-14 23:13:13'),
(663, 'added record of  ', 0, '2025-08-14 23:13:52'),
(664, 'logged in', 1, '2025-08-14 23:34:12'),
(665, 'added Nang Su Moe as new student', 1, '2025-08-14 23:34:41'),
(666, 'added record of  ', 0, '2025-08-14 23:42:57'),
(667, 'added Nang Noe as new student', 1, '2025-08-14 23:46:09'),
(668, 'added record of  ', 0, '2025-08-14 23:46:58'),
(669, 'logged in', 1, '2025-08-15 15:33:52'),
(670, 'added Nang Noe2 as new student', 1, '2025-08-15 15:35:34'),
(671, 'added record of  ', 0, '2025-08-15 15:36:24'),
(672, 'added Nang Noe3 as new student', 1, '2025-08-15 15:38:41'),
(673, 'added record of  ', 0, '2025-08-15 15:39:41'),
(674, 'updated 34 in the student list', 1, '2025-08-15 15:44:12'),
(675, 'added Nang Noe4 as new student', 1, '2025-08-15 15:45:48'),
(676, 'added record of  ', 0, '2025-08-15 15:46:53'),
(677, 'added Nang Noe45 as new student', 1, '2025-08-15 15:58:54'),
(678, 'added Nang Noe46 as new student', 1, '2025-08-15 16:09:57'),
(679, 'added record of  ', 0, '2025-08-15 16:11:04'),
(680, 'added Nang Noe47 as new student', 1, '2025-08-15 16:14:53'),
(681, 'added record of  ', 0, '2025-08-15 16:15:55'),
(682, 'added Nang Noe48 as new student', 1, '2025-08-15 16:18:14'),
(683, 'added record of  ', 0, '2025-08-15 16:19:26'),
(684, 'logged in', 1, '2025-08-16 10:02:24'),
(685, 'added Nang Noe2 as new student', 1, '2025-08-16 10:14:00'),
(686, 'added record of  ', 0, '2025-08-16 10:14:55'),
(687, 'added Nang Noe as new student', 1, '2025-08-16 10:29:07'),
(688, 'added record of  ', 0, '2025-08-16 10:31:53'),
(689, 'logged in', 1, '2025-08-16 11:05:00'),
(690, 'logged in', 1, '2025-08-19 20:46:45'),
(691, 'added Nang Thida aye as new student', 1, '2025-08-19 20:48:10'),
(692, 'added record of  ', 0, '2025-08-19 20:50:33'),
(693, 'added Nang Su as new student', 1, '2025-08-19 20:54:15'),
(694, 'added record of  ', 0, '2025-08-19 20:56:09'),
(695, 'updated 58 in the student list', 1, '2025-08-19 20:57:01'),
(696, 'added record of  ', 0, '2025-08-19 21:02:16'),
(697, 'logged in', 1, '2025-08-21 11:08:09'),
(698, 'added Nang htin as new student', 1, '2025-08-21 11:09:25'),
(699, 'added record of  ', 0, '2025-08-21 11:10:39'),
(700, 'logged out', 1, '2025-08-21 11:10:50'),
(701, 'logged in', 12, '2025-08-21 11:11:04'),
(702, 'logged out', 12, '2025-08-21 11:11:21'),
(703, 'logged in', 1, '2025-08-21 11:11:30'),
(704, 'logged out', 1, '2025-08-21 11:12:09'),
(705, 'logged in', 23, '2025-08-21 11:12:16'),
(706, 'logged out', 23, '2025-08-21 11:24:16'),
(707, 'logged in', 1, '2025-08-21 11:24:26'),
(708, 'updated 37 in the student list', 1, '2025-08-21 11:27:59'),
(709, 'logged out', 1, '2025-08-21 11:31:13'),
(710, 'logged in', 23, '2025-08-21 11:31:23'),
(711, 'logged in', 1, '2025-08-21 16:02:32'),
(712, 'added CST-3211 in the subject list', 1, '2025-08-21 16:04:24'),
(713, 'added CST-3211 in the subject list', 1, '2025-08-21 16:04:40'),
(714, 'added CST-3242 in the subject list', 1, '2025-08-21 16:05:22'),
(715, 'added CST-3242 in the subject list', 1, '2025-08-21 16:05:31'),
(716, 'added CST-3213 in the subject list', 1, '2025-08-21 16:05:57'),
(717, 'added CST-3213 in the subject list', 1, '2025-08-21 16:06:10'),
(718, 'added CS-3224 in the subject list', 1, '2025-08-21 16:06:42'),
(719, 'added CST-3235 in the subject list', 1, '2025-08-21 16:07:10'),
(720, 'added CST-3235 in the subject list', 1, '2025-08-21 16:07:22'),
(721, 'added CST-3256 in the subject list', 1, '2025-08-21 16:07:53'),
(722, 'added CST-3256 in the subject list', 1, '2025-08-21 16:08:03'),
(723, 'added CST-3257 in the subject list', 1, '2025-08-21 16:09:03'),
(724, 'added CST-3257 in the subject list', 1, '2025-08-21 16:09:13'),
(725, 'added CT-3234 in the subject list', 1, '2025-08-21 16:10:11'),
(726, 'added E-4101 in the subject list', 1, '2025-08-21 16:12:10'),
(727, 'added E-4101 in the subject list', 1, '2025-08-21 16:12:26'),
(728, 'added CST-4111 in the subject list', 1, '2025-08-21 16:12:49'),
(729, 'added CST-4111 in the subject list', 1, '2025-08-21 16:13:14'),
(730, 'added CS-4142 in the subject list', 1, '2025-08-21 16:13:35'),
(731, 'added CS-4113 in the subject list', 1, '2025-08-21 16:13:51'),
(732, 'added CS-4124 in the subject list', 1, '2025-08-21 16:14:48'),
(733, 'added CST-4125 in the subject list', 1, '2025-08-21 16:15:21'),
(734, 'added CST-4125 in the subject list', 1, '2025-08-21 16:15:38'),
(735, 'added CT-4132 in the subject list', 1, '2025-08-21 16:16:06'),
(736, 'added CT-4133 in the subject list', 1, '2025-08-21 16:16:27'),
(737, 'added CT-4134 in the subject list', 1, '2025-08-21 16:17:05'),
(738, 'added CT-4233 in the subject list', 1, '2025-08-21 16:17:53'),
(739, 'added CT-4234 in the subject list', 1, '2025-08-21 16:18:32'),
(740, 'added CT-4236 in the subject list', 1, '2025-08-21 16:19:10'),
(741, 'added M-1201 in the subject list', 1, '2025-08-21 16:21:59'),
(742, 'added E-1201 in the subject list', 1, '2025-08-21 16:22:18'),
(743, 'added P-1201 in the subject list', 1, '2025-08-21 16:22:35'),
(744, 'added CST-1241 in the subject list', 1, '2025-08-21 16:22:57'),
(745, 'added CST-1212 in the subject list', 1, '2025-08-21 16:23:18'),
(746, 'added CST-1223 in the subject list', 1, '2025-08-21 16:23:37'),
(747, 'added CST-1234 in the subject list', 1, '2025-08-21 16:23:59'),
(748, 'added English in the subject list', 1, '2025-08-21 16:30:09'),
(749, 'added DCS-1141 in the subject list', 1, '2025-08-21 16:31:00'),
(750, 'added DSC-1111 in the subject list', 1, '2025-08-21 16:31:19'),
(751, 'added DCS-1151 in the subject list', 1, '2025-08-21 16:31:41'),
(752, 'added DCS-1121 in the subject list', 1, '2025-08-21 16:32:14'),
(753, 'added DCS-1131 in the subject list', 1, '2025-08-21 16:32:40'),
(754, 'added English in the subject list', 1, '2025-08-21 16:32:59'),
(755, 'added DCS-1241 in the subject list', 1, '2025-08-21 16:33:19'),
(756, 'added DCS-1211 in the subject list', 1, '2025-08-21 16:33:36'),
(757, 'added DCS-1221 in the subject list', 1, '2025-08-21 16:34:04'),
(758, 'added DCS-1231 in the subject list', 1, '2025-08-21 16:34:22'),
(759, 'added DCS-1251 in the subject list', 1, '2025-08-21 16:34:39'),
(760, 'added DCS-2121 in the subject list', 1, '2025-08-21 16:35:01'),
(761, 'added DCS-2111 in the subject list', 1, '2025-08-21 16:35:16'),
(762, 'added DCS-2122 in the subject list', 1, '2025-08-21 16:35:50'),
(763, 'added DCS-2112 in the subject list', 1, '2025-08-21 16:36:10'),
(764, 'added DCS-2131 in the subject list', 1, '2025-08-21 16:36:27'),
(765, 'added DCS-2251 in the subject list', 1, '2025-08-21 16:36:40'),
(766, 'added DCS-2141 in the subject list', 1, '2025-08-21 16:36:53'),
(767, 'added English in the subject list', 1, '2025-08-21 16:37:14'),
(768, 'added DCS-2222 in the subject list', 1, '2025-08-21 16:37:34'),
(769, 'added DCS-2252 in the subject list', 1, '2025-08-21 16:37:50'),
(770, 'added DCS-2231 in the subject list', 1, '2025-08-21 16:38:08'),
(771, 'added DCS-2221 in the subject list', 1, '2025-08-21 16:38:27'),
(772, 'added DCS-2212 in the subject list', 1, '2025-08-21 16:38:44'),
(773, 'added DCS-2211 in the subject list', 1, '2025-08-21 16:39:00'),
(774, 'added DCS-2241 in the subject list', 1, '2025-08-21 16:39:16'),
(775, 'added English in the subject list', 1, '2025-08-21 16:39:31'),
(776, 'added MCS-61204 in the subject list', 1, '2025-08-21 16:40:35'),
(777, 'added MCS-61203 in the subject list', 1, '2025-08-21 16:41:03'),
(778, 'added MCST-603 in the subject list', 1, '2025-08-21 16:41:44'),
(779, 'added MCST-603 in the subject list', 1, '2025-08-21 16:41:57'),
(780, 'added MCST-602 in the subject list', 1, '2025-08-21 16:42:36'),
(781, 'added MCST-602 in the subject list', 1, '2025-08-21 16:42:48'),
(782, 'added MCST-601 in the subject list', 1, '2025-08-21 16:43:13'),
(783, 'added MCST-601 in the subject list', 1, '2025-08-21 16:43:26'),
(784, 'added English in the subject list', 1, '2025-08-21 16:43:40'),
(785, 'added English in the subject list', 1, '2025-08-21 16:43:58'),
(786, 'updated 115 in the subject list', 1, '2025-08-21 16:45:02'),
(787, 'added MCST-61203 in the subject list', 1, '2025-08-21 16:45:28'),
(788, 'added MCST-61302 in the subject list', 1, '2025-08-21 16:47:06'),
(789, 'added MCST-601 in the subject list', 1, '2025-08-21 16:48:02'),
(790, 'added MCST-601 in the subject list', 1, '2025-08-21 16:48:16'),
(791, 'added MCST-602 in the subject list', 1, '2025-08-21 16:49:17'),
(792, 'added MCST-602 in the subject list', 1, '2025-08-21 16:49:30'),
(793, 'added MCST-603 in the subject list', 1, '2025-08-21 16:50:08'),
(794, 'added MCST-603 in the subject list', 1, '2025-08-21 16:50:22'),
(795, 'added MCST-603 in the subject list', 1, '2025-08-21 16:50:59'),
(796, 'updated 132 in the subject list', 1, '2025-08-21 16:51:54'),
(797, 'added MCST-62205 in the subject list', 1, '2025-08-21 16:52:21'),
(798, 'added MCST-62205 in the subject list', 1, '2025-08-21 16:52:35'),
(799, 'added English in the subject list', 1, '2025-08-21 16:52:47'),
(800, 'added English in the subject list', 1, '2025-08-21 16:53:04'),
(801, 'added MCST-62305 in the subject list', 1, '2025-08-21 16:53:37'),
(802, 'logged in', 1, '2025-08-23 19:30:55'),
(803, 'added E-5101 in the subject list', 1, '2025-08-23 19:47:55'),
(804, 'added E-5101 in the subject list', 1, '2025-08-23 19:48:08'),
(805, 'added CS-5122 in the subject list', 1, '2025-08-23 19:48:57'),
(806, 'added CS-5113 in the subject list', 1, '2025-08-23 19:49:27'),
(807, 'added CS-5124-A in the subject list', 1, '2025-08-23 19:50:10'),
(808, 'added CS-5105 in the subject list', 1, '2025-08-23 19:50:40'),
(809, 'added CS-5156 in the subject list', 1, '2025-08-23 19:51:24'),
(810, 'added M-1001 in the subject list', 1, '2025-08-23 19:52:18'),
(811, 'added E-1101 in the subject list', 1, '2025-08-23 19:52:36'),
(812, 'added P-1001 in the subject list', 1, '2025-08-23 19:52:53'),
(813, 'added CM-1141 in the subject list', 1, '2025-08-23 19:53:18'),
(814, 'added CST-1102 in the subject list', 1, '2025-08-23 19:53:54'),
(815, 'added CST-1123 in the subject list', 1, '2025-08-23 19:54:23'),
(816, 'added CST-1154 in the subject list', 1, '2025-08-23 19:54:56'),
(817, 'added Nang Moe Oo as new student', 1, '2025-08-23 19:57:14'),
(818, 'added record of  ', 0, '2025-08-23 19:58:17'),
(819, 'updated 60 in the student list', 1, '2025-08-23 19:58:35'),
(820, 'added record of  ', 0, '2025-08-23 19:59:42'),
(821, 'added Hein San as new student', 1, '2025-08-23 20:04:14'),
(822, 'added record of  ', 0, '2025-08-23 20:05:08'),
(823, 'updated 60 in the student list', 1, '2025-08-23 20:07:56'),
(824, 'added record of  ', 0, '2025-08-23 20:09:58'),
(825, 'logged in', 1, '2025-08-23 20:37:32'),
(826, 'logged in', 1, '2025-08-25 20:49:33'),
(827, 'updated 60 in the student list', 1, '2025-08-25 21:22:32'),
(828, 'added record of  ', 0, '2025-08-25 21:23:24'),
(829, 'updated 60 in the student list', 1, '2025-08-25 21:24:12'),
(830, 'added record of  ', 0, '2025-08-25 21:27:03'),
(831, 'updated 60 in the student list', 1, '2025-08-25 21:27:43'),
(832, 'added record of  ', 0, '2025-08-25 21:28:48'),
(833, 'updated 60 in the student list', 1, '2025-08-25 21:29:20'),
(834, 'added record of  ', 0, '2025-08-25 21:30:31'),
(835, 'updated 60 in the student list', 1, '2025-08-25 21:30:50'),
(836, 'added record of  ', 0, '2025-08-25 21:31:28'),
(837, 'logged out', 1, '2025-08-25 21:32:29'),
(838, 'logged in', 24, '2025-08-25 21:32:40'),
(839, 'logged out', 24, '2025-08-25 21:35:43'),
(840, 'logged in', 1, '2025-08-25 21:35:51'),
(841, 'logged out', 1, '2025-08-25 21:39:13'),
(842, 'logged in', 24, '2025-08-25 21:39:24'),
(843, 'logged in', 24, '2025-08-25 22:28:18'),
(844, 'logged in', 24, '2025-08-25 23:00:08'),
(845, 'logged in', 24, '2025-08-26 13:00:31'),
(846, 'logged out', 24, '2025-08-26 13:10:41'),
(847, 'logged in', 1, '2025-08-26 13:10:51'),
(848, 'logged in', 24, '2025-08-26 13:21:35'),
(849, 'logged out', 24, '2025-08-26 13:22:34'),
(850, 'logged in', 24, '2025-08-28 22:27:26'),
(851, 'logged in', 1, '2025-09-07 10:21:27'),
(852, 'updated 61 in the student list', 1, '2025-09-07 10:24:49'),
(853, 'added record of  ', 0, '2025-09-07 10:25:47'),
(854, 'updated 61 in the student list', 1, '2025-09-07 10:29:17'),
(855, 'added record of  ', 0, '2025-09-07 10:30:24'),
(856, 'logged out', 1, '2025-09-07 10:32:11'),
(857, 'logged in', 25, '2025-09-07 10:32:19'),
(858, 'logged out', 25, '2025-09-07 10:33:06'),
(859, 'logged out', 0, '2025-09-07 10:33:36'),
(860, 'logged in', 1, '2025-09-07 10:33:52'),
(861, 'logged out', 1, '2025-09-07 10:34:26'),
(862, 'logged in', 25, '2025-09-07 10:34:33'),
(863, 'logged out', 25, '2025-09-07 10:34:44'),
(864, 'logged in', 1, '2025-09-07 10:34:59'),
(865, 'logged out', 1, '2025-09-07 10:35:18'),
(866, 'logged in', 26, '2025-09-07 10:35:27'),
(867, 'logged out', 26, '2025-09-07 10:35:56'),
(868, 'logged out', 0, '2025-09-07 10:36:13'),
(869, 'logged in', 1, '2025-09-07 10:36:23'),
(870, 'logged out', 1, '2025-09-07 10:37:44'),
(871, 'logged in', 27, '2025-09-07 10:37:53'),
(872, 'logged out', 27, '2025-09-07 10:38:29'),
(873, 'logged in', 1, '2025-09-07 10:38:36'),
(874, 'logged out', 1, '2025-09-07 10:45:18'),
(875, 'logged in', 1, '2025-09-07 10:45:25');

-- --------------------------------------------------------

--
-- Table structure for table `program`
--

CREATE TABLE `program` (
  `PROGRAM_ID` int(20) NOT NULL,
  `PROGRAM` varchar(40) NOT NULL,
  `DESCRIPTION` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `program`
--

INSERT INTO `program` (`PROGRAM_ID`, `PROGRAM`, `DESCRIPTION`) VALUES
(1, '3 CT(2 sem)', 'Third Year Second Semster (CT)'),
(2, '4 CS(1 sem)', 'Fourth Year First Semster (CS)'),
(3, '2 CS(1 sem)', 'Second Year First Semster (CS)'),
(4, '3 CS(1 sem)', 'Third Year First Semster (CS)'),
(5, '2 CT(1 sem)', 'Second Year First Semster (CT) '),
(6, '1 CST(1sem)', 'First Year First Semster (CST)'),
(7, '4 CT(1 sem)', 'Fourth Year First Semster (CT)'),
(8, '5 CS(1 sem)', 'Fifth Year First Semster (CS)'),
(9, '5 CT(1 sem)', 'Fifth Year First Semster (CT)'),
(10, '2 CS(2 sem)', 'Second Year Second Semster (CS)'),
(11, '2 CT(2 sem)', 'Second Year Second Semster (CT)'),
(12, '1 CST(2sem)', 'First Year Second Semster (CST)'),
(13, '3 CS(2 sem)', 'Third Year Second Semster (CS)'),
(14, '3 CT(1 sem)', 'Third Year First Semster (CT)'),
(15, '4 CS(2 sem)', 'Fourth Year Second Semster (CS)'),
(16, '4 CT(2 sem)', 'Fourth Year Second Semster (CT)'),
(17, '5 CS(2 sem)', 'Fifth Year Second Semster (CS)'),
(18, '5 CT(2 sem)', 'Fifth Year Second Semster (CT)'),
(19, 'D.C.Sc Year1 (1 sem)', 'Diploma of Computer Science'),
(20, 'D.C.Sc Year1 (2 sem)', 'Diploma of Computer Science'),
(21, 'D.C.Sc Year2 (1 sem)', 'Diploma of Computer Science'),
(22, 'D.C.Sc Year2 (2 sem)', 'Diploma of Computer Science'),
(23, 'M.C.Sc (1 sem)', 'Master of Computer Science'),
(24, 'M.C.Sc (2 sem)', 'Master of Computer Science'),
(25, 'M.C.Tech (1 sem)', 'Master of Computer Technology'),
(26, 'M.C.Tech (2 sem)', 'Master of Computer Technology');

-- --------------------------------------------------------

--
-- Table structure for table `promotion_candidates`
--

CREATE TABLE `promotion_candidates` (
  `id` int(10) NOT NULL,
  `STUDENT_ID` int(10) NOT NULL,
  `SY` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `promotion_candidates`
--

INSERT INTO `promotion_candidates` (`id`, `STUDENT_ID`, `SY`) VALUES
(2, 4, '2019-2020'),
(3, 6, '2020-2021'),
(6, 1, '2019-2020'),
(7, 2, '2019-2020'),
(8, 3, '2019-2020'),
(9, 7, '2019-2020'),
(10, 12, '2018-2019');

-- --------------------------------------------------------

--
-- Table structure for table `school_year`
--

CREATE TABLE `school_year` (
  `SY_ID` int(10) NOT NULL,
  `school_year` varchar(10) NOT NULL,
  `status` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `school_year`
--

INSERT INTO `school_year` (`SY_ID`, `school_year`, `status`) VALUES
(1, '2016-2017', 'No'),
(2, '2020-2021', 'No'),
(3, '2018-2019', 'No'),
(4, '2019-2020', 'No'),
(5, '2017-2018', 'No'),
(6, '2021-2022', 'No'),
(7, '2024-2025', 'Yes');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `STUDENT_ID` int(50) NOT NULL,
  `LRN_NO` int(12) NOT NULL,
  `FIRSTNAME` varchar(30) NOT NULL,
  `MIDDLENAME` varchar(30) NOT NULL,
  `LASTNAME` varchar(30) NOT NULL,
  `GENDER` varchar(10) NOT NULL,
  `DATE_OF_BIRTH` date NOT NULL,
  `STREET` varchar(30) NOT NULL,
  `PROVINCE` varchar(30) NOT NULL,
  `TOWN` varchar(30) NOT NULL,
  `BRGY` varchar(30) NOT NULL,
  `PARENT_GUARDIAN` varchar(50) NOT NULL,
  `P_ADDRESS` varchar(60) NOT NULL,
  `INT_COURSE_COMP` varchar(50) NOT NULL,
  `SCHOOL_YEAR` varchar(10) NOT NULL,
  `GEN_AVE` int(6) NOT NULL,
  `TOTAL_NO_OF_YEAR` int(5) NOT NULL,
  `PROGRAM` varchar(20) NOT NULL,
  `BIRTH_PLACE` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_info`
--

CREATE TABLE `student_info` (
  `STUDENT_ID` int(50) NOT NULL,
  `LRN_NO` varchar(15) NOT NULL,
  `FIRSTNAME` varchar(30) NOT NULL,
  `MIDDLENAME` varchar(30) NOT NULL,
  `LASTNAME` varchar(30) NOT NULL,
  `GENDER` varchar(10) NOT NULL,
  `DATE_OF_BIRTH` date NOT NULL,
  `ADDRESS` varchar(20) NOT NULL,
  `BIRTH_PLACE` varchar(50) NOT NULL,
  `PARENT_GUARDIAN` varchar(50) NOT NULL,
  `P_ADDRESS` varchar(60) NOT NULL,
  `INT_COURSE_COMP` varchar(50) NOT NULL,
  `SCHOOL_YEAR` varchar(10) NOT NULL,
  `GEN_AVE` varchar(6) NOT NULL,
  `TOTAL_NO_OF_YEARS` varchar(40) NOT NULL,
  `PROGRAM` varchar(10) NOT NULL,
  `Mar_Roll_No` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `student_info`
--

INSERT INTO `student_info` (`STUDENT_ID`, `LRN_NO`, `FIRSTNAME`, `MIDDLENAME`, `LASTNAME`, `GENDER`, `DATE_OF_BIRTH`, `ADDRESS`, `BIRTH_PLACE`, `PARENT_GUARDIAN`, `P_ADDRESS`, `INT_COURSE_COMP`, `SCHOOL_YEAR`, `GEN_AVE`, `TOTAL_NO_OF_YEARS`, `PROGRAM`, `Mar_Roll_No`) VALUES
(22, 'UTC-1234', 'Su', 'Sandar', 'kyaw', 'FEMALE', '2003-10-04', 'Kalaw', 'Kalaw', 'U Kyaw', 'Kalaw', 'Kalaw', '2019-2020', '450', '2', '10', 'Yadaba-123'),
(23, 'UTC-23345', 'Myat', 'Hein', 'Thu', 'MALE', '2002-08-02', 'Taunggyi', 'Taunggyi', 'U aung Than', 'Taunggyi', 'Taunggyi', '2024-2025', '467', '2', '4', 'Tig-234'),
(24, 'UTC-00001', 'May ', 'Zin', 'Phyu', 'FEMALE', '2002-07-07', 'nay pyi taw', 'nay pyi taw', 'U kyaw', 'Nay Pyi Taw', 'BEHS(2),Nay Pyi Taw', '2018-2019', '400', '4', '15', 'NaZaTa-95'),
(25, 'UTC-00002', 'Shwe', 'Yee', 'Myint Myat', 'FEMALE', '2003-02-19', 'Momeik', 'Hsihseng', 'U Thant Zin Cho', 'Momeik', 'MRT private high School', '2019-2020', '385', '4', '15', 'MaGa-528'),
(26, 'UTC-00003', 'Yin', 'Yin', 'Moe', 'FEMALE', '2003-06-10', 'Shwe Nyaung', 'Shwe Nyaung', 'U Ba', 'Shwe Nyaung', 'BEHS(1),Shwe Nyaung', '2019-2020', '356', '4', '15', 'YaBa-107'),
(28, 'UTC-00005', 'Nang', 'Su Myat', 'Sithu', 'FEMALE', '2003-03-03', 'yangon', 'pinlong', 'U denial', 'Yangon', 'BEHS(4),Yangon', '2019-2020', '363', '4', '15', 'PaLa-84'),
(32, 'UTC-00009', 'Lin', 'Honey', 'Htun', 'FEMALE', '2002-02-23', 'Taunggyi', 'taunggyi', 'U kyi Lwin', 'Taunggyi', 'BEHS(1)<Taunggyi', '2018-2019', '456', '4', '15', 'DaBa-987'),
(34, 'UTC-00011', 'Shin', 'Saung', 'Phyu', 'FEMALE', '2006-02-23', 'Heho', 'Heho', 'U Ba', 'Heho', 'BEHS(1),Heho', '2024-2025', '390', '2', '10', 'HeMa-23'),
(36, 'UTC-00013', 'Su Su', 'Sandi', 'Tun', 'FEMALE', '2002-02-12', 'Taunggyi', 'Taunggyi', 'U Pyu', 'Taunggyi', 'BEHS(3),Taunggyi', '2018-1019', '423', '5', '17', 'HaYa-323'),
(37, 'UTC-00007', ' Myo Myo ', 'Myat ', ' Han', 'FEMALE', '2002-02-22', 'Taunggyi', 'Taunggyi', 'U Thein Myint', 'Taunggyi', 'BEHS(1),Shwe Nyaung', '2019-2020', '456', '3', '4', 'Tgi-12'),
(39, 'UTC-000015', 'Nang', 'Su', 'Thida', 'FEMALE', '2003-08-12', 'Taunggyi', 'Taunggyi', 'U Thein Myint', 'Taunggyi', 'KJG Private High School', '2024-2025', '370', '4', '15', 'TaMa-21'),
(43, 'UTC-000018', 'Nang', 'Su', 'Thetar', 'FEMALE', '2002-08-02', 'Taunggyi', 'Taunggyi', 'U Thein Myint', 'Taunggyi', 'KJG Private High School', '2024-2025', '370', '4', '15', 'TaMa-21'),
(46, 'UTC-000021', 'Nang', 'Su', 'Su Moe', 'FEMALE', '2002-08-02', 'Taunggyi', 'Taunggyi', 'U Thein Myint', 'Taunggyi', 'KJG Private High School', '2024-2025', '370', '4', '15', 'TaMa-21'),
(57, 'UTC-000031', 'Nang', 'Su su', 'Thida aye', 'FEMALE', '2002-08-06', 'Taunggyi', 'Taunggyi', 'U Thein Myint', 'Taunggyi', 'KJG Private High School', '2024-2025', '432', '4', '15', 'Tgi-12'),
(58, 'UTC-000032', 'Nang', 'Su', 'Su', 'FEMALE', '2002-08-06', 'Taunggyi', 'Taunggyi', 'U Thein Myint', 'Taunggyi', 'KJG Private High School', '2024-2025', '432', '2', '10', 'Tgi-12'),
(59, 'UTC-000033', 'Nang', 'Kham', 'htin', 'FEMALE', '2002-08-06', 'Taunggyi', 'Taunggyi', 'U Thein Myint', 'Taunggyi', 'KJG Private High School', '2024-2025', '432', '4', '15', 'Tgi-12'),
(60, 'UTC-000034', 'Nang', 'Kham', 'Moe Oo', 'FEMALE', '2002-08-06', 'Taunggyi', 'Taunggyi', 'U Thein Myint', 'Taunggyi', 'KJG Private High School', '2019-2020', '432', '4', '15', 'Tgi-12'),
(61, 'UTC-000035', 'Hein', 'Aung', 'San', 'MALE', '2002-08-06', 'Taunggyi', 'Taunggyi', 'U Thein Myint', 'Taunggyi', 'KJG Private High School', '2019-2020', '432', '2', '3', 'Tgi-12');

-- --------------------------------------------------------

--
-- Table structure for table `student_int_info`
--

CREATE TABLE `student_int_info` (
  `ID` int(30) NOT NULL,
  `STUDENT_ID` varchar(30) NOT NULL,
  `INT_COURSE_COMP` varchar(50) NOT NULL,
  `SCHOOL_YEAR_START` year(4) NOT NULL,
  `SCHOOL_YEAR_ENDS` year(4) NOT NULL,
  `GEN_AVE` int(5) NOT NULL,
  `TOTAL_NO_YEARS` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_year_info`
--

CREATE TABLE `student_year_info` (
  `SYI_ID` int(11) NOT NULL,
  `STUDENT_ID` int(30) NOT NULL,
  `SCHOOL` varchar(100) NOT NULL,
  `YEAR` varchar(15) NOT NULL,
  `SECTION` varchar(10) NOT NULL,
  `TOTAL_NO_OF_YEAR` int(5) NOT NULL,
  `SCHOOL_YEAR` varchar(10) NOT NULL,
  `GEN_AVE` varchar(10) NOT NULL,
  `RANK` varchar(10) NOT NULL,
  `TO_BE_CLASSIFIED` varchar(10) NOT NULL,
  `ACTION` varchar(40) NOT NULL,
  `Total_Grade_Point` varchar(30) NOT NULL,
  `CGPA` varchar(20) NOT NULL,
  `SemYear` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `student_year_info`
--

INSERT INTO `student_year_info` (`SYI_ID`, `STUDENT_ID`, `SCHOOL`, `YEAR`, `SECTION`, `TOTAL_NO_OF_YEAR`, `SCHOOL_YEAR`, `GEN_AVE`, `RANK`, `TO_BE_CLASSIFIED`, `ACTION`, `Total_Grade_Point`, `CGPA`, `SemYear`) VALUES
(3, 2, 'School', '1', '1', 7, '2019-2020', '90.1666666', '', '', 'Promoted', '', '', '0'),
(4, 4, 'School', '1', 'A', 0, '', '', '50', '', 'Promoted', '', '', '0'),
(5, 11, 'School', '1', 'A', 0, '', '', '1', '', 'Promoted', '', '', '0'),
(6, 6, 'School', '1', 'A', 0, '', '', '5', '', 'Promoted', '', '', '0'),
(7, 7, 'School', '1', 'A', 0, '', '', '5', '', 'Promoted', '', '', '0'),
(8, 12, 'School', '1', 'A', 0, '', '', '5', '', 'Promoted', '', '', '0'),
(9, 13, 'School', '1', 'A', 0, '', '', '50', '', 'Promoted', '315', '0', '0'),
(10, 1, 'School', '1', 'A', 0, '', '', '5', '', 'Promoted', '9', '3', '0'),
(11, 14, 'School', '3', 'A', 0, '', '', '5', '', 'Promoted', '45', '3', '0'),
(12, 15, 'School', '3', 'A', 0, '', '', '5', '', 'Promoted', '45', '3', '0'),
(13, 16, 'UCSTGI', '3', 'A', 0, '', '', '5', '2CS(1 sem)', 'Retained', '72', '4', '0'),
(14, 17, 'UCSTGI', '1', 'A', 0, '2019-2020', '', '5', '1CST(1 sem', 'Retained', '48', '4', '0'),
(15, 21, 'UCSTGI', '12', 'A', 0, '2024-2025', '', '4CS-18', '4CS(2 sem)', 'Retained', '60', '3.3333333333333', '0'),
(16, 22, 'UCSTGI', '3', 'A', 0, '2024-2025', '', '2CS-18', '2CS(1 sem)', 'Retained', '60', '3.3333333333333', '0'),
(17, 22, 'UCSTGI', '4', 'A', 0, '2024-2025', '', '2CS-18', '2CS(2 sem)', 'Retained', '45', '3', '0'),
(18, 23, 'UCSTGI', '3', 'A', 0, '2024-2025', '', '2CS-19', '2CS(1 sem)', 'Retained', '72', '4', '0'),
(19, 23, 'UCSTGI', '4', 'A', 0, '2024-2025', '', '2CS-19', '2CS(2 sem)', 'Retained', '45', '3', '0'),
(20, 37, 'UCSTGI', '2CS(1 sem)', 'A', 0, '2022-2023', '', '2CS-11', '1CST(2 sem', 'Retained', '54', '3', '0'),
(21, 24, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-14', '2CS(2 sem)', 'Retained', '60', '3.3333333333333', 'Fourth Year'),
(22, 26, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-8', '2CS(2 sem)', 'Retained', '60', '3.3333333333333', 'Fourth Year'),
(23, 27, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-8', '2CS(2 sem)', 'Retained', '72', '4', 'Fourth Year'),
(24, 28, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-8', '2CS(2 sem)', 'Retained', '72', '4', 'Fourth Year'),
(25, 25, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-5', '2CS(2 sem)', 'Retained', '72', '4', 'Fourth Year'),
(26, 30, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-6', '2CS(2 sem)', 'Retained', '3', '1', 'Fourth Year'),
(27, 31, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-6', '2CS(2 sem)', 'Retained', '3', '1', 'Fourth Year'),
(28, 33, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-7', '2CS(2 sem)', 'Retained', '3', '1', 'Fourth Year'),
(29, 29, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-7', '2CS(2 sem)', 'Retained', '3', '1', 'Fourth Year'),
(30, 38, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-47', '2CS(2 sem)', 'Retained', '3', '1', 'Fourth Year'),
(31, 32, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-23', '2CS(2 sem)', 'Retained', '72', '4', 'Fourth Year'),
(32, 39, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-20', '2CS(2 sem)', 'Retained', '72', '4', 'Fourth Year'),
(33, 34, 'UCSTGI', '2 CS(1 sem)', 'A', 0, '2024-2025', '', '2CS-20', '1CST(2 sem', 'Retained', '72', '4', 'Second Year'),
(34, 35, 'UCSTGI', '2 CS(1 sem)', 'A', 0, '2024-2025', '', '2CS-20', '1CST(2 sem', 'Retained', '3', '1', 'Second Year'),
(35, 40, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-20', '', '', '', '', 'Fourth Year'),
(36, 41, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-20', '2CS(2 sem)', 'Retained', '12', '4', 'Fourth Year'),
(37, 42, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-21', '', '', '', '', 'Fourth Year'),
(38, 43, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-21', '2CS(2 sem)', 'Retained', '72', '4', 'Fourth Year'),
(39, 44, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-22', '2CS(2 sem)', 'Retained', '3', '1', 'Fourth Year'),
(40, 45, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-22', '2CS(2 sem)', 'Retained', '3', '1', 'Fourth Year'),
(41, 46, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-8', '2CS(2 sem)', 'Retained', '72', '4', 'Fourth Year'),
(42, 47, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-9', '2CS(2 sem)', 'Retained', '3', '1', 'Fourth Year'),
(43, 48, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-9', '2CS(2 sem)', 'Retained', '72', '4', 'Fourth Year'),
(44, 49, 'ucstgi', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-9', '2CS(2 sem)', 'Retained', '72', '4', 'Fourth Year'),
(45, 50, 'ucstgi', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-9', '2CS(2 sem)', 'Retained', '18', '1', '4th Year'),
(46, 51, 'ucstgi', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-9', '2CS(2 sem)', 'Retained', '6', '2', '4th Year'),
(47, 52, 'ucstgi', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-88', '2CS(2 sem)', 'Retained', '6', '2', '4th Year'),
(48, 53, 'ucstgi', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-88', '2CS(2 sem)', 'Retained', '24', '1.3333333333333', '4th Year'),
(49, 54, 'ucstgi', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-88', '2CS(2 sem)', 'Retained', '24', '1.3333333333333', '4th Year'),
(50, 55, 'ucstgi', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-18', '2CS(2 sem)', 'Retained', '4', '1.3333333333333', '4th Year'),
(51, 56, 'ucstgi', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-9', '2CS(2 sem)', 'Retained', '1', '0.33333333333333', 'Fourth Year'),
(52, 57, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-9', '2CS(2 sem)', 'Retained', '59', '3.2777777777778', 'Fourth Year'),
(53, 58, 'UCSTGI', '2 CS(1 sem)', 'A', 0, '2024-2025', '', '2CS-9', '1CST(2 sem', 'Retained', '59', '3.2777777777778', 'Second Year'),
(54, 58, 'UCSTGI', '2 CS(2 sem)', 'A', 0, '2024-2025', '', '2CS-9', '1CST(2 sem', 'Retained', '49', '3.2666666666667', 'Second Year'),
(55, 59, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2024-2025', '', '4CS-9', '2CS(2 sem)', 'Retained', '56', '3.1111111111111', 'Second Year'),
(56, 60, 'UCSTGI', '1 CST(1sem)', 'A', 0, '2019-2020', '', '1CS-9', '1CST(1 sem', 'Retained', '66', '3.1428571428571', 'First Year (1 Sem)'),
(57, 60, 'UCSTGI', '1 CST(2sem)', 'A', 0, '2019-2020', '', '1CS-9', '1CST(1 sem', 'Retained', '68', '3.2380952380952', 'First Year (2 Sem)'),
(58, 61, 'UCSTGI', '1 CST(1sem)', 'A', 0, '2019-2020', '', '1CS-10', '1CST(1 sem', 'Retained', '68', '3.2380952380952', 'First Year (1 Sem) '),
(59, 60, 'UCSTGI', '2 CS(1 sem)', 'A', 0, '2020-2021', '', '2CS-15', '1CST(2 sem', 'Retained', '55', '3.0555555555556', 'Second Year (1 Sem)'),
(60, 60, 'UCSTGI', '2 CS(2 sem)', 'A', 0, '2020-2021', '', '2CS-15', '1CST(2 sem', 'Retained', '48', '3.2', 'Second Year (2 Sem)'),
(61, 60, 'UCSTGI', '3 CS(1 sem)', 'A', 0, '2021-2022', '', '3CS-10', '2CS(1 sem)', 'Retained', '68', '3.2380952380952', 'Third Year (1 Sem)'),
(62, 60, 'UCSTGI', '3 CS(2 sem)', 'A', 0, '2021-2022', '', '3CS-10', '2CS(1 sem)', 'Retained', '73', '3.4761904761905', 'Third Year (2 Sem)'),
(63, 60, 'UCSTGI', '4 CS(1 sem)', 'A', 0, '2022-2023', '', '4CS-20', '2CS(2 sem)', 'Retained', '61', '3.3888888888889', 'Fourth Year (1 Sem)'),
(64, 60, 'UCSTGI', '4 CS(2 sem)', 'A', 0, '2022-2023', '', '4CS-20', '2CS(2 sem)', 'Retained', '61', '3.3888888888889', 'Fourth Year (2 Sem)'),
(65, 61, 'UCSTGI', '1 CST(2sem)', 'A', 0, '2022-2023', '', '4CS-20', '1CST(1 sem', 'Retained', '69', '3.2857142857143', 'Fourth Year (2 Sem)'),
(66, 61, 'UCSTGI', '2 CS(1 sem)', 'A', 0, '2022-2023', '', '4CS-20', '1CST(2 sem', 'Retained', '61', '3.3888888888889', 'Second Year (1 Sem)');

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `SUBJECT_ID` int(11) NOT NULL,
  `SUBJECT` varchar(50) NOT NULL,
  `FOR` varchar(100) NOT NULL,
  `DESCRIPTION` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`SUBJECT_ID`, `SUBJECT`, `FOR`, `DESCRIPTION`) VALUES
(1, 'CST-3131', '3 CS(1 sem)', 'Computer Architecture & Organization I'),
(2, 'CST-3142', '3 CS(1 sem)', 'Differential Equation and Numerical Analysis'),
(3, 'CST-3113', '3 CS(1 sem)', 'Artificial Intelligence'),
(4, 'CS-3124', '3 CS(1 sem)', 'Software Analysis and Design'),
(5, 'CST-3113', '3 CT(1 sem)', 'Artificial Intelligence'),
(6, 'CST-3131', '3 CT(1 sem)', 'Computer Architecture & Organization I'),
(7, 'CS-3125', '3 CS(1 sem)', 'Database System Structure'),
(8, 'CS-3156', '3 CS(1 sem)', 'Web Development PHP'),
(9, 'CST-3157', '3 CS(1 sem)', 'Financial Management & Accounting'),
(10, 'CST-3157', '3 CT(1 sem)', 'Financial Management & Accounting'),
(11, 'CST-2211', '2 CS(2 sem)', 'Advanced Datastructure'),
(12, 'CST-2211', '2 CT(2 sem)', 'Advanced Datastructure'),
(13, 'CST-2242', '2 CS(2 sem)', 'Linear Algebra'),
(14, 'CST-2242', '2 CT(2 sem)', 'Linear Algebra'),
(15, 'CST-2223', '2 CS(2 sem)', 'Software Engineering'),
(16, 'CST-2223', '2 CT(2 sem)', 'Software Engineering'),
(17, 'CT-2234', '2 CT(2 sem)', 'Circuits & Electronics'),
(18, 'CT-2235', '2 CT(2 sem)', 'Arduino Fundamentals'),
(19, 'CT-2234', '2 CT(2 sem)', 'Circuits and Electronics'),
(20, 'CS-2254', '2 CS(2 sem)', 'Web Technology(JS)'),
(21, 'CS-2205', '2 CS(2 sem)', 'Adnanced Java Programming'),
(22, 'CT-3134', '3 CT(1 sem)', 'Electronic Devices'),
(23, 'CT-3135', '3 CT(1 sem)', 'Control Systems'),
(24, 'CT-3136', '3 CT(1 sem)', 'Linux Fundamentals and Administration'),
(25, 'CST-3131', '3 CS(1 sem)', 'Computer Architecture and Organization'),
(26, 'CST-3131', '3 CT(1 sem)', 'Computer Architecture and Organization'),
(27, 'CST-3157', '3 CS(1 sem)', 'Skills and Knowledge(III) Financial Management and Accounting'),
(28, 'CST-3157', '3 CT(1 sem)', 'Skills and Knowledge(III) Financial Management and Accounting'),
(29, 'CST-3142', '3 CT(1 sem)', 'Differential Equation and Numerical Analysis'),
(30, 'E-2101', '2 CS(1 sem)', 'English'),
(31, 'E-2101', '2 CT(1 sem)', 'English'),
(32, 'CST-2111', '2 CS(1 sem)', 'Programming Language(Java)'),
(33, 'CST-2111', '2 CT(1 sem)', 'Programming Language(Java)'),
(34, 'CST-2142', '2 CS(1 sem)', 'Calculus II'),
(35, 'CST-2142', '2 CT(1 sem)', 'Calculus II'),
(36, 'CST-2133', '2 CS(1 sem)', 'Digital Logic Fundamental'),
(37, 'CST-2133', '2 CT(1 sem)', 'Digital Logic Fundamental'),
(38, 'CST-2124', '2 CS(1 sem)', 'Database Management System'),
(39, 'CST-2124', '2 CT(1 sem)', 'Database Management System'),
(40, 'CST-2155', '2 CS(1 sem)', 'Skill and Knowledge IWeb Platform-Based Development (HTML 5 and CSS)'),
(41, 'CST-2155', '2 CT(1 sem)', 'Skill and Knowledge I Web Platform-Based Development (HTML 5 and CSS)'),
(42, 'CST-4242', '4 CT(2 sem)', 'Modeling and Simulation'),
(43, 'CS-4225', '4 CS(2 sem)', 'Advanced Database System'),
(44, 'CST-4211', '4 CS(2 sem)', 'Parallel and distributed Computing'),
(45, 'CS-4223', '4 CS(2 sem)', 'Object Oriented Design and Development'),
(46, 'CS-4214', '4 CS(2 sem)', 'Advanced AI and Machine Learning'),
(47, 'CS-4216', '4 CS(2 sem)', 'Net Centric Computing'),
(48, 'CST-4257', '4 CS(2 sem)', 'Digital-Business and E-Commerce Management'),
(49, 'CST-4242', '4 CS(2 sem)', 'Modeling and Simulation'),
(50, 'CST-3211', '3 CS(2 sem)', 'Operating Systems'),
(51, 'CST-3211', '3 CT(2 sem)', 'Operating Systems'),
(52, 'CST-3242', '3 CS(2 sem)', 'Probability and Statistics'),
(53, 'CST-3242', '3 CT(2 sem)', 'Probability and Statistics'),
(54, 'CST-3213', '3 CS(2 sem)', 'Professional Ethics'),
(55, 'CST-3213', '3 CT(2 sem)', 'Professional Ethics'),
(56, 'CS-3224', '3 CS(2 sem)', 'Software Quality Assurance and Testing'),
(57, 'CST-3235', '3 CS(2 sem)', 'Computer Network I'),
(58, 'CST-3235', '3 CT(2 sem)', 'Computer Network I'),
(59, 'CST-3256', '3 CS(2 sem)', 'Human-Computer Interaction'),
(60, 'CST-3256', '3 CT(2 sem)', 'Human-Computer Interaction'),
(61, 'CST-3257', '3 CS(2 sem)', 'Applied Database and Application(C#,Ado.net,Asp.net)'),
(62, 'CST-3257', '3 CT(2 sem)', 'Applied Database and Application(C#,Ado.net,Asp.net)'),
(63, 'CT-3234', '3 CT(2 sem)', 'Computer Architecture and Organization'),
(64, 'E-4101', '4 CS(1 sem)', 'English'),
(65, 'E-4101', '4 CT(1 sem)', 'English'),
(66, 'CST-4111', '4 CS(1 sem)', 'Analysis of Algorithm'),
(67, 'CST-4111', '4 CT(1 sem)', 'Analysis of Algorithm'),
(68, 'CS-4142', '4 CS(1 sem)', 'Operations Research'),
(69, 'CS-4113', '4 CS(1 sem)', 'Computer vision'),
(70, 'CS-4124', '4 CS(1 sem)', 'Information Assurance and Security'),
(71, 'CST-4125', '4 CS(1 sem)', 'Software Project Management'),
(72, 'CST-4125', '4 CT(1 sem)', 'Software Project Management'),
(73, 'CT-4132', '4 CT(1 sem)', 'Digital Design'),
(74, 'CT-4133', '4 CT(1 sem)', 'Computer Network II'),
(75, 'CT-4134', '4 CT(1 sem)', 'Embedded System I'),
(76, 'CT-4233', '4 CT(2 sem)', 'Cryptography and Network Security'),
(77, 'CT-4234', '4 CT(2 sem)', 'Embedded System Integrating IOT'),
(78, 'CT-4236', '4 CT(2 sem)', 'Cyber Security and Ethical Hacking'),
(79, 'M-1201', '1 CST(2sem)', 'Myanmar'),
(80, 'E-1201', '1 CST(2sem)', 'English'),
(81, 'P-1201', '1 CST(2sem)', 'Physics'),
(82, 'CST-1241', '1 CST(2sem)', 'Discrete Mathematics'),
(83, 'CST-1212', '1 CST(2sem)', 'Programming in C++'),
(84, 'CST-1223', '1 CST(2sem)', 'Database Fundamentals'),
(85, 'CST-1234', '1 CST(2sem)', 'Digital and Logic Design'),
(86, 'English', 'D.C.Sc Year1 (1 sem)', 'English'),
(87, 'DCS-1141', 'D.C.Sc Year1 (1 sem)', 'Mathematics'),
(88, 'DSC-1111', 'D.C.Sc Year1 (1 sem)', 'Principles of IT'),
(89, 'DCS-1151', 'D.C.Sc Year1 (1 sem)', 'HTML+CSS'),
(90, 'DCS-1121', 'D.C.Sc Year1 (1 sem)', 'Database Management System'),
(91, 'DCS-1131', 'D.C.Sc Year1 (1 sem)', 'Digital and A+'),
(92, 'English', 'D.C.Sc Year1 (2 sem)', 'English'),
(93, 'DCS-1241', 'D.C.Sc Year1 (2 sem)', 'Linear Programming'),
(94, 'DCS-1211', 'D.C.Sc Year1 (2 sem)', 'C++ programming'),
(95, 'DCS-1221', 'D.C.Sc Year1 (2 sem)', 'Advanced Database Management System'),
(96, 'DCS-1231', 'D.C.Sc Year1 (2 sem)', 'Data Com'),
(97, 'DCS-1251', 'D.C.Sc Year1 (2 sem)', 'JavaScript'),
(98, 'DCS-2121', 'D.C.Sc Year2 (1 sem)', 'Software Engineering'),
(99, 'DCS-2111', 'D.C.Sc Year2 (1 sem)', 'Java'),
(100, 'DCS-2122', 'D.C.Sc Year2 (1 sem)', 'Object Oriented Analysis and Design'),
(101, 'DCS-2112', 'D.C.Sc Year2 (1 sem)', 'Data Structure'),
(102, 'DCS-2131', 'D.C.Sc Year2 (1 sem)', 'Networking I'),
(103, 'DCS-2251', 'D.C.Sc Year2 (1 sem)', 'PHP'),
(104, 'DCS-2141', 'D.C.Sc Year2 (1 sem)', 'Mathematics'),
(105, 'English', 'D.C.Sc Year2 (1 sem)', 'English'),
(106, 'DCS-2222', 'D.C.Sc Year2 (2 sem)', 'Data Science'),
(107, 'DCS-2252', 'D.C.Sc Year2 (2 sem)', 'C# programming'),
(108, 'DCS-2231', 'D.C.Sc Year2 (2 sem)', 'Networking II'),
(109, 'DCS-2221', 'D.C.Sc Year2 (2 sem)', 'Information Security'),
(110, 'DCS-2212', 'D.C.Sc Year2 (2 sem)', 'Operating Systems'),
(111, 'DCS-2211', 'D.C.Sc Year2 (2 sem)', 'Java Programming'),
(112, 'DCS-2241', 'D.C.Sc Year2 (2 sem)', 'Mathematics'),
(113, 'English', 'D.C.Sc Year2 (2 sem)', 'English'),
(114, 'MCS-61204', 'M.C.Sc (1 sem)', 'Component Based Software Engineering'),
(115, 'MCST-61203', 'M.C.Sc (1 sem)', 'Machine Learning'),
(116, 'MCST-603', 'M.C.Sc (1 sem)', 'Virtualization Technology + Internet Of Things'),
(117, 'MCST-603', 'M.C.Tech (1 sem)', 'Virtualization Technology + Internet Of Things'),
(118, 'MCST-602', 'M.C.Sc (1 sem)', 'Social Issues and Professional Practices Ethics'),
(119, 'MCST-602', 'M.C.Tech (1 sem)', 'Social Issues and Professional Practices Ethics'),
(120, 'MCST-601', 'M.C.Sc (1 sem)', 'Mathematics Of Computing'),
(121, 'MCST-601', 'M.C.Tech (1 sem)', 'Mathematics Of Computing'),
(122, 'English', 'M.C.Sc (1 sem)', 'English'),
(123, 'English', 'M.C.Tech (1 sem)', 'English'),
(124, 'MCST-61203', 'M.C.Tech (1 sem)', 'Machine Learning'),
(125, 'MCST-61302', 'M.C.Tech (1 sem)', 'Software Defined Network'),
(126, 'MCST-601', 'M.C.Sc (2 sem)', 'Mathematics of Computing (VI) (Information Theory)'),
(127, 'MCST-601', 'M.C.Tech (2 sem)', 'Mathematics of Computing (VI) (Information Theory)'),
(128, 'MCST-602', 'M.C.Sc (2 sem)', 'Social Issues and Professional Practices(Lab)'),
(129, 'MCST-602', 'M.C.Tech (2 sem)', 'Social Issues and Professional Practices(Lab)'),
(130, 'MCST-603', 'M.C.Sc (2 sem)', 'Strategies for Emerging Technologies'),
(131, 'MCST-603', 'M.C.Tech (2 sem)', 'Strategies for Emerging Technologies'),
(132, 'MCS-62202', 'M.C.Sc (2 sem)', 'Web Engineering'),
(133, 'MCST-62205', 'M.C.Sc (2 sem)', 'Deep Learning'),
(134, 'MCST-62205', 'M.C.Tech (2 sem)', 'Deep Learning'),
(135, 'English', 'M.C.Sc (2 sem)', 'English'),
(136, 'English', 'M.C.Tech (2 sem)', 'English'),
(137, 'MCST-62305', 'M.C.Tech (2 sem)', 'Network Security and Forensic'),
(138, 'E-5101', '5 CS(1 sem)', 'English\r\n'),
(139, 'E-5101', '5 CT(1 sem)', 'English'),
(140, 'CS-5122', '5 CS(1 sem)', 'Cyber Security and Digital Forensis'),
(141, 'CS-5113', '5 CS(1 sem)', 'Natural Language Processing'),
(142, 'CS-5124-A', '5 CS(1 sem)', 'Advanced Analysis of Algorithms '),
(143, 'CS-5105', '5 CS(1 sem)', 'Strategies of Emerging Technology'),
(144, 'CS-5156', '5 CS(1 sem)', 'Enterprise Resource Planing (ERP)'),
(145, 'M-1001', '1 CST(1sem)', 'Myanmar'),
(146, 'E-1101', '1 CST(1sem)', 'English'),
(147, 'P-1001', '1 CST(1sem)', 'Physics'),
(148, 'CM-1141', '1 CST(1sem)', 'Calculus I'),
(149, 'CST-1102', '1 CST(1sem)', 'Principle of Infromation Technology'),
(150, 'CST-1123', '1 CST(1sem)', 'Basic Data Processing'),
(151, 'CST-1154', '1 CST(1sem)', 'Supporting Skill (I) HTML');

-- --------------------------------------------------------

--
-- Table structure for table `total_grades_subjects`
--

CREATE TABLE `total_grades_subjects` (
  `TGS_ID` int(30) NOT NULL,
  `STUDENT_ID` int(30) NOT NULL,
  `SYI_ID` int(30) NOT NULL,
  `SUBJECT` int(20) NOT NULL,
  `Assignment` varchar(11) NOT NULL,
  `Tutorial` varchar(10) NOT NULL,
  `Practical` varchar(10) NOT NULL,
  `Attendance` varchar(10) NOT NULL,
  `UNITS` varchar(10) NOT NULL,
  `FINAL_GRADES` varchar(10) NOT NULL,
  `Grade` varchar(10) NOT NULL,
  `Grade_Point` varchar(10) NOT NULL,
  `Grade Score` varchar(10) NOT NULL,
  `Exam` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `total_grades_subjects`
--

INSERT INTO `total_grades_subjects` (`TGS_ID`, `STUDENT_ID`, `SYI_ID`, `SUBJECT`, `Assignment`, `Tutorial`, `Practical`, `Attendance`, `UNITS`, `FINAL_GRADES`, `Grade`, `Grade_Point`, `Grade Score`, `Exam`) VALUES
(26, 7, 7, 1, '10', '10', '9', '10', '3', '98.00', 'A+', '12', '4', '56'),
(27, 7, 7, 2, '10', '10', '9', '10', '3', '98.00', 'A+', '12', '4', '56'),
(28, 7, 7, 3, '10', '10', '9', '10', '3', '98.00', 'A+', '12', '4', '56'),
(29, 7, 7, 4, '10', '10', '9', '10', '3', '98.00', 'A+', '12', '4', '56'),
(30, 7, 7, 7, '10', '10', '9', '10', '3', '98.00', 'A+', '12', '4', '56'),
(31, 7, 7, 8, '10', '10', '9', '10', '3', '98.00', 'A+', '12', '4', '56'),
(32, 7, 7, 9, '10', '10', '9', '10', '3', '98.00', 'A+', '12', '4', '56'),
(33, 12, 8, 5, '9', '9', '9', '10', '3', '96.00', 'A+', '12', '4', '56'),
(34, 12, 8, 6, '9', '9', '9', '10', '3', '96.00', 'A+', '12', '4', '56'),
(35, 12, 8, 10, '9', '9', '9', '10', '3', '96.00', 'A+', '12', '4', '56'),
(36, 12, 8, 22, '9', '9', '9', '10', '3', '96.00', 'A+', '12', '4', '56'),
(37, 12, 8, 29, '9', '9', '9', '10', '3', '96.00', 'A+', '12', '4', '56'),
(38, 13, 9, 11, '8', '10', '9', '8', '3', '63.00', 'B-', '7', '2.67', '25'),
(39, 13, 9, 13, '8', '10', '9', '8', '3', '63.00', 'B-', '7', '2.67', '25'),
(40, 13, 9, 15, '8', '10', '9', '8', '3', '63.00', 'B-', '7', '2.67', '25'),
(41, 13, 9, 20, '8', '10', '9', '8', '3', '63.00', 'B-', '7', '2.67', '25'),
(42, 13, 9, 21, '8', '10', '9', '8', '3', '63.00', 'B-', '7', '2.67', '25'),
(43, 1, 10, 12, '9', '10', '9', '10', '3', '73.00', 'B+', '9', '4', '35'),
(44, 1, 10, 14, '9', '10', '9', '10', '3', '73.00', 'B+', '9', '4', '35'),
(45, 1, 10, 16, '9', '10', '9', '10', '3', '73.00', 'B+', '9', '4', '35'),
(46, 1, 10, 17, '9', '10', '9', '10', '3', '73.00', 'B+', '9', '4', '35'),
(47, 1, 10, 18, '9', '10', '9', '10', '3', '73.00', 'B+', '9', '4', '35'),
(48, 14, 11, 13, '9', '10', '9', '10', '3', '73.00', 'B+', '9', '4', '35'),
(49, 14, 11, 11, '9', '10', '9', '10', '3', '73.00', 'B+', '9', '4', '35'),
(50, 14, 11, 15, '9', '10', '9', '10', '3', '73.00', 'B+', '9', '4', '35'),
(51, 14, 11, 20, '9', '10', '9', '10', '3', '73.00', 'B+', '9', '4', '35'),
(52, 14, 11, 21, '9', '10', '9', '10', '3', '73.00', 'B+', '9', '4', '35'),
(53, 15, 12, 11, '9', '10', '9', '10', '3', '73.00', 'B+', '9', '4', '35'),
(54, 15, 12, 13, '9', '10', '9', '10', '3', '73.00', 'B+', '9', '4', '35'),
(55, 15, 12, 15, '9', '10', '9', '10', '3', '73.00', 'B+', '9', '4', '35'),
(56, 15, 12, 20, '9', '10', '9', '10', '3', '73.00', 'B+', '9', '4', '35'),
(57, 15, 12, 21, '9', '10', '9', '10', '3', '73.00', 'B+', '9', '4', '35'),
(58, 16, 13, 30, '10', '10', '8', '10', '3', '83.00', 'A', '12', '4', '45'),
(59, 16, 13, 32, '10', '10', '8', '10', '3', '83.00', 'A', '12', '4', '45'),
(60, 16, 13, 34, '10', '10', '8', '10', '3', '83.00', 'A', '12', '4', '45'),
(61, 16, 13, 36, '10', '10', '8', '10', '3', '83.00', 'A', '12', '4', '45'),
(62, 16, 13, 38, '10', '10', '8', '10', '3', '83.00', 'A', '12', '4', '45'),
(63, 16, 13, 40, '10', '10', '8', '10', '3', '83.00', 'A', '12', '4', '45'),
(64, 17, 14, 1, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(65, 17, 14, 2, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(66, 17, 14, 3, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(67, 17, 14, 7, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(68, 21, 15, 43, '8', '7', '9', '8', '3', '77.00', 'A-', '10', '4', '45'),
(69, 21, 15, 44, '8', '7', '9', '8', '3', '77.00', 'A-', '10', '4', '45'),
(70, 21, 15, 45, '8', '7', '9', '8', '3', '77.00', 'A-', '10', '4', '45'),
(71, 21, 15, 46, '8', '7', '9', '8', '3', '77.00', 'A-', '10', '4', '45'),
(72, 21, 15, 47, '8', '7', '9', '8', '3', '77.00', 'A-', '10', '4', '45'),
(73, 21, 15, 49, '8', '7', '9', '8', '3', '77.00', 'A-', '10', '4', '45'),
(74, 22, 16, 30, '8', '7', '9', '8', '3', '77.00', 'A-', '10', '4', '45'),
(75, 22, 16, 32, '8', '7', '9', '8', '3', '77.00', 'A-', '10', '4', '45'),
(76, 22, 16, 34, '8', '7', '9', '8', '3', '77.00', 'A-', '10', '4', '45'),
(77, 22, 16, 36, '8', '7', '9', '8', '3', '77.00', 'A-', '10', '4', '45'),
(78, 22, 16, 38, '8', '7', '9', '8', '3', '77.00', 'A-', '10', '4', '45'),
(79, 22, 16, 40, '8', '7', '9', '8', '3', '77.00', 'A-', '10', '4', '45'),
(80, 22, 17, 11, '8', '9', '6', '6', '3', '74.00', 'B+', '9', '4', '45'),
(81, 22, 17, 13, '8', '9', '6', '6', '3', '74.00', 'B+', '9', '4', '45'),
(82, 22, 17, 15, '8', '9', '6', '6', '3', '74.00', 'B+', '9', '4', '45'),
(83, 22, 17, 20, '8', '9', '6', '6', '3', '74.00', 'B+', '9', '4', '45'),
(84, 22, 17, 21, '8', '9', '6', '6', '3', '74.00', 'B+', '9', '4', '45'),
(85, 23, 18, 30, '8', '8', '9', '9', '3', '85.00', 'A', '12', '4', '51'),
(86, 23, 18, 32, '8', '8', '9', '9', '3', '85.00', 'A', '12', '4', '51'),
(87, 23, 18, 34, '8', '8', '9', '9', '3', '85.00', 'A', '12', '4', '51'),
(88, 23, 18, 36, '8', '8', '9', '9', '3', '85.00', 'A', '12', '4', '51'),
(89, 23, 18, 38, '8', '8', '9', '9', '3', '85.00', 'A', '12', '4', '51'),
(90, 23, 18, 40, '8', '8', '9', '9', '3', '85.00', 'A', '12', '4', '51'),
(91, 23, 19, 11, '8', '9', '6', '6', '3', '74.00', 'B+', '9', '4', '45'),
(92, 23, 19, 13, '8', '9', '6', '6', '3', '74.00', 'B+', '9', '4', '45'),
(93, 23, 19, 15, '8', '9', '6', '6', '3', '74.00', 'B+', '9', '4', '45'),
(94, 23, 19, 20, '8', '9', '6', '6', '3', '74.00', 'B+', '9', '4', '45'),
(95, 23, 19, 21, '8', '9', '6', '6', '3', '74.00', 'B+', '9', '4', '45'),
(96, 37, 20, 30, '9', '8', '8', '8', '3', '73.00', 'B+', '9', '4', '40'),
(97, 37, 20, 32, '9', '8', '8', '8', '3', '73.00', 'B+', '9', '4', '40'),
(98, 37, 20, 34, '9', '8', '8', '8', '3', '73.00', 'B+', '9', '4', '40'),
(99, 37, 20, 36, '9', '8', '8', '8', '3', '73.00', 'B+', '9', '4', '40'),
(100, 37, 20, 38, '9', '8', '8', '8', '3', '73.00', 'B+', '9', '4', '40'),
(101, 37, 20, 40, '9', '8', '8', '8', '3', '73.00', 'B+', '9', '4', '40'),
(102, 24, 21, 43, '8', '10', '10', '10', '3', '78.00', 'A-', '10', '4', '40'),
(103, 24, 21, 44, '8', '10', '10', '10', '3', '78.00', 'A-', '10', '4', '40'),
(104, 24, 21, 45, '8', '10', '10', '10', '3', '78.00', 'A-', '10', '4', '40'),
(105, 24, 21, 46, '8', '10', '10', '10', '3', '78.00', 'A-', '10', '4', '40'),
(106, 24, 21, 48, '8', '10', '10', '10', '3', '78.00', 'A-', '10', '4', '40'),
(107, 24, 21, 49, '8', '10', '10', '10', '3', '78.00', 'A-', '10', '4', '40'),
(108, 26, 22, 43, '8', '10', '10', '10', '3', '78.00', 'A-', '10', '4', '40'),
(109, 26, 22, 44, '8', '10', '10', '10', '3', '78.00', 'A-', '10', '4', '40'),
(110, 26, 22, 45, '8', '10', '10', '10', '3', '78.00', 'A-', '10', '4', '40'),
(111, 26, 22, 46, '8', '10', '10', '10', '3', '78.00', 'A-', '10', '4', '40'),
(112, 26, 22, 48, '8', '10', '10', '10', '3', '78.00', 'A-', '10', '4', '40'),
(113, 26, 22, 49, '8', '10', '10', '10', '3', '78.00', 'A-', '10', '4', '40'),
(114, 27, 23, 43, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(115, 27, 23, 44, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(116, 27, 23, 45, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(117, 27, 23, 46, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(118, 27, 23, 48, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(119, 27, 23, 49, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(120, 28, 24, 43, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(121, 28, 24, 44, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(122, 28, 24, 45, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(123, 28, 24, 46, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(124, 28, 24, 48, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(125, 28, 24, 49, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(126, 25, 25, 43, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(127, 25, 25, 44, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(128, 25, 25, 45, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(129, 25, 25, 46, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(130, 25, 25, 47, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(131, 25, 25, 49, '10', '10', '10', '10', '3', '80.00', 'A', '12', '4', '40'),
(132, 30, 26, 43, '1', '1', '1', '1', '3', '8', 'A', '1', '4', '4'),
(133, 30, 26, 44, '0', '0', '0', '0', '', '0', '', '2', '', '0'),
(134, 30, 26, 45, '', '', '', '', '', '.', '', '', '', ''),
(135, 30, 26, 46, '', '', '', '', '', '0', '', '', '', ''),
(136, 30, 26, 49, '', '', '', '', '', '0', '', '', '', ''),
(137, 30, 26, 48, '', '', '', '', '', '', '', '', '', ''),
(138, 31, 27, 43, '1', '1', '1', '1', '3', '8', 'A', '1', '4', '4'),
(139, 31, 27, 44, '0', '0', '0', '0', '', '5', '', '2', '', '5'),
(140, 31, 27, 45, '', '', '', '', '', '.', '', '', '', ''),
(141, 31, 27, 46, '', '', '', '', '', '0', '', '', '', ''),
(142, 31, 27, 49, '', '', '', '', '', '0', '', '', '', ''),
(143, 33, 28, 43, '9', '9', '9', '1', '3', '8', 'A', '1', '4', '4'),
(144, 33, 28, 44, '', '', '', '0', '', '2', '', '2', '', '5'),
(145, 33, 28, 45, '', '', '', '', '', '.', '', '', '', ''),
(146, 33, 28, 46, '', '', '', '', '', '0', '', '', '', ''),
(147, 33, 28, 47, '', '', '', '', '', '0', '', '', '', ''),
(148, 33, 28, 49, '', '', '', '', '', '', '', '', '', ''),
(161, 32, 31, 43, '9', '9', '9', '10', '3', '82.00', 'A', '12', '4', '45'),
(162, 32, 31, 44, '9', '9', '9', '10', '3', '82.00', 'A', '12', '4', '45'),
(163, 32, 31, 45, '9', '9', '9', '10', '3', '82.00', 'A', '12', '4', '45'),
(164, 32, 31, 46, '9', '9', '9', '10', '3', '82.00', 'A', '12', '4', '45'),
(165, 32, 31, 47, '9', '9', '9', '10', '3', '82.00', 'A', '12', '4', '45'),
(166, 32, 31, 49, '9', '9', '9', '10', '3', '82.00', 'A', '12', '4', '45'),
(167, 39, 32, 43, '9', '10', '8', '8', '3', '82.00', 'A', '12', '4', '45'),
(168, 39, 32, 44, '9', '10', '8', '8', '3', '82.00', 'A', '12', '4', '45'),
(169, 39, 32, 45, '9', '10', '8', '8', '3', '82.00', 'A', '12', '4', '45'),
(170, 39, 32, 46, '9', '10', '8', '8', '3', '82.00', 'A', '12', '4', '45'),
(171, 39, 32, 47, '9', '10', '8', '8', '3', '82.00', 'A', '12', '4', '45'),
(172, 39, 32, 49, '9', '10', '8', '8', '3', '82.00', 'A', '12', '4', '45'),
(173, 34, 33, 30, '9', '10', '8', '8', '3', '82.00', 'A', '12', '4', '45'),
(174, 34, 33, 32, '9', '10', '8', '8', '3', '82.00', 'A', '12', '4', '45'),
(175, 34, 33, 34, '9', '10', '8', '8', '3', '82.00', 'A', '12', '4', '45'),
(176, 34, 33, 36, '9', '10', '8', '8', '3', '82.00', 'A', '12', '4', '45'),
(177, 34, 33, 38, '9', '10', '8', '8', '3', '82.00', 'A', '12', '4', '45'),
(178, 34, 33, 40, '9', '10', '8', '8', '3', '82.00', 'A', '12', '4', '45'),
(185, 40, 35, 43, '', '', '', '', '', '82.00', '', '', '', ''),
(186, 40, 35, 44, '', '', '', '', '', '82.00', '', '', '', ''),
(187, 40, 35, 45, '', '', '', '', '', '82.00', '', '', '', ''),
(188, 40, 35, 46, '', '', '', '', '', '82.00', '', '', '', ''),
(189, 40, 35, 47, '', '', '', '', '', '82.00', '', '', '', ''),
(190, 40, 35, 49, '', '', '', '', '', '82.00', '', '', '', ''),
(191, 41, 36, 43, '9', '10', '8', '8', '3', '8', 'A', '12', '4', '45'),
(192, 41, 36, 44, '', '', '', '', '', '2', '', '', '', ''),
(193, 41, 36, 45, '', '', '', '', '', '.', '', '', '', ''),
(194, 41, 36, 46, '', '', '', '', '', '0', '', '', '', ''),
(195, 41, 36, 47, '', '', '', '', '', '0', '', '', '', ''),
(196, 41, 36, 49, '', '', '', '', '', '', '', '', '', ''),
(197, 42, 37, 43, 'Array', 'Array', 'Array', 'Array', 'Array', '82.00', 'A', 'Array', 'Array', 'Array'),
(198, 42, 37, 44, 'Array', 'Array', 'Array', 'Array', 'Array', '82.00', 'A', 'Array', 'Array', 'Array'),
(199, 42, 37, 45, 'Array', 'Array', 'Array', 'Array', 'Array', '82.00', 'A', 'Array', 'Array', 'Array'),
(200, 42, 37, 46, 'Array', 'Array', 'Array', 'Array', 'Array', '82.00', 'A', 'Array', 'Array', 'Array'),
(201, 42, 37, 47, 'Array', 'Array', 'Array', 'Array', 'Array', '82.00', 'A', 'Array', 'Array', 'Array'),
(202, 42, 37, 49, 'Array', 'Array', 'Array', 'Array', 'Array', '82.00', 'A', 'Array', 'Array', 'Array'),
(203, 43, 38, 43, '9', '9', '9', '10', '3', '82.00', 'A', '12', '4', '45'),
(204, 43, 38, 44, '9', '9', '9', '10', '3', '82.00', 'A', '12', '4', '45'),
(205, 43, 38, 45, '9', '9', '9', '10', '3', '82.00', 'A', '12', '4', '45'),
(206, 43, 38, 46, '9', '9', '9', '10', '3', '82.00', 'A', '12', '4', '45'),
(207, 43, 38, 47, '9', '9', '9', '10', '3', '82.00', 'A', '12', '4', '45'),
(208, 43, 38, 49, '9', '9', '9', '10', '3', '82.00', 'A', '12', '4', '45'),
(209, 44, 39, 43, '9', '9', '9', '1', '3', '8', 'A', '1', '4', '4'),
(210, 44, 39, 44, '', '', '', '0', '', '2', '', '2', '', '5'),
(211, 44, 39, 45, '', '', '', '', '', '.', '', '', '', ''),
(212, 44, 39, 46, '', '', '', '', '', '0', '', '', '', ''),
(213, 44, 39, 47, '', '', '', '', '', '0', '', '', '', ''),
(214, 44, 39, 49, '', '', '', '', '', '', '', '', '', ''),
(215, 45, 40, 43, '9', '9', '9', '1', '3', '8', 'A', '1', '4', '4'),
(216, 45, 40, 44, '', '', '', '0', '', '2', '', '2', '', '5'),
(217, 45, 40, 45, '', '', '', '', '', '.', '', '', '', ''),
(218, 45, 40, 46, '', '', '', '', '', '0', '', '', '', ''),
(219, 45, 40, 47, '', '', '', '', '', '0', '', '', '', ''),
(220, 45, 40, 49, '', '', '', '', '', '', '', '', '', ''),
(221, 46, 41, 43, '8', '9', '9', '9', '3', '90.00', 'A+', '12', '4', '55'),
(222, 46, 41, 44, '8', '9', '9', '9', '3', '90.00', 'A+', '12', '4', '55'),
(223, 46, 41, 45, '8', '9', '9', '9', '3', '90.00', 'A+', '12', '4', '55'),
(224, 46, 41, 46, '8', '9', '9', '9', '3', '90.00', 'A+', '12', '4', '55'),
(225, 46, 41, 47, '8', '9', '9', '9', '3', '90.00', 'A+', '12', '4', '55'),
(226, 46, 41, 49, '8', '9', '9', '9', '3', '90.00', 'A+', '12', '4', '55'),
(233, 48, 43, 43, '8', '9', '9', '9', '3', '90.00', 'A+', '12', '4', '55'),
(234, 48, 43, 44, '8', '9', '9', '9', '3', '90.00', 'A+', '12', '4', '55'),
(235, 48, 43, 45, '8', '9', '9', '9', '3', '90.00', 'A+', '12', '4', '55'),
(236, 48, 43, 46, '8', '9', '9', '9', '3', '90.00', 'A+', '12', '4', '55'),
(237, 48, 43, 47, '8', '9', '9', '9', '3', '90.00', 'A+', '12', '4', '55'),
(238, 48, 43, 49, '8', '9', '9', '9', '3', '90.00', 'A+', '12', '4', '55'),
(239, 49, 44, 43, '8', '9', '9', '9', '3', '90.00', 'A+', '12', '4', '55'),
(240, 49, 44, 44, '8', '9', '9', '9', '3', '90.00', 'A+', '12', '4', '55'),
(241, 49, 44, 45, '8', '9', '9', '9', '3', '90.00', 'A+', '12', '4', '55'),
(242, 49, 44, 46, '8', '9', '9', '9', '3', '90.00', 'A+', '12', '4', '55'),
(243, 49, 44, 47, '8', '9', '9', '9', '3', '90.00', 'A+', '12', '4', '55'),
(244, 49, 44, 49, '8', '9', '9', '9', '3', '90.00', 'A+', '12', '4', '55'),
(245, 50, 45, 43, '8', '8', '8', '8', '3', '39.00', 'F', '3', '4', '7'),
(246, 50, 45, 44, '8', '8', '8', '8', '3', '39.00', 'F', '3', '4', '7'),
(247, 50, 45, 45, '8', '8', '8', '8', '3', '39.00', 'F', '3', '4', '7'),
(248, 50, 45, 46, '8', '8', '8', '8', '3', '39.00', 'F', '3', '4', '7'),
(249, 50, 45, 47, '8', '8', '8', '8', '3', '39.00', 'F', '3', '4', '7'),
(250, 50, 45, 49, '8', '8', '8', '8', '3', '39.00', 'F', '3', '4', '7'),
(251, 51, 46, 43, '8', '8', '8', '8', '3', '5', 'C', '6', '4', '2'),
(252, 51, 46, 44, '', '', '', '', '', '9', '+', '', '', '7'),
(253, 51, 46, 45, '', '', '', '', '', '.', '', '', '', ''),
(254, 51, 46, 46, '', '', '', '', '', '0', '', '', '', ''),
(255, 51, 46, 47, '', '', '', '', '', '0', '', '', '', ''),
(256, 51, 46, 49, '', '', '', '', '', '', '', '', '', ''),
(257, 52, 47, 43, '8', '8', '8', '8', '3', '5', 'C', '6', '4', '2'),
(258, 52, 47, 44, '', '', '', '', '', '9', '+', '', '', '7'),
(259, 52, 47, 45, '', '', '', '', '', '.', '', '', '', ''),
(260, 52, 47, 46, '', '', '', '', '', '0', '', '', '', ''),
(261, 52, 47, 47, '', '', '', '', '', '0', '', '', '', ''),
(262, 52, 47, 49, '', '', '', '', '', '', '', '', '', ''),
(263, 53, 48, 0, '8', '8', '8', '8', '3', '46.00', 'D', '4', '4', '14'),
(264, 53, 48, 0, '8', '8', '8', '8', '3', '46.00', 'D', '4', '4', '14'),
(265, 53, 48, 0, '8', '8', '8', '8', '3', '46.00', 'D', '4', '4', '14'),
(266, 53, 48, 0, '8', '8', '8', '8', '3', '46.00', 'D', '4', '4', '14'),
(267, 53, 48, 0, '8', '8', '8', '8', '3', '46.00', 'D', '4', '4', '14'),
(268, 53, 48, 0, '8', '8', '8', '8', '3', '46.00', 'D', '4', '4', '14'),
(269, 54, 49, 49, '8', '8', '8', '8', '3', '46.00', 'D', '4', '4', '14'),
(270, 54, 49, 48, '8', '8', '8', '8', '3', '46.00', 'D', '4', '4', '14'),
(271, 54, 49, 46, '8', '8', '8', '8', '3', '46.00', 'D', '4', '4', '14'),
(272, 54, 49, 45, '8', '8', '8', '8', '3', '46.00', 'D', '4', '4', '14'),
(273, 54, 49, 44, '8', '8', '8', '8', '3', '46.00', 'D', '4', '4', '14'),
(274, 54, 49, 43, '8', '8', '8', '8', '3', '46.00', 'D', '4', '4', '14'),
(275, 55, 50, 43, '8', '8', '8', '8', '3', '4', 'D', '4', '4', '1'),
(276, 55, 50, 44, '', '', '', '', '', '6', '', '', '', '4'),
(277, 55, 50, 45, '', '', '', '', '', '.', '', '', '', ''),
(278, 55, 50, 46, '', '', '', '', '', '0', '', '', '', ''),
(279, 55, 50, 47, '', '', '', '', '', '0', '', '', '', ''),
(280, 55, 50, 49, '', '', '', '', '', '', '', '', '', ''),
(281, 56, 51, 43, '9', '9', '9', '5', '3', '7', 'A', '1', '4', '4'),
(282, 56, 51, 44, '', '', '', '', '', '7', '-', '0', '', '5'),
(283, 56, 51, 45, '', '', '', '', '', '.', '', '', '', ''),
(284, 56, 51, 46, '', '', '', '', '', '0', '', '', '', ''),
(285, 56, 51, 47, '', '', '', '', '', '0', '', '', '', ''),
(286, 56, 51, 49, '', '', '', '', '', '', '', '', '', ''),
(287, 57, 52, 43, '8', '5', '8', '8', '3', '88.00', 'A', '12', '4', '59'),
(288, 57, 52, 44, '9', '10', '8', '8', '3', '90.00', 'A+', '12', '4', '55'),
(289, 57, 52, 45, '8', '5', '8', '8', '3', '59.00', 'C+', '6', '4', '30'),
(290, 57, 52, 46, '9', '5', '8', '8', '3', '75.00', 'A-', '10', '4', '45'),
(291, 57, 52, 47, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(292, 57, 52, 49, '8', '10', '8', '8', '3', '75.00', 'A-', '10', '4', '41'),
(293, 58, 53, 30, '8', '5', '8', '8', '3', '88.00', 'A', '12', '4', '59'),
(294, 58, 53, 32, '9', '10', '8', '8', '3', '90.00', 'A+', '12', '4', '55'),
(295, 58, 53, 34, '8', '5', '8', '8', '3', '59.00', 'C+', '6', '4', '30'),
(296, 58, 53, 36, '9', '5', '8', '8', '3', '75.00', 'A-', '10', '4', '45'),
(297, 58, 53, 38, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(298, 58, 53, 40, '8', '10', '8', '8', '3', '75.00', 'A-', '10', '4', '41'),
(299, 58, 54, 11, '8', '5', '8', '8', '3', '88.00', 'A', '12', '4', '59'),
(300, 58, 54, 13, '9', '10', '8', '8', '3', '90.00', 'A+', '12', '4', '55'),
(301, 58, 54, 15, '8', '5', '8', '8', '3', '59.00', 'C+', '6', '4', '30'),
(302, 58, 54, 20, '9', '5', '8', '8', '3', '75.00', 'A-', '10', '4', '45'),
(303, 58, 54, 21, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(304, 59, 55, 43, '8', '5', '8', '8', '3', '88.00', 'A', '12', '4', '59'),
(305, 59, 55, 44, '9', '10', '8', '8', '3', '90.00', 'A+', '12', '4', '55'),
(306, 59, 55, 45, '8', '5', '8', '8', '3', '59.00', 'C+', '6', '4', '30'),
(307, 59, 55, 46, '9', '5', '8', '8', '3', '75.00', 'A-', '10', '4', '45'),
(308, 59, 55, 48, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(309, 59, 55, 49, '9', '8', '8', '8', '3', '62.00', 'B-', '7', '4', '29'),
(310, 60, 56, 145, '8', '5', '8', '8', '3', '88.00', 'A', '12', '4', '59'),
(311, 60, 56, 146, '9', '10', '8', '8', '3', '90.00', 'A+', '12', '4', '55'),
(312, 60, 56, 147, '8', '5', '8', '8', '3', '59.00', 'C+', '6', '4', '30'),
(313, 60, 56, 148, '9', '5', '8', '8', '3', '75.00', 'A-', '10', '4', '45'),
(314, 60, 56, 149, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(315, 60, 56, 150, '9', '8', '8', '8', '3', '62.00', 'B-', '7', '4', '29'),
(316, 60, 56, 151, '8', '7', '8', '9', '3', '77.00', 'A-', '10', '4', '45'),
(317, 60, 57, 79, '8', '5', '8', '8', '3', '88.00', 'A', '12', '4', '59'),
(318, 60, 57, 80, '9', '10', '8', '8', '3', '80.00', 'A', '12', '4', '45'),
(319, 60, 57, 81, '8', '5', '8', '8', '3', '64.00', 'B-', '7', '4', '35'),
(320, 60, 57, 82, '9', '5', '8', '8', '3', '60.00', 'B-', '7', '4', '30'),
(321, 60, 57, 83, '8', '5', '8', '8', '3', '80.00', 'A', '12', '4', '51'),
(322, 60, 57, 84, '9', '8', '8', '8', '3', '78.00', 'A-', '10', '4', '45'),
(323, 60, 57, 85, '8', '7', '8', '9', '3', '67.00', 'B', '8', '4', '35'),
(324, 61, 58, 145, '8', '5', '8', '8', '3', '88.00', 'A', '12', '4', '59'),
(325, 61, 58, 146, '9', '10', '8', '8', '3', '80.00', 'A', '12', '4', '45'),
(326, 61, 58, 147, '8', '5', '8', '8', '3', '64.00', 'B-', '7', '4', '35'),
(327, 61, 58, 148, '9', '5', '8', '8', '3', '60.00', 'B-', '7', '4', '30'),
(328, 61, 58, 149, '8', '5', '8', '8', '3', '80.00', 'A', '12', '4', '51'),
(329, 61, 58, 150, '9', '8', '8', '8', '3', '78.00', 'A-', '10', '4', '45'),
(330, 61, 58, 151, '8', '7', '8', '9', '3', '67.00', 'B', '8', '4', '35'),
(331, 60, 59, 30, '8', '5', '8', '8', '3', '88.00', 'A', '12', '4', '59'),
(332, 60, 59, 32, '9', '10', '8', '8', '3', '80.00', 'A', '12', '4', '45'),
(333, 60, 59, 34, '8', '5', '8', '8', '3', '64.00', 'B-', '7', '4', '35'),
(334, 60, 59, 36, '9', '5', '8', '8', '3', '60.00', 'B-', '7', '4', '30'),
(335, 60, 59, 38, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(336, 60, 59, 40, '9', '8', '8', '8', '3', '68.00', 'B', '8', '4', '35'),
(337, 60, 60, 11, '8', '5', '8', '8', '3', '88.00', 'A', '12', '4', '59'),
(338, 60, 60, 13, '9', '10', '8', '8', '3', '85.00', 'A', '12', '4', '50'),
(339, 60, 60, 15, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(340, 60, 60, 20, '9', '5', '8', '8', '3', '68.00', 'B', '8', '4', '38'),
(341, 60, 60, 21, '8', '5', '8', '8', '3', '64.00', 'B-', '7', '4', '35'),
(342, 60, 61, 1, '8', '5', '8', '8', '3', '79.00', 'A-', '10', '4', '50'),
(343, 60, 61, 2, '9', '10', '8', '8', '3', '85.00', 'A', '12', '4', '50'),
(344, 60, 61, 3, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(345, 60, 61, 4, '9', '5', '8', '8', '3', '65.00', 'B', '8', '4', '35'),
(346, 60, 61, 7, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(347, 60, 61, 8, '9', '8', '8', '8', '3', '78.00', 'A-', '10', '4', '45'),
(348, 60, 61, 9, '8', '9', '8', '9', '3', '79.00', 'A-', '10', '4', '45'),
(349, 60, 62, 50, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(350, 60, 62, 52, '9', '10', '8', '8', '3', '85.00', 'A', '12', '4', '50'),
(351, 60, 62, 54, '8', '5', '8', '8', '3', '84.00', 'A', '12', '4', '55'),
(352, 60, 62, 56, '9', '5', '8', '8', '3', '75.00', 'A-', '10', '4', '45'),
(353, 60, 62, 57, '8', '5', '8', '8', '3', '59.00', 'C+', '6', '4', '30'),
(354, 60, 62, 59, '9', '8', '8', '8', '3', '83.00', 'A', '12', '4', '50'),
(355, 60, 62, 61, '8', '9', '8', '9', '3', '89.00', 'A', '12', '4', '55'),
(356, 60, 63, 64, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(357, 60, 63, 66, '9', '10', '8', '8', '3', '90.00', 'A+', '12', '4', '55'),
(358, 60, 63, 68, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(359, 60, 63, 69, '9', '5', '8', '8', '3', '75.00', 'A-', '10', '4', '45'),
(360, 60, 63, 70, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(361, 60, 63, 71, '9', '8', '8', '8', '3', '88.00', 'A', '12', '4', '55'),
(362, 60, 64, 43, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(363, 60, 64, 44, '9', '10', '8', '8', '3', '90.00', 'A+', '12', '4', '55'),
(364, 60, 64, 45, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(365, 60, 64, 46, '9', '5', '8', '8', '3', '75.00', 'A-', '10', '4', '45'),
(366, 60, 64, 48, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(367, 60, 64, 49, '9', '8', '8', '8', '3', '88.00', 'A', '12', '4', '55'),
(368, 61, 65, 79, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(369, 61, 65, 80, '9', '10', '8', '8', '3', '90.00', 'A+', '12', '4', '55'),
(370, 61, 65, 81, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(371, 61, 65, 82, '9', '5', '8', '8', '3', '75.00', 'A-', '10', '4', '45'),
(372, 61, 65, 83, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(373, 61, 65, 84, '9', '8', '8', '8', '3', '88.00', 'A', '12', '4', '55'),
(374, 61, 65, 85, '8', '9', '8', '8', '3', '68.00', 'B', '8', '4', '35'),
(375, 61, 66, 30, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(376, 61, 66, 32, '9', '10', '8', '8', '3', '90.00', 'A+', '12', '4', '55'),
(377, 61, 66, 34, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(378, 61, 66, 36, '9', '5', '8', '8', '3', '75.00', 'A-', '10', '4', '45'),
(379, 61, 66, 38, '8', '5', '8', '8', '3', '74.00', 'B+', '9', '4', '45'),
(380, 61, 66, 40, '9', '8', '8', '8', '3', '88.00', 'A', '12', '4', '55');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `USER_ID` int(11) NOT NULL,
  `LASTNAME` varchar(30) NOT NULL,
  `FIRSTNAME` varchar(30) NOT NULL,
  `USER` text NOT NULL,
  `PASSWORD` text NOT NULL,
  `USER_TYPE` varchar(15) NOT NULL,
  `stdid` varchar(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`USER_ID`, `LASTNAME`, `FIRSTNAME`, `USER`, `PASSWORD`, `USER_TYPE`, `stdid`) VALUES
(1, 'Khin', 'AdminSandar', 'admin', '21232f297a57a5a743894a0e4a801fc3', 'ADMINISTRATOR', '0'),
(2, 'Han', 'Hey', 'ayehan', '81dc9bdb52d04dc20036dbd8313ed055', 'Student', '0'),
(7, 'Sandar', 'Su', 'susandar', '049ed2a138d0ffb6a49940add0884bca', 'ADMINISTRATOR', '0'),
(8, 'Ei Wai', 'Hnin', 'hnin', '81dc9bdb52d04dc20036dbd8313ed055', 'Student', '0'),
(9, 'Cherry', 'Hnin', 'hnincherry', '76c8c6a9a701999cf65efbd4567d1a79', 'ADMINISTRATOR', '0'),
(10, 'Yi', 'Shwe', 'shwe', '81dc9bdb52d04dc20036dbd8313ed055', 'ADMINISTRATOR', '0'),
(11, 'Yee Myint Myat', 'Shwe', 'shin', '81dc9bdb52d04dc20036dbd8313ed055', 'Student', '0'),
(12, 'Phyu', 'May Zin', 'mayzinphyu', '81dc9bdb52d04dc20036dbd8313ed055', 'Student', '24'),
(13, 'Purtil', 'laxmi', 'laxmi', '81dc9bdb52d04dc20036dbd8313ed055', 'Student', '0'),
(14, 'Su', 'Su', 'user', '81dc9bdb52d04dc20036dbd8313ed055', 'Student', '0'),
(15, 'Kyaw', 'Su Sandar', 'su', '81dc9bdb52d04dc20036dbd8313ed055', 'Student', '0'),
(16, 'Kyaw', 'Su Sandar', 'su', '81dc9bdb52d04dc20036dbd8313ed055', 'Student', '22'),
(17, 'Su', 'Su ', 'susu', '81dc9bdb52d04dc20036dbd8313ed055', 'Student', '0'),
(18, 'Su', 'Su ', 'susu', '81dc9bdb52d04dc20036dbd8313ed055', 'Student', '22'),
(19, 'myat han', 'Myo myo', 'myomyat', '81dc9bdb52d04dc20036dbd8313ed055', 'Student', '37'),
(20, 'Hein Thu1', 'Myat ', 'myatheinthu1', '827ccb0eea8a706c4c34a16891f84e7b', 'Student', 'UTC-23345'),
(21, 'Hein Thu', 'Myat ', 'myatheinthu', '81dc9bdb52d04dc20036dbd8313ed055', 'Student', 'UTC-23345'),
(22, 'Moe', 'Yin Yin', 'yinyinmoe', '81dc9bdb52d04dc20036dbd8313ed055', 'Student', 'UTC-00003'),
(23, 'Kham htin', 'Nang', 'khamhtin', '81dc9bdb52d04dc20036dbd8313ed055', 'Student', 'UTC-000033'),
(24, 'Kham Moe Oo', 'Nang', 'nangkhammoeoo', '81dc9bdb52d04dc20036dbd8313ed055', 'Student', 'UTC-000034'),
(25, 'Myat Sithu', 'Nang Hsu', 'sumyat', '81dc9bdb52d04dc20036dbd8313ed055', 'Student', 'UTC-00005'),
(26, 'Myat Sithu1', 'Nang Hsu', 'sumyat1', '827ccb0eea8a706c4c34a16891f84e7b', 'Student', 'UTC-23345'),
(27, 'Myat Sithu', 'Nang Hsu', 'susu', '827ccb0eea8a706c4c34a16891f84e7b', 'Student', 'UTC-99501');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `advisers`
--
ALTER TABLE `advisers`
  ADD PRIMARY KEY (`adviser_id`);

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`ATT_ID`);

--
-- Indexes for table `data_b`
--
ALTER TABLE `data_b`
  ADD PRIMARY KEY (`db_id`);

--
-- Indexes for table `data_base`
--
ALTER TABLE `data_base`
  ADD PRIMARY KEY (`db_id`);

--
-- Indexes for table `grade`
--
ALTER TABLE `grade`
  ADD PRIMARY KEY (`grade_id`);

--
-- Indexes for table `grades_per_subject`
--
ALTER TABLE `grades_per_subject`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `history_log`
--
ALTER TABLE `history_log`
  ADD PRIMARY KEY (`log_id`);

--
-- Indexes for table `program`
--
ALTER TABLE `program`
  ADD PRIMARY KEY (`PROGRAM_ID`);

--
-- Indexes for table `promotion_candidates`
--
ALTER TABLE `promotion_candidates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `school_year`
--
ALTER TABLE `school_year`
  ADD PRIMARY KEY (`SY_ID`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`STUDENT_ID`);

--
-- Indexes for table `student_info`
--
ALTER TABLE `student_info`
  ADD PRIMARY KEY (`STUDENT_ID`);

--
-- Indexes for table `student_int_info`
--
ALTER TABLE `student_int_info`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `student_year_info`
--
ALTER TABLE `student_year_info`
  ADD PRIMARY KEY (`SYI_ID`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`SUBJECT_ID`);

--
-- Indexes for table `total_grades_subjects`
--
ALTER TABLE `total_grades_subjects`
  ADD PRIMARY KEY (`TGS_ID`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`USER_ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `advisers`
--
ALTER TABLE `advisers`
  MODIFY `adviser_id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `ATT_ID` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `data_b`
--
ALTER TABLE `data_b`
  MODIFY `db_id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `data_base`
--
ALTER TABLE `data_base`
  MODIFY `db_id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `grade`
--
ALTER TABLE `grade`
  MODIFY `grade_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `grades_per_subject`
--
ALTER TABLE `grades_per_subject`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `history_log`
--
ALTER TABLE `history_log`
  MODIFY `log_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=876;

--
-- AUTO_INCREMENT for table `program`
--
ALTER TABLE `program`
  MODIFY `PROGRAM_ID` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `promotion_candidates`
--
ALTER TABLE `promotion_candidates`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `school_year`
--
ALTER TABLE `school_year`
  MODIFY `SY_ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `STUDENT_ID` int(50) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_info`
--
ALTER TABLE `student_info`
  MODIFY `STUDENT_ID` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- AUTO_INCREMENT for table `student_int_info`
--
ALTER TABLE `student_int_info`
  MODIFY `ID` int(30) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_year_info`
--
ALTER TABLE `student_year_info`
  MODIFY `SYI_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `SUBJECT_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=152;

--
-- AUTO_INCREMENT for table `total_grades_subjects`
--
ALTER TABLE `total_grades_subjects`
  MODIFY `TGS_ID` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=381;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `USER_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
