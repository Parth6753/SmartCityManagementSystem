-- Smart City Management System - SQL Schema & Dummy Seed Data
-- Based on SmartCityManagementSystem/smart_city_sql.sql
-- Contains:
--   * 4 Tables: officer (20 rows), user (50 rows), complaints (10 rows), evidence (5 rows)
--   * Indexes, AUTO_INCREMENT, and Foreign Key Constraints
--   * 13 Stored Procedures
--   * 2 Triggers

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COcomplaintscomplaintsLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `smart_city_management`
--
CREATE DATABASE IF NOT EXISTS `smart_city_management` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `smart_city_management`;

-- Clean up existing objects in dependency order for idempotent import
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS `evidence`;
DROP TABLE IF EXISTS `complaints`;
DROP TABLE IF EXISTS `user`;
DROP TABLE IF EXISTS `officer`;
SET FOREIGN_KEY_CHECKS = 1;

-- --------------------------------------------------------

--
-- Table structure for table `officer`
--

CREATE TABLE `officer` (
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `category` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `officer` (20 rows)
--

INSERT INTO `officer` (`username`, `password`, `category`) VALUES
('rajesh_desai', 'Rajesh@123', 'electricity'),
('sneha_kulkarni', 'Sneha@123', 'electricity'),
('vikram_thakur', 'Vikram@123', 'electricity'),
('ananya_yadav', 'Ananya@123', 'electricity'),
('siddharth_patel', 'Siddharth@123', 'water'),
('meera_joshi', 'Meera@123', 'water'),
('devendra_ghosh', 'Devendra@123', 'water'),
('kavita_gupta', 'Kavita@123', 'water'),
('prakash_rao', 'Prakash@123', 'drainage'),
('rohan_verma', 'Rohan@123', 'drainage'),
('sunita_bhatt', 'Sunita@123', 'drainage'),
('mahesh_solanki', 'Mahesh@123', 'drainage'),
('amit_mehta', 'Amit@123', 'road maintanence'),
('bhavesh_singh', 'Bhavesh@123', 'road maintanence'),
('chetan_parmar', 'Chetan@123', 'road maintanence'),
('nisha_chauhan', 'Nisha@123', 'road maintanence'),
('deepak_sharma', 'Deepak@123', 'other'),
('rekha_iyer', 'Rekha@123', 'other'),
('harsh_trivedi', 'Harsh@123', 'other'),
('pooja_nair', 'Pooja@123', 'other');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `address` varchar(300) DEFAULT NULL,
  `area` varchar(50) NOT NULL,
  `category` varchar(50) DEFAULT NULL,
  `complain` varchar(255) DEFAULT NULL,
  `complain_id` int(11) NOT NULL,
  `status` varchar(50) DEFAULT NULL,
  `assigned_officer` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user` (50 rows)
--

INSERT INTO `user` (`username`, `password`, `email`, `address`, `area`, `category`, `complain`, `complain_id`, `status`, `assigned_officer`) VALUES
('aarav_patel', 'Aarav@2025', 'aarav.patel@gmail.com', '12 Arjun Nivas, Near V S Hospital, Ellisbridge, Ahmedabad, 380006', 'Ellisbridge', 'electricity', 'Frequent street light outage along Ashram Road near V S Hospital causing safety issues at night', 1001, 'Evidence Provided', 'rajesh_desai'),
('priya_sharma', 'Priya@2025', 'priya.sharma@gmail.com', '18 Jawahar Chowk Society, Maninagar, Ahmedabad, 380008', 'Maninagar', 'road maintanence', 'Deep potholes near Jawahar Chowk intersection causing severe traffic slowdown and waterlogging', 1002, 'Evidence Provided', 'amit_mehta'),
('rohit_mehta', 'Rohit@2025', 'rohit.mehta@outlook.com', '15 Mahalaxmi Cross Road, Near Paldi Post Office, Ahmedabad, 380007', 'Paldi', 'drainage', 'Stormwater drain blocked near Mahalaxmi Cross Road leading to sewage overflow on footpath', 1003, 'Evidence Provided', 'prakash_rao'),
('anita_desai', 'Anita@2025', 'anita.desai@yahoo.in', '14 Commerce Six Roads, Near Navrangpura Head Post Office, Ahmedabad, 380009', 'Navrangpura', 'water', 'Low morning water pressure and muddy supply reported in Swastik Society pipeline', 1004, 'Evidence Provided', 'siddharth_patel'),
('karan_joshi', 'Karan@2025', 'karan.joshi@gmail.com', '24 Shaktidhara Society, Near Bapunagar Post Office, Ahmedabad, 380024', 'Bapunagar', 'other', 'Overflowing municipal garbage bin near Shaktidhara Society entrance not cleared for four days', 1005, 'Evidence Provided', 'deepak_sharma'),
('neha_shah', 'Neha@2025', 'neha.shah@gmail.com', '404 Shantiniketan Apartments, Ashram Road, Ellisbridge, Ahmedabad, 380006', 'Ellisbridge', 'drainage', 'Broken manhole cover outside Pritam Nagar Society posing a hazard to pedestrians', 1006, 'In Progress', 'rohan_verma'),
('vivek_trivedi', 'Vivek@2025', 'vivek.trivedi@outlook.com', '305 Kankaria Lake View Flats, Maninagar, Ahmedabad, 380008', 'Maninagar', 'water', 'Main drinking water pipeline leaking continuously near Rambaug Tenaments gate', 1007, 'In Progress', 'meera_joshi'),
('diya_pandya', 'Diya@2025', 'diya.pandya@gmail.com', '203 Narayan Nagar Society, Shantivan, Paldi, Ahmedabad, 380007', 'Paldi', 'electricity', 'Sparking overhead transformer wire in Narayan Nagar Society creating fire risk', 1008, 'Pending', 'vikram_thakur'),
('arjun_nair', 'Arjun@2025', 'arjun.nair@yahoo.in', '602 Swastik Society, C G Road, Navrangpura, Ahmedabad, 380009', 'Navrangpura', 'road maintanence', 'Uneven road resurfacing after cable laying near Vijay Cross Road bus stop', 1009, 'Resolved', 'bhavesh_singh'),
('shruti_parikh', 'Shruti@2025', 'shruti.parikh@gmail.com', '112 Diamond Market Lane, Bapunagar, Ahmedabad, 380024', 'Bapunagar', 'other', 'Damaged public park benches and broken perimeter fencing at Bapunagar municipal garden', 1010, 'Pending', 'rekha_iyer'),
('nikhil_dave', 'Nikhil@2025', 'nikhil.dave@gmail.com', '7B Pritam Nagar Society, Near Town Hall, Ellisbridge, Ahmedabad, 380006', 'Ellisbridge', NULL, NULL, 1011, NULL, NULL),
('ritika_bhatt', 'Ritika@2025', 'ritika.bhatt@outlook.com', '44 Rambaug Tenaments, Near Maninagar Post Office, Ahmedabad, 380008', 'Maninagar', NULL, NULL, 1012, NULL, NULL),
('manish_solanki', 'Manish@2025', 'manish.solanki@gmail.com', '8A Fatehpura Residency, Bhattha, Paldi, Ahmedabad, 380007', 'Paldi', NULL, NULL, 1013, NULL, NULL),
('kavya_modi', 'Kavya@2025', 'kavya.modi@gmail.com', '33 Vijay Cross Road Apartments, Navrangpura, Ahmedabad, 380009', 'Navrangpura', NULL, NULL, 1014, NULL, NULL),
('sagar_parmar', 'Sagar@2025', 'sagar.parmar@yahoo.in', '56 Lal Bahadur Shastri Road, Bapunagar, Ahmedabad, 380024', 'Bapunagar', NULL, NULL, 1015, NULL, NULL),
('ishita_raval', 'Ishita@2025', 'ishita.raval@gmail.com', '21 Madalpur Gam, Near MJ Library, Ellisbridge, Ahmedabad, 380006', 'Ellisbridge', NULL, NULL, 1016, NULL, NULL),
('yash_prajapati', 'Yash@2025', 'yash.prajapati@gmail.com', '109 Pushpakunj Complex, Maninagar East, Ahmedabad, 380008', 'Maninagar', NULL, NULL, 1017, NULL, NULL),
('tanvi_kothari', 'Tanvi@2025', 'tanvi.kothari@outlook.com', '510 Sukhipura Flats, Near Tagore Hall, Paldi, Ahmedabad, 380007', 'Paldi', NULL, NULL, 1018, NULL, NULL),
('dhruv_vyas', 'Dhruv@2025', 'dhruv.vyas@gmail.com', '78 Mithakhali Six Roads, Navrangpura, Ahmedabad, 380009', 'Navrangpura', NULL, NULL, 1019, NULL, NULL),
('megha_gandhi', 'Megha@2025', 'megha.gandhi@gmail.com', '308 Shyam Shikhar Flats, Bapunagar Cross Road, Ahmedabad, 380024', 'Bapunagar', NULL, NULL, 1020, NULL, NULL),
('pranav_choksi', 'Pranav@2025', 'pranav.choksi@yahoo.in', '902 Riverfront Residency, Ellisbridge, Ahmedabad, 380006', 'Ellisbridge', NULL, NULL, 1021, NULL, NULL),
('sonal_thakkar', 'Sonal@2025', 'sonal.thakkar@gmail.com', '62 Dakshini Society, Maninagar, Ahmedabad, 380008', 'Maninagar', NULL, NULL, 1022, NULL, NULL),
('kunal_jadeja', 'Kunal@2025', 'kunal.jadeja@outlook.com', '29 Jain Merchant Society, Paldi, Ahmedabad, 380007', 'Paldi', NULL, NULL, 1023, NULL, NULL),
('aditi_kulkarni', 'Aditi@2025', 'aditi.kulkarni@gmail.com', '211 Gulbai Tekra Residency, Navrangpura, Ahmedabad, 380009', 'Navrangpura', NULL, NULL, 1024, NULL, NULL),
('hardik_rathod', 'Hardik@2025', 'hardik.rathod@gmail.com', '89 Tolnaka Residency, Bapunagar, Ahmedabad, 380024', 'Bapunagar', NULL, NULL, 1025, NULL, NULL),
('pallavi_iyer', 'Pallavi@2025', 'pallavi.iyer@gmail.com', '12 Arjun Nivas, Near V S Hospital, Ellisbridge, Ahmedabad, 380006', 'Ellisbridge', NULL, NULL, 1026, NULL, NULL),
('jay_panchal', 'Jay@2025', 'jay.panchal@yahoo.in', '18 Jawahar Chowk Society, Maninagar, Ahmedabad, 380008', 'Maninagar', NULL, NULL, 1027, NULL, NULL),
('khushi_amin', 'Khushi@2025', 'khushi.amin@gmail.com', '15 Mahalaxmi Cross Road, Near Paldi Post Office, Ahmedabad, 380007', 'Paldi', NULL, NULL, 1028, NULL, NULL),
('varun_kapoor', 'Varun@2025', 'varun.kapoor@outlook.com', '14 Commerce Six Roads, Near Navrangpura Head Post Office, Ahmedabad, 380009', 'Navrangpura', NULL, NULL, 1029, NULL, NULL),
('simran_kaur', 'Simran@2025', 'simran.kaur@gmail.com', '24 Shaktidhara Society, Near Bapunagar Post Office, Ahmedabad, 380024', 'Bapunagar', NULL, NULL, 1030, NULL, NULL),
('chirag_soni', 'Chirag@2025', 'chirag.soni@gmail.com', '404 Shantiniketan Apartments, Ashram Road, Ellisbridge, Ahmedabad, 380006', 'Ellisbridge', NULL, NULL, 1031, NULL, NULL),
('nidhi_vaghela', 'Nidhi@2025', 'nidhi.vaghela@outlook.com', '305 Kankaria Lake View Flats, Maninagar, Ahmedabad, 380008', 'Maninagar', NULL, NULL, 1032, NULL, NULL),
('tarun_verma', 'Tarun@2025', 'tarun.verma@gmail.com', '203 Narayan Nagar Society, Shantivan, Paldi, Ahmedabad, 380007', 'Paldi', NULL, NULL, 1033, NULL, NULL),
('komal_mishra', 'Komal@2025', 'komal.mishra@yahoo.in', '602 Swastik Society, C G Road, Navrangpura, Ahmedabad, 380009', 'Navrangpura', NULL, NULL, 1034, NULL, NULL),
('rakesh_patel', 'Rakesh@2025', 'rakesh.patel@gmail.com', '112 Diamond Market Lane, Bapunagar, Ahmedabad, 380024', 'Bapunagar', NULL, NULL, 1035, NULL, NULL),
('bhavna_sheth', 'Bhavna@2025', 'bhavna.sheth@gmail.com', '7B Pritam Nagar Society, Near Town Hall, Ellisbridge, Ahmedabad, 380006', 'Ellisbridge', NULL, NULL, 1036, NULL, NULL),
('mayank_tiwari', 'Mayank@2025', 'mayank.tiwari@outlook.com', '44 Rambaug Tenaments, Near Maninagar Post Office, Ahmedabad, 380008', 'Maninagar', NULL, NULL, 1037, NULL, NULL),
('heena_chauhan', 'Heena@2025', 'heena.chauhan@gmail.com', '8A Fatehpura Residency, Bhattha, Paldi, Ahmedabad, 380007', 'Paldi', NULL, NULL, 1038, NULL, NULL),
('gaurav_singh', 'Gaurav@2025', 'gaurav.singh@gmail.com', '33 Vijay Cross Road Apartments, Navrangpura, Ahmedabad, 380009', 'Navrangpura', NULL, NULL, 1039, NULL, NULL),
('swati_deshmukh', 'Swati@2025', 'swati.deshmukh@yahoo.in', '56 Lal Bahadur Shastri Road, Bapunagar, Ahmedabad, 380024', 'Bapunagar', NULL, NULL, 1040, NULL, NULL),
('parth_bhatia', 'Parth@2025', 'parth.bhatia@gmail.com', '21 Madalpur Gam, Near MJ Library, Ellisbridge, Ahmedabad, 380006', 'Ellisbridge', NULL, NULL, 1041, NULL, NULL),
('jalpa_makwana', 'Jalpa@2025', 'jalpa.makwana@gmail.com', '109 Pushpakunj Complex, Maninagar East, Ahmedabad, 380008', 'Maninagar', NULL, NULL, 1042, NULL, NULL),
('sandeep_yadav', 'Sandeep@2025', 'sandeep.yadav@outlook.com', '510 Sukhipura Flats, Near Tagore Hall, Paldi, Ahmedabad, 380007', 'Paldi', NULL, NULL, 1043, NULL, NULL),
('payal_zaveri', 'Payal@2025', 'payal.zaveri@gmail.com', '78 Mithakhali Six Roads, Navrangpura, Ahmedabad, 380009', 'Navrangpura', NULL, NULL, 1044, NULL, NULL),
('darshan_kadia', 'Darshan@2025', 'darshan.kadia@gmail.com', '308 Shyam Shikhar Flats, Bapunagar Cross Road, Ahmedabad, 380024', 'Bapunagar', NULL, NULL, 1045, NULL, NULL),
('vidhi_acharya', 'Vidhi@2025', 'vidhi.acharya@gmail.com', '902 Riverfront Residency, Ellisbridge, Ahmedabad, 380006', 'Ellisbridge', NULL, NULL, 1046, NULL, NULL),
('hemant_gohil', 'Hemant@2025', 'hemant.gohil@yahoo.in', '62 Dakshini Society, Maninagar, Ahmedabad, 380008', 'Maninagar', NULL, NULL, 1047, NULL, NULL),
('kruti_patel', 'Kruti@2025', 'kruti.patel@gmail.com', '29 Jain Merchant Society, Paldi, Ahmedabad, 380007', 'Paldi', NULL, NULL, 1048, NULL, NULL),
('mohit_agarwal', 'Mohit@2025', 'mohit.agarwal@outlook.com', '211 Gulbai Tekra Residency, Navrangpura, Ahmedabad, 380009', 'Navrangpura', NULL, NULL, 1049, NULL, NULL),
('ruchi_bhardwaj', 'Ruchi@2025', 'ruchi.bhardwaj@gmail.com', '89 Tolnaka Residency, Bapunagar, Ahmedabad, 380024', 'Bapunagar', NULL, NULL, 1050, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `complaints`
--

CREATE TABLE `complaints` (
  `complain_id` int(11) NOT NULL,
  `user_username` varchar(50) NOT NULL,
  `officer_username` varchar(50) DEFAULT NULL,
  `area` varchar(50) NOT NULL,
  `category` varchar(50) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `due_by` datetime DEFAULT (DATE_ADD(current_timestamp(), INTERVAL 7 DAY)),
  `resolved_at` datetime DEFAULT NULL,
  `sla_met` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `complaints` (10 rows)
--

INSERT INTO `complaints` (`complain_id`, `user_username`, `officer_username`, `area`, `category`, `description`, `status`, `created_at`, `due_by`, `resolved_at`, `sla_met`) VALUES
(1001, 'aarav_patel', 'rajesh_desai', 'Ellisbridge', 'electricity', 'Frequent street light outage along Ashram Road near V S Hospital causing safety issues at night', 'Evidence Provided', '2025-08-10 09:15:00', '2025-08-17 09:15:00', NULL, 1),
(1002, 'priya_sharma', 'amit_mehta', 'Maninagar', 'road maintanence', 'Deep potholes near Jawahar Chowk intersection causing severe traffic slowdown and waterlogging', 'Evidence Provided', '2025-08-10 11:30:00', '2025-08-17 11:30:00', NULL, 1),
(1003, 'rohit_mehta', 'prakash_rao', 'Paldi', 'drainage', 'Stormwater drain blocked near Mahalaxmi Cross Road leading to sewage overflow on footpath', 'Evidence Provided', '2025-08-11 08:45:00', '2025-08-18 08:45:00', NULL, 1),
(1004, 'anita_desai', 'siddharth_patel', 'Navrangpura', 'water', 'Low morning water pressure and muddy supply reported in Swastik Society pipeline', 'Evidence Provided', '2025-08-11 14:20:00', '2025-08-18 14:20:00', NULL, 1),
(1005, 'karan_joshi', 'deepak_sharma', 'Bapunagar', 'other', 'Overflowing municipal garbage bin near Shaktidhara Society entrance not cleared for four days', 'Evidence Provided', '2025-08-12 10:05:00', '2025-08-19 10:05:00', NULL, 1),
(1006, 'neha_shah', 'rohan_verma', 'Ellisbridge', 'drainage', 'Broken manhole cover outside Pritam Nagar Society posing a hazard to pedestrians', 'In Progress', '2025-08-12 16:40:00', '2025-08-19 16:40:00', NULL, 1),
(1007, 'vivek_trivedi', 'meera_joshi', 'Maninagar', 'water', 'Main drinking water pipeline leaking continuously near Rambaug Tenaments gate', 'In Progress', '2025-08-13 09:50:00', '2025-08-20 09:50:00', NULL, 1),
(1008, 'diya_pandya', 'vikram_thakur', 'Paldi', 'electricity', 'Sparking overhead transformer wire in Narayan Nagar Society creating fire risk', 'Pending', '2025-08-14 13:15:00', '2025-08-21 13:15:00', NULL, 1),
(1009, 'arjun_nair', 'bhavesh_singh', 'Navrangpura', 'road maintanence', 'Uneven road resurfacing after cable laying near Vijay Cross Road bus stop', 'Resolved', '2025-08-08 10:00:00', '2025-08-15 10:00:00', '2025-08-12 17:30:00', 1),
(1010, 'shruti_parikh', 'rekha_iyer', 'Bapunagar', 'other', 'Damaged public park benches and broken perimeter fencing at Bapunagar municipal garden', 'Pending', '2025-08-15 11:25:00', '2025-08-22 11:25:00', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `evidence`
--

CREATE TABLE `evidence` (
  `evidence_id` int(11) NOT NULL,
  `complain_id` int(11) NOT NULL,
  `user_username` varchar(50) NOT NULL,
  `evidence_type` varchar(50) DEFAULT NULL,
  `evidence_url` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `evidence` (5 rows)
--

INSERT INTO `evidence` (`evidence_id`, `complain_id`, `user_username`, `evidence_type`, `evidence_url`, `description`, `uploaded_at`) VALUES
(1, 1001, 'aarav_patel', 'url', 'https://smartcity-ahmedabad.example.com/evidence/1001_ashram_road_lights.jpg', 'Nighttime photo showing 5 consecutive non-functional street lights near V S Hospital', '2025-08-10 20:10:00'),
(2, 1002, 'priya_sharma', 'url', 'https://smartcity-ahmedabad.example.com/evidence/1002_jawahar_chowk_potholes.jpg', 'Close-up photo of water-filled potholes obstructing two lanes at Jawahar Chowk', '2025-08-10 14:05:00'),
(3, 1003, 'rohit_mehta', 'url', 'https://smartcity-ahmedabad.example.com/evidence/1003_paldi_drain_overflow.jpg', 'Photo of clogged stormwater grate and stagnant drainage water at Mahalaxmi Cross Road', '2025-08-11 10:30:00'),
(4, 1004, 'anita_desai', 'url', 'https://smartcity-ahmedabad.example.com/evidence/1004_swastik_muddy_water.jpg', 'Sample photo showing turbid water collected from residential tap during morning supply', '2025-08-11 15:00:00'),
(5, 1005, 'karan_joshi', 'url', 'https://smartcity-ahmedabad.example.com/evidence/1005_bapunagar_garbage_bin.jpg', 'Photo of overflowing waste container spilling onto the road near Shaktidhara Society', '2025-08-12 11:45:00');

-- --------------------------------------------------------

--
-- Indexes for dumped tables
--

--
-- Indexes for table `complaints`
--
ALTER TABLE `complaints`
  ADD PRIMARY KEY (`complain_id`),
  ADD KEY `user_fk` (`user_username`),
  ADD KEY `officer_fk` (`officer_username`),
  ADD KEY `idx_complaints_status` (`status`),
  ADD KEY `idx_complaints_category` (`category`),
  ADD KEY `idx_complaints_area` (`area`),
  ADD KEY `idx_complaints_officer` (`officer_username`),
  ADD KEY `idx_complaints_created` (`created_at`),
  ADD KEY `idx_complaints_due_by` (`due_by`),
  ADD KEY `idx_complaints_user` (`user_username`);

--
-- Indexes for table `evidence`
--
ALTER TABLE `evidence`
  ADD PRIMARY KEY (`evidence_id`),
  ADD KEY `complain_id` (`complain_id`),
  ADD KEY `user_username` (`user_username`),
  ADD KEY `idx_evidence_complain_id` (`complain_id`),
  ADD KEY `idx_evidence_user` (`user_username`);

--
-- Indexes for table `officer`
--
ALTER TABLE `officer`
  ADD PRIMARY KEY (`username`),
  ADD KEY `idx_officer_category` (`category`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`complain_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `idx_user_complain_id` (`complain_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `evidence`
--
ALTER TABLE `evidence`
  MODIFY `evidence_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- STORED PROCEDURES
--

DROP PROCEDURE IF EXISTS InsertComplaintOriginal;
DROP PROCEDURE IF EXISTS InsertComplaint;
DROP PROCEDURE IF EXISTS UpdateComplaintStatus;
DROP PROCEDURE IF EXISTS GetComplaintAnalytics;
DROP PROCEDURE IF EXISTS GetOfficerPerformance;
DROP PROCEDURE IF EXISTS AddEvidence;
DROP PROCEDURE IF EXISTS InsertUser;
DROP PROCEDURE IF EXISTS InsertOfficer;
DROP PROCEDURE IF EXISTS DeleteUser;
DROP PROCEDURE IF EXISTS DeleteOfficer;
DROP PROCEDURE IF EXISTS CreateEvidenceTable;
DROP PROCEDURE IF EXISTS ResetEvidenceTable;
DROP PROCEDURE IF EXISTS InsertSampleData;

DELIMITER //

-- 1. Procedure to insert a new complaint (original version)
CREATE PROCEDURE InsertComplaintOriginal(
    IN p_user_username VARCHAR(50),
    IN p_area VARCHAR(50),
    IN p_category VARCHAR(50),
    IN p_description VARCHAR(255)
)
BEGIN
    DECLARE next_id INT;
    DECLARE assigned_officer VARCHAR(50);

    -- Get next complaint ID
    SELECT COALESCE(MAX(complain_id), 0) + 1 INTO next_id FROM complaints;

    -- Find available officer for the category
    SELECT username INTO assigned_officer
    FROM officer
    WHERE category = p_category
    ORDER BY RAND()
    LIMIT 1;

    -- Insert the complaint
    INSERT INTO complaints (complain_id, user_username, officer_username, area, category, description, status, created_at)
    VALUES (next_id, p_user_username, assigned_officer, p_area, p_category, p_description, 'Pending', NOW());

    SELECT next_id as complaint_id, assigned_officer as assigned_officer;
END //

-- 2. Enhanced InsertComplaint procedure (matches Java calls)
CREATE PROCEDURE InsertComplaint(
    IN p_complain_id INT,
    IN p_user_username VARCHAR(50),
    IN p_area VARCHAR(50),
    IN p_category VARCHAR(50),
    IN p_description VARCHAR(255),
    IN p_status VARCHAR(50)
)
BEGIN
    -- Do NOT auto-assign officers. Leave officer_username NULL so admin can assign.
    INSERT INTO complaints (complain_id, user_username, officer_username, area, category, description, status, created_at)
    VALUES (p_complain_id, p_user_username, NULL, p_area, p_category, p_description, p_status, NOW());

    -- Update user record with complaint details, clear assigned_officer
    UPDATE user
    SET category = p_category,
        complain = p_description,
        status = p_status,
        assigned_officer = NULL
    WHERE username = p_user_username;

    SELECT p_complain_id as complaint_id, NULL as assigned_officer;
END //

-- 3. Procedure to update complaint status
CREATE PROCEDURE UpdateComplaintStatus(
    IN p_complaint_id INT,
    IN p_new_status VARCHAR(50),
    IN p_officer_username VARCHAR(50)
)
BEGIN
    UPDATE complaints
    SET status = p_new_status
    WHERE complain_id = p_complaint_id
    AND officer_username = p_officer_username;

    SELECT ROW_COUNT() as affected_rows;
END //

-- 4. Procedure to get complaint analytics
CREATE PROCEDURE GetComplaintAnalytics()
BEGIN
    SELECT
        COUNT(*) as total_complaints,
        COUNT(CASE WHEN status = 'Pending' THEN 1 END) as pending_complaints,
        COUNT(CASE WHEN status = 'In Progress' THEN 1 END) as in_progress_complaints,
        COUNT(CASE WHEN status = 'Resolved' THEN 1 END) as resolved_complaints,
        COUNT(CASE WHEN status = 'Evidence Provided' THEN 1 END) as evidence_provided,
        (SELECT COUNT(DISTINCT username) FROM user) as total_users,
        (SELECT COUNT(*) FROM officer) as total_officers,
        area,
        category,
        AVG(CASE WHEN status = 'Resolved' THEN 1 ELSE 0 END) * 100 as resolution_rate
    FROM complaints
    WHERE area IS NOT NULL AND category IS NOT NULL
    GROUP BY area, category
    WITH ROLLUP;
END //

-- 5. Procedure to get officer performance metrics
CREATE PROCEDURE GetOfficerPerformance(IN p_officer_username VARCHAR(50))
BEGIN
    SELECT
        o.username as officer_username,
        o.category,
        COUNT(c.complain_id) as active_complaints,
        COUNT(CASE WHEN c.status = 'Resolved' THEN 1 END) as resolved_complaints,
        RANK() OVER (ORDER BY COUNT(CASE WHEN c.status != 'Resolved' THEN 1 END)) as workload_rank,
        CASE
            WHEN COUNT(CASE WHEN c.status != 'Resolved' THEN 1 END) > 10 THEN 'High Load'
            WHEN COUNT(CASE WHEN c.status != 'Resolved' THEN 1 END) > 5 THEN 'Medium Load'
            ELSE 'Low Load'
        END as load_status
    FROM officer o
    LEFT JOIN complaints c ON o.username = c.officer_username
    WHERE o.username = p_officer_username
    GROUP BY o.username, o.category;
END //

-- 6. Procedure to add evidence
CREATE PROCEDURE AddEvidence(
    IN p_complain_id INT,
    IN p_user_username VARCHAR(50),
    IN p_evidence_type VARCHAR(50),
    IN p_evidence_url TEXT,
    IN p_description TEXT
)
BEGIN
    DECLARE next_evidence_id INT;

    -- Get next evidence ID
    SELECT COALESCE(MAX(evidence_id), 0) + 1 INTO next_evidence_id FROM evidence;

    -- Insert evidence
    INSERT INTO evidence (evidence_id, complain_id, user_username, evidence_type, evidence_url, description, uploaded_at)
    VALUES (next_evidence_id, p_complain_id, p_user_username, p_evidence_type, p_evidence_url, p_description, NOW());

    -- Update complaint status to indicate evidence provided
    UPDATE complaints SET status = 'Evidence Provided' WHERE complain_id = p_complain_id;

    -- Also update user table status
    UPDATE user SET status = 'Evidence Provided' WHERE complain_id = p_complain_id;

    SELECT next_evidence_id as evidence_id, 'Evidence added successfully' as message;
END //

-- 7. InsertUser procedure (called by User.java)
CREATE PROCEDURE InsertUser(
    IN p_username VARCHAR(50),
    IN p_password VARCHAR(50),
    IN p_email VARCHAR(100),
    IN p_address VARCHAR(300),
    IN p_area VARCHAR(50)
)
BEGIN
    DECLARE next_complain_id INT;

    -- Generate next complain_id
    SELECT COALESCE(MAX(complain_id), 1050) + 1 INTO next_complain_id FROM user;

    -- Insert new user with provided address
    INSERT INTO user (username, password, email, address, area, complain_id)
    VALUES (p_username, p_password, p_email, p_address, p_area, next_complain_id);

    SELECT ROW_COUNT() as affected_rows;
END //

-- 8. InsertOfficer procedure (called by Admin.java)
CREATE PROCEDURE InsertOfficer(
    IN p_username VARCHAR(50),
    IN p_password VARCHAR(50),
    IN p_area VARCHAR(50),
    IN p_category VARCHAR(50)
)
BEGIN
    INSERT INTO officer (username, password, category)
    VALUES (p_username, p_password, p_category);

    SELECT ROW_COUNT() as affected_rows;
END //

-- 9. DeleteUser procedure (called by Admin.java)
CREATE PROCEDURE DeleteUser(IN p_username VARCHAR(50))
BEGIN
    -- First delete related complaints
    DELETE FROM complaints WHERE user_username = p_username;

    -- Then delete the user
    DELETE FROM user WHERE username = p_username;

    SELECT ROW_COUNT() as affected_rows;
END //

-- 10. DeleteOfficer procedure (called by Admin.java)
CREATE PROCEDURE DeleteOfficer(IN p_username VARCHAR(50))
BEGIN
    -- Update complaints to unassign this officer (set NULL)
    UPDATE complaints SET officer_username = NULL
    WHERE officer_username = p_username;

    -- Delete the officer
    DELETE FROM officer WHERE username = p_username;

    SELECT ROW_COUNT() as affected_rows;
END //

-- 11. CreateEvidenceTable procedure (called by ProcedureHelper.java)
CREATE PROCEDURE CreateEvidenceTable()
BEGIN
    CREATE TABLE IF NOT EXISTS evidence (
        evidence_id INT PRIMARY KEY AUTO_INCREMENT,
        complain_id INT NOT NULL,
        user_username VARCHAR(50) NOT NULL,
        evidence_type VARCHAR(50),
        evidence_url TEXT,
        description TEXT,
        uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (complain_id) REFERENCES complaints(complain_id),
        FOREIGN KEY (user_username) REFERENCES user(username)
    );
    SELECT 'Evidence table created successfully' as message;
END //

-- 12. ResetEvidenceTable procedure (called by ProcedureHelper.java)
CREATE PROCEDURE ResetEvidenceTable()
BEGIN
    DROP TABLE IF EXISTS evidence;
    CALL CreateEvidenceTable();
    SELECT 'Evidence table reset successfully' as message;
END //

-- 13. Procedure to insert sample data
CREATE PROCEDURE InsertSampleData()
BEGIN
    -- Insert sample officers if not exists
    INSERT IGNORE INTO officer (username, password, category) VALUES
    ('rajesh_desai', 'Rajesh@123', 'electricity'),
    ('amit_mehta', 'Amit@123', 'road maintanence'),
    ('prakash_rao', 'Prakash@123', 'drainage'),
    ('deepak_sharma', 'Deepak@123', 'other'),
    ('siddharth_patel', 'Siddharth@123', 'water');

    -- Insert sample users if not exists
    INSERT IGNORE INTO user (username, password, email, address, area, category, complain, complain_id, status, assigned_officer) VALUES
    ('aarav_patel', 'Aarav@2025', 'aarav.patel@gmail.com', '12 Arjun Nivas, Near V S Hospital, Ellisbridge, Ahmedabad, 380006', 'Ellisbridge', 'electricity', 'Frequent street light outage along Ashram Road near V S Hospital causing safety issues at night', 1001, 'Evidence Provided', 'rajesh_desai'),
    ('priya_sharma', 'Priya@2025', 'priya.sharma@gmail.com', '18 Jawahar Chowk Society, Maninagar, Ahmedabad, 380008', 'Maninagar', 'road maintanence', 'Deep potholes near Jawahar Chowk intersection causing severe traffic slowdown and waterlogging', 1002, 'Evidence Provided', 'amit_mehta'),
    ('rohit_mehta', 'Rohit@2025', 'rohit.mehta@outlook.com', '15 Mahalaxmi Cross Road, Near Paldi Post Office, Ahmedabad, 380007', 'Paldi', 'drainage', 'Stormwater drain blocked near Mahalaxmi Cross Road leading to sewage overflow on footpath', 1003, 'Evidence Provided', 'prakash_rao');
END //

DELIMITER ;

--
-- TRIGGERS
--

DROP TRIGGER IF EXISTS trg_evidence_added;
DELIMITER $
CREATE TRIGGER trg_evidence_added
AFTER INSERT ON evidence
FOR EACH ROW
BEGIN
    UPDATE complaints
    SET status = 'Evidence Provided'
    WHERE complain_id = NEW.complain_id;
END$
DELIMITER ;

DROP TRIGGER IF EXISTS trg_officer_assigned;
DELIMITER $
CREATE TRIGGER trg_officer_assigned
AFTER UPDATE ON complaints
FOR EACH ROW
BEGIN
    IF NEW.officer_username != OLD.officer_username THEN
        UPDATE user
        SET assigned_officer = NEW.officer_username
        WHERE complain_id = NEW.complain_id;
    END IF;
END$
DELIMITER ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `complaints`
--
ALTER TABLE `complaints`
  ADD CONSTRAINT `complaints_ibfk_1` FOREIGN KEY (`user_username`) REFERENCES `user` (`username`),
  ADD CONSTRAINT `complaints_ibfk_2` FOREIGN KEY (`officer_username`) REFERENCES `officer` (`username`);

--
-- Constraints for table `evidence`
--
ALTER TABLE `evidence`
  ADD CONSTRAINT `evidence_ibfk_1` FOREIGN KEY (`complain_id`) REFERENCES `complaints` (`complain_id`),
  ADD CONSTRAINT `evidence_ibfk_2` FOREIGN KEY (`user_username`) REFERENCES `user` (`username`);

-- Update any existing data to ensure consistency
UPDATE complaints
SET due_by = DATE_ADD(created_at, INTERVAL 7 DAY)
WHERE due_by IS NULL;

UPDATE complaints
SET sla_met = 1
WHERE sla_met IS NULL;

UPDATE complaints
SET status = 'Pending'
WHERE status IS NULL;

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
