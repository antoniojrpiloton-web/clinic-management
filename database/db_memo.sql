-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               9.1.0 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for clinic_management_demo
DROP DATABASE IF EXISTS `clinic_management_demo`;
CREATE DATABASE IF NOT EXISTS `clinic_management_demo` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `clinic_management_demo`;

-- Dumping structure for table clinic_management_demo.academic_years
DROP TABLE IF EXISTS `academic_years`;
CREATE TABLE IF NOT EXISTS `academic_years` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `semester` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1st Semester',
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `is_current` tinyint(1) NOT NULL DEFAULT '0',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `academic_years_code_unique` (`code`),
  KEY `academic_years_is_current_index` (`is_current`),
  KEY `academic_years_status_index` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.academic_years: ~2 rows (approximately)
DELETE FROM `academic_years`;
INSERT INTO `academic_years` (`id`, `code`, `name`, `semester`, `start_date`, `end_date`, `is_current`, `status`, `created_at`, `updated_at`) VALUES
	(1, 'AY-2026-2027-1', 'Academic Year 2026-2027', '1st Semester', '2026-08-01', '2026-12-31', 1, 'active', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(2, 'AY-2025-2026-2', 'Academic Year 2025-2026', '2nd Semester', '2026-01-15', '2026-05-30', 0, 'closed', '2026-11-06 05:01:02', '2026-11-10 05:54:53');

-- Dumping structure for table clinic_management_demo.appointments
DROP TABLE IF EXISTS `appointments`;
CREATE TABLE IF NOT EXISTS `appointments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `appointment_number` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `patient_id` bigint unsigned NOT NULL,
  `clinician_id` bigint unsigned DEFAULT NULL,
  `booked_by_user_id` bigint unsigned DEFAULT NULL,
  `clinic_visit_id` bigint unsigned DEFAULT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '09:00 AM',
  `service_type` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'medical',
  `priority_level` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'normal',
  `reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'scheduled',
  `cancellation_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `checked_in_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `appointments_appointment_number_unique` (`appointment_number`),
  KEY `appointments_booked_by_user_id_foreign` (`booked_by_user_id`),
  KEY `appointments_clinic_visit_id_foreign` (`clinic_visit_id`),
  KEY `appointments_appointment_date_status_index` (`appointment_date`,`status`),
  KEY `appointments_clinician_id_appointment_date_index` (`clinician_id`,`appointment_date`),
  KEY `appointments_patient_id_appointment_date_index` (`patient_id`,`appointment_date`),
  KEY `appointments_appointment_date_index` (`appointment_date`),
  KEY `appointments_service_type_index` (`service_type`),
  KEY `appointments_priority_level_index` (`priority_level`),
  KEY `appointments_status_index` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.appointments: ~0 rows (approximately)
DELETE FROM `appointments`;

-- Dumping structure for table clinic_management_demo.audit_logs
DROP TABLE IF EXISTS `audit_logs`;
CREATE TABLE IF NOT EXISTS `audit_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned DEFAULT NULL,
  `event` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject_id` bigint unsigned DEFAULT NULL,
  `properties` json DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `audit_logs_user_id_foreign` (`user_id`),
  KEY `audit_logs_subject_type_subject_id_index` (`subject_type`,`subject_id`),
  KEY `audit_logs_event_created_at_index` (`event`,`created_at`),
  KEY `audit_logs_created_at_index` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.audit_logs: ~0 rows (approximately)
DELETE FROM `audit_logs`;
INSERT INTO `audit_logs` (`id`, `user_id`, `event`, `description`, `subject_type`, `subject_id`, `properties`, `ip_address`, `user_agent`, `created_at`) VALUES
	(1, 2, 'login', 'Super Admin (NVC) logged in', 'App\\Models\\User', 2, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', '2026-12-10 13:53:13');

-- Dumping structure for table clinic_management_demo.backups
DROP TABLE IF EXISTS `backups`;
CREATE TABLE IF NOT EXISTS `backups` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `created_by` bigint unsigned DEFAULT NULL,
  `filename` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` bigint unsigned NOT NULL DEFAULT '0',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'manual',
  `error` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `completed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `backups_created_by_foreign` (`created_by`),
  KEY `backups_status_created_at_index` (`status`,`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.backups: ~0 rows (approximately)
DELETE FROM `backups`;

-- Dumping structure for table clinic_management_demo.cache
DROP TABLE IF EXISTS `cache`;
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.cache: ~2 rows (approximately)
DELETE FROM `cache`;
INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
	('clinicassist-cache-app.settings', 'a:45:{s:15:"university_name";s:34:"NORTHWESTERN VISAYAN COLLEGES INC.";s:21:"university_short_name";s:3:"NVC";s:17:"university_campus";s:25:"Main Campus, Surigao City";s:18:"university_address";s:60:"Narciso Street, Surigao City, Surigao del Norte, Philippines";s:20:"university_president";s:26:"Dr. Gregorio Z. Gamboa Jr.";s:18:"university_website";s:18:"https://NVC.edu.ph";s:11:"clinic_name";s:28:"University Health Department";s:11:"clinic_head";s:26:"Dr. Maria Elena Santos, MD";s:17:"clinic_license_no";s:20:"DOH-R13-CLN-2026-088";s:12:"clinic_email";s:17:"clinic@NVC.edu.ph";s:12:"clinic_phone";s:17:"+63 (86) 826-0135";s:14:"clinic_address";s:54:"Ground Floor, Student Services Center, NVC Main Campus";s:11:"date_format";s:6:"M d, Y";s:17:"table_page_length";s:2:"10";s:14:"backup_enabled";s:1:"1";s:21:"backup_retention_days";s:2:"30";s:24:"audit_log_retention_days";s:3:"365";s:13:"logo_original";s:31:"logos/original_XCERfeLshsQf.png";s:10:"logo_large";s:28:"logos/large_XCERfeLshsQf.png";s:11:"logo_medium";s:29:"logos/medium_XCERfeLshsQf.png";s:10:"logo_small";s:28:"logos/small_XCERfeLshsQf.png";s:12:"logo_favicon";s:30:"logos/favicon_XCERfeLshsQf.png";s:16:"logo_transparent";s:34:"logos/transparent_XCERfeLshsQf.png";s:9:"logo_seal";s:27:"logos/seal_XCERfeLshsQf.png";s:14:"logo_grayscale";s:32:"logos/grayscale_XCERfeLshsQf.png";s:14:"logo_watermark";s:32:"logos/watermark_XCERfeLshsQf.png";s:12:"logo_compact";s:28:"logos/small_XCERfeLshsQf.png";s:18:"logo_print_enabled";s:1:"1";s:18:"logo_print_variant";s:4:"seal";s:15:"logo_print_size";s:6:"medium";s:19:"logo_print_position";s:4:"left";s:12:"logo_primary";s:28:"logos/large_XCERfeLshsQf.png";s:25:"feature_lock_display_mode";s:5:"badge";s:17:"feature_dashboard";s:1:"1";s:16:"feature_patients";s:1:"1";s:15:"feature_logbook";s:1:"1";s:29:"feature_medical_consultations";s:1:"0";s:28:"feature_dental_consultations";s:1:"0";s:27:"feature_emergency_first_aid";s:1:"0";s:29:"feature_physical_examinations";s:1:"0";s:27:"feature_pharmacy_dispensing";s:1:"0";s:26:"feature_pharmacy_inventory";s:1:"0";s:25:"feature_reports_analytics";s:1:"0";s:22:"feature_administration";s:1:"0";s:29:"feature_configuration_backups";s:1:"0";}', 2112270794),
	('clinicassist-cache-spatie.permission.cache', 'a:3:{s:5:"alias";a:4:{s:1:"a";s:2:"id";s:1:"b";s:4:"name";s:1:"c";s:10:"guard_name";s:1:"r";s:5:"roles";}s:11:"permissions";a:97:{i:0;a:4:{s:1:"a";i:1;s:1:"b";s:14:"dashboard.view";s:1:"c";s:3:"web";s:1:"r";a:4:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;}}i:1;a:4:{s:1:"a";i:2;s:1:"b";s:10:"users.view";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:2;a:4:{s:1:"a";i:3;s:1:"b";s:12:"users.create";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:3;a:4:{s:1:"a";i:4;s:1:"b";s:10:"users.edit";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:4;a:4:{s:1:"a";i:5;s:1:"b";s:12:"users.delete";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:5;a:4:{s:1:"a";i:6;s:1:"b";s:10:"roles.view";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:6;a:3:{s:1:"a";i:7;s:1:"b";s:12:"roles.create";s:1:"c";s:3:"web";}i:7;a:3:{s:1:"a";i:8;s:1:"b";s:10:"roles.edit";s:1:"c";s:3:"web";}i:8;a:3:{s:1:"a";i:9;s:1:"b";s:12:"roles.delete";s:1:"c";s:3:"web";}i:9;a:3:{s:1:"a";i:10;s:1:"b";s:16:"permissions.view";s:1:"c";s:3:"web";}i:10;a:3:{s:1:"a";i:11;s:1:"b";s:18:"permissions.create";s:1:"c";s:3:"web";}i:11;a:3:{s:1:"a";i:12;s:1:"b";s:16:"permissions.edit";s:1:"c";s:3:"web";}i:12;a:3:{s:1:"a";i:13;s:1:"b";s:18:"permissions.delete";s:1:"c";s:3:"web";}i:13;a:4:{s:1:"a";i:14;s:1:"b";s:15:"audit-logs.view";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:14;a:4:{s:1:"a";i:15;s:1:"b";s:15:"settings.manage";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:15;a:4:{s:1:"a";i:16;s:1:"b";s:12:"backups.view";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:16;a:4:{s:1:"a";i:17;s:1:"b";s:14:"backups.create";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:17;a:4:{s:1:"a";i:18;s:1:"b";s:16:"backups.download";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:18;a:3:{s:1:"a";i:19;s:1:"b";s:14:"backups.delete";s:1:"c";s:3:"web";}i:19;a:4:{s:1:"a";i:20;s:1:"b";s:19:"academic-years.view";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:20;a:4:{s:1:"a";i:21;s:1:"b";s:21:"academic-years.create";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:21;a:4:{s:1:"a";i:22;s:1:"b";s:19:"academic-years.edit";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:22;a:4:{s:1:"a";i:23;s:1:"b";s:21:"academic-years.delete";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:23;a:4:{s:1:"a";i:24;s:1:"b";s:13:"colleges.view";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:24;a:4:{s:1:"a";i:25;s:1:"b";s:15:"colleges.create";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:25;a:4:{s:1:"a";i:26;s:1:"b";s:13:"colleges.edit";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:26;a:4:{s:1:"a";i:27;s:1:"b";s:15:"colleges.delete";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:27;a:4:{s:1:"a";i:28;s:1:"b";s:13:"programs.view";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:28;a:4:{s:1:"a";i:29;s:1:"b";s:15:"programs.create";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:29;a:4:{s:1:"a";i:30;s:1:"b";s:13:"programs.edit";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:30;a:4:{s:1:"a";i:31;s:1:"b";s:15:"programs.delete";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:31;a:4:{s:1:"a";i:32;s:1:"b";s:15:"clinicians.view";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:2;i:1;i:4;}}i:32;a:4:{s:1:"a";i:33;s:1:"b";s:17:"clinicians.create";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:2;i:1;i:4;}}i:33;a:4:{s:1:"a";i:34;s:1:"b";s:15:"clinicians.edit";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:2;i:1;i:4;}}i:34;a:4:{s:1:"a";i:35;s:1:"b";s:17:"clinicians.delete";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:35;a:4:{s:1:"a";i:36;s:1:"b";s:13:"patients.view";s:1:"c";s:3:"web";s:1:"r";a:4:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;}}i:36;a:4:{s:1:"a";i:37;s:1:"b";s:15:"patients.create";s:1:"c";s:3:"web";s:1:"r";a:4:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;}}i:37;a:4:{s:1:"a";i:38;s:1:"b";s:13:"patients.edit";s:1:"c";s:3:"web";s:1:"r";a:4:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;}}i:38;a:4:{s:1:"a";i:39;s:1:"b";s:15:"patients.delete";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:39;a:4:{s:1:"a";i:40;s:1:"b";s:15:"patients.import";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:40;a:4:{s:1:"a";i:41;s:1:"b";s:13:"students.view";s:1:"c";s:3:"web";s:1:"r";a:4:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;}}i:41;a:4:{s:1:"a";i:42;s:1:"b";s:15:"students.create";s:1:"c";s:3:"web";s:1:"r";a:4:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;}}i:42;a:4:{s:1:"a";i:43;s:1:"b";s:13:"students.edit";s:1:"c";s:3:"web";s:1:"r";a:4:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;}}i:43;a:4:{s:1:"a";i:44;s:1:"b";s:15:"students.delete";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:44;a:4:{s:1:"a";i:45;s:1:"b";s:15:"students.import";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:45;a:4:{s:1:"a";i:46;s:1:"b";s:14:"employees.view";s:1:"c";s:3:"web";s:1:"r";a:4:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;}}i:46;a:4:{s:1:"a";i:47;s:1:"b";s:16:"employees.create";s:1:"c";s:3:"web";s:1:"r";a:4:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;}}i:47;a:4:{s:1:"a";i:48;s:1:"b";s:14:"employees.edit";s:1:"c";s:3:"web";s:1:"r";a:4:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;}}i:48;a:4:{s:1:"a";i:49;s:1:"b";s:16:"employees.delete";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:49;a:4:{s:1:"a";i:50;s:1:"b";s:16:"employees.import";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:50;a:4:{s:1:"a";i:51;s:1:"b";s:26:"physical-examinations.view";s:1:"c";s:3:"web";s:1:"r";a:4:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;}}i:51;a:4:{s:1:"a";i:52;s:1:"b";s:28:"physical-examinations.create";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:52;a:4:{s:1:"a";i:53;s:1:"b";s:26:"physical-examinations.edit";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:53;a:4:{s:1:"a";i:54;s:1:"b";s:28:"physical-examinations.delete";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:54;a:4:{s:1:"a";i:55;s:1:"b";s:27:"physical-examinations.print";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:55;a:4:{s:1:"a";i:56;s:1:"b";s:21:"medical-profiles.view";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:56;a:4:{s:1:"a";i:57;s:1:"b";s:21:"medical-profiles.edit";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:57;a:4:{s:1:"a";i:58;s:1:"b";s:25:"medical-certificates.view";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:58;a:4:{s:1:"a";i:59;s:1:"b";s:27:"medical-certificates.create";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:59;a:4:{s:1:"a";i:60;s:1:"b";s:26:"medical-certificates.print";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:60;a:4:{s:1:"a";i:61;s:1:"b";s:14:"medicines.view";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:2;i:1;i:4;}}i:61;a:4:{s:1:"a";i:62;s:1:"b";s:16:"medicines.create";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:2;i:1;i:4;}}i:62;a:4:{s:1:"a";i:63;s:1:"b";s:14:"medicines.edit";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:2;i:1;i:4;}}i:63;a:4:{s:1:"a";i:64;s:1:"b";s:16:"medicines.delete";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:64;a:4:{s:1:"a";i:65;s:1:"b";s:24:"medicine-categories.view";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:2;i:1;i:4;}}i:65;a:4:{s:1:"a";i:66;s:1:"b";s:26:"medicine-categories.create";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:2;i:1;i:4;}}i:66;a:4:{s:1:"a";i:67;s:1:"b";s:24:"medicine-categories.edit";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:2;i:1;i:4;}}i:67;a:4:{s:1:"a";i:68;s:1:"b";s:26:"medicine-categories.delete";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:68;a:4:{s:1:"a";i:69;s:1:"b";s:14:"inventory.view";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:69;a:4:{s:1:"a";i:70;s:1:"b";s:18:"inventory.stock-in";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:2;i:1;i:4;}}i:70;a:4:{s:1:"a";i:71;s:1:"b";s:19:"inventory.stock-out";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:2;i:1;i:4;}}i:71;a:4:{s:1:"a";i:72;s:1:"b";s:18:"inventory.dispense";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:72;a:4:{s:1:"a";i:73;s:1:"b";s:17:"inventory.reports";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:73;a:4:{s:1:"a";i:74;s:1:"b";s:18:"clinic-visits.view";s:1:"c";s:3:"web";s:1:"r";a:4:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;}}i:74;a:4:{s:1:"a";i:75;s:1:"b";s:20:"clinic-visits.create";s:1:"c";s:3:"web";s:1:"r";a:4:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;}}i:75;a:4:{s:1:"a";i:76;s:1:"b";s:18:"clinic-visits.edit";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:76;a:4:{s:1:"a";i:77;s:1:"b";s:20:"clinic-visits.delete";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:77;a:4:{s:1:"a";i:78;s:1:"b";s:26:"medical-consultations.view";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:78;a:4:{s:1:"a";i:79;s:1:"b";s:28:"medical-consultations.create";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:79;a:4:{s:1:"a";i:80;s:1:"b";s:26:"medical-consultations.edit";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:80;a:4:{s:1:"a";i:81;s:1:"b";s:28:"medical-consultations.delete";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:81;a:4:{s:1:"a";i:82;s:1:"b";s:25:"dental-consultations.view";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:82;a:4:{s:1:"a";i:83;s:1:"b";s:27:"dental-consultations.create";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:83;a:4:{s:1:"a";i:84;s:1:"b";s:25:"dental-consultations.edit";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:84;a:4:{s:1:"a";i:85;s:1:"b";s:27:"dental-consultations.delete";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:85;a:4:{s:1:"a";i:86;s:1:"b";s:22:"emergency-records.view";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:86;a:4:{s:1:"a";i:87;s:1:"b";s:24:"emergency-records.create";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:87;a:4:{s:1:"a";i:88;s:1:"b";s:22:"emergency-records.edit";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:88;a:4:{s:1:"a";i:89;s:1:"b";s:24:"emergency-records.delete";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:89;a:4:{s:1:"a";i:90;s:1:"b";s:22:"first-aid-records.view";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:90;a:4:{s:1:"a";i:91;s:1:"b";s:24:"first-aid-records.create";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:91;a:4:{s:1:"a";i:92;s:1:"b";s:22:"first-aid-records.edit";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:92;a:4:{s:1:"a";i:93;s:1:"b";s:24:"first-aid-records.delete";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}i:93;a:4:{s:1:"a";i:94;s:1:"b";s:28:"physical-exam-schedules.view";s:1:"c";s:3:"web";s:1:"r";a:4:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;}}i:94;a:4:{s:1:"a";i:95;s:1:"b";s:30:"physical-exam-schedules.create";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:95;a:4:{s:1:"a";i:96;s:1:"b";s:28:"physical-exam-schedules.edit";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:2;i:1;i:3;i:2;i:4;}}i:96;a:4:{s:1:"a";i:97;s:1:"b";s:30:"physical-exam-schedules.delete";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:2;}}}s:5:"roles";a:4:{i:0;a:3:{s:1:"a";i:2;s:1:"b";s:13:"Administrator";s:1:"c";s:3:"web";}i:1;a:3:{s:1:"a";i:3;s:1:"b";s:6:"Doctor";s:1:"c";s:3:"web";}i:2;a:3:{s:1:"a";i:4;s:1:"b";s:5:"Nurse";s:1:"c";s:3:"web";}i:3;a:3:{s:1:"a";i:5;s:1:"b";s:12:"Receptionist";s:1:"c";s:3:"web";}}}', 1796997194);

-- Dumping structure for table clinic_management_demo.cache_locks
DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.cache_locks: ~0 rows (approximately)
DELETE FROM `cache_locks`;

-- Dumping structure for table clinic_management_demo.clinicians
DROP TABLE IF EXISTS `clinicians`;
CREATE TABLE IF NOT EXISTS `clinicians` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned DEFAULT NULL,
  `name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Doctor',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'School Physician',
  `license_number` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ptr_number` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `specialization` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `clinicians_user_id_foreign` (`user_id`),
  KEY `clinicians_type_index` (`type`),
  KEY `clinicians_license_number_index` (`license_number`),
  KEY `clinicians_is_active_index` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.clinicians: ~5 rows (approximately)
DELETE FROM `clinicians`;
INSERT INTO `clinicians` (`id`, `user_id`, `name`, `type`, `title`, `license_number`, `ptr_number`, `specialization`, `phone`, `email`, `is_active`, `created_at`, `updated_at`) VALUES
	(1, NULL, 'DR. VICENTE S. QUIMPO, MD', 'Doctor', 'School Physician', '0052551', 'PTR-AKL-2026-8910', 'General Medicine & School Health', '+63 917 111 2233', 'vicente.quimpo@nvc.edu.ph', 1, '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(2, 5, 'DR. CARMINA V. DELOS REYES, MD', 'Doctor', 'Consulting Physician', '0078124', 'PTR-AKL-2026-8911', 'Pediatrics & Adolescent Health', '+63 918 222 3344', 'carmina.delosreyes@nvc.edu.ph', 1, '2026-11-06 05:01:02', '2026-12-10 06:07:14'),
	(3, NULL, 'NURSE MARIA THERESA SANTOS, RN', 'Nurse', 'Head Clinic Nurse', '0088921', NULL, 'School Health Nursing', '+63 920 333 4455', 'maria.santos@nvc.edu.ph', 1, '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(4, NULL, 'NURSE JUAN CARLO BAUTISTA, RN', 'Nurse', 'Staff Nurse', '0094512', NULL, 'Emergency Care & First Aid', '+63 921 444 5566', 'jc.bautista@nvc.edu.ph', 1, '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(5, NULL, 'DR. ROBERTO TAN, DMD', 'Dentist', 'University Dentist', '0034120', 'PTR-AKL-2026-8915', 'Dental Medicine & Oral Surgery', '+63 922 555 6677', 'roberto.tan@nvc.edu.ph', 1, '2026-11-06 05:01:02', '2026-11-06 05:01:02');

-- Dumping structure for table clinic_management_demo.clinic_logbooks
DROP TABLE IF EXISTS `clinic_logbooks`;
CREATE TABLE IF NOT EXISTS `clinic_logbooks` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `log_number` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `log_date` date NOT NULL,
  `time_in` time NOT NULL,
  `time_out` time DEFAULT NULL,
  `patient_id` bigint unsigned DEFAULT NULL,
  `clinic_visit_id` bigint unsigned DEFAULT NULL,
  `academic_year_id` bigint unsigned DEFAULT NULL,
  `college_id` bigint unsigned DEFAULT NULL,
  `program_id` bigint unsigned DEFAULT NULL,
  `visitor_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'student',
  `id_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `full_name` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `course_or_department` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `year_or_position` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_number` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purpose` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `notes` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'inside',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `clinic_logbooks_log_number_unique` (`log_number`),
  KEY `clinic_logbooks_patient_id_foreign` (`patient_id`),
  KEY `clinic_logbooks_clinic_visit_id_foreign` (`clinic_visit_id`),
  KEY `clinic_logbooks_academic_year_id_foreign` (`academic_year_id`),
  KEY `clinic_logbooks_college_id_foreign` (`college_id`),
  KEY `clinic_logbooks_program_id_foreign` (`program_id`),
  KEY `clinic_logbooks_log_date_visitor_type_index` (`log_date`,`visitor_type`),
  KEY `clinic_logbooks_log_date_index` (`log_date`),
  KEY `clinic_logbooks_visitor_type_index` (`visitor_type`),
  KEY `clinic_logbooks_id_number_index` (`id_number`),
  KEY `clinic_logbooks_status_index` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.clinic_logbooks: ~0 rows (approximately)
DELETE FROM `clinic_logbooks`;

-- Dumping structure for table clinic_management_demo.clinic_visits
DROP TABLE IF EXISTS `clinic_visits`;
CREATE TABLE IF NOT EXISTS `clinic_visits` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `visit_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `patient_id` bigint unsigned NOT NULL,
  `visit_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `visit_category` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'walk_in',
  `patient_classification` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `classification_label` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `college_id` bigint unsigned DEFAULT NULL,
  `program_id` bigint unsigned DEFAULT NULL,
  `academic_year_id` bigint unsigned DEFAULT NULL,
  `year_level` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `office_department` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `visit_date` datetime NOT NULL,
  `time_out` datetime DEFAULT NULL,
  `chief_complaint` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `systolic` smallint unsigned DEFAULT NULL,
  `diastolic` smallint unsigned DEFAULT NULL,
  `pulse_rate` smallint unsigned DEFAULT NULL,
  `respiratory_rate` smallint unsigned DEFAULT NULL,
  `temperature` decimal(4,1) DEFAULT NULL,
  `oxygen_saturation` smallint unsigned DEFAULT NULL,
  `weight_kg` decimal(5,2) DEFAULT NULL,
  `height_cm` decimal(5,2) DEFAULT NULL,
  `pain_scale` tinyint unsigned DEFAULT NULL,
  `clinician_id` bigint unsigned DEFAULT NULL,
  `recorded_by` bigint unsigned DEFAULT NULL,
  `disposition` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'completed',
  `remarks` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `physical_examination_id` bigint unsigned DEFAULT NULL,
  `medicine_dispensing_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `clinic_visits_visit_number_unique` (`visit_number`),
  KEY `clinic_visits_patient_id_foreign` (`patient_id`),
  KEY `clinic_visits_college_id_foreign` (`college_id`),
  KEY `clinic_visits_program_id_foreign` (`program_id`),
  KEY `clinic_visits_academic_year_id_foreign` (`academic_year_id`),
  KEY `clinic_visits_clinician_id_foreign` (`clinician_id`),
  KEY `clinic_visits_recorded_by_foreign` (`recorded_by`),
  KEY `clinic_visits_physical_examination_id_foreign` (`physical_examination_id`),
  KEY `clinic_visits_medicine_dispensing_id_foreign` (`medicine_dispensing_id`),
  KEY `clinic_visits_visit_type_index` (`visit_type`),
  KEY `clinic_visits_patient_classification_index` (`patient_classification`),
  KEY `clinic_visits_visit_date_index` (`visit_date`),
  KEY `clinic_visits_status_index` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.clinic_visits: ~0 rows (approximately)
DELETE FROM `clinic_visits`;

-- Dumping structure for table clinic_management_demo.colleges
DROP TABLE IF EXISTS `colleges`;
CREATE TABLE IF NOT EXISTS `colleges` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `dean` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `colleges_code_unique` (`code`),
  KEY `colleges_is_active_index` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.colleges: ~8 rows (approximately)
DELETE FROM `colleges`;
INSERT INTO `colleges` (`id`, `code`, `name`, `dean`, `description`, `is_active`, `created_at`, `updated_at`) VALUES
	(1, 'CCIS', 'College of Computer and Information Sciences', 'Dr. Eleanor Vance', 'Department of Computing, Information Systems, and Cyber Security', 1, '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(2, 'CEAT', 'College of Engineering and Architecture Technology', 'Engr. Manuel Santos', 'Engineering, Architecture, and Applied Industrial Sciences', 1, '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(3, 'CHS', 'College of Health Sciences and Nursing', 'Dr. Patricia Ramos, RN, MD', 'Healthcare programs, Nursing, and Allied Clinical Services', 1, '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(4, 'CBA', 'College of Business Administration and Accountancy', 'Dr. Roberto Villanueva, CPA, MBA', 'Business Management, Accountancy, Financial Management, and Marketing', 1, '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(5, 'CTE', 'College of Teacher Education and Liberal Arts', 'Dr. Marites Dela Cruz, LPT, EdD', 'Elementary Education, Secondary Education, and Liberal Arts Programs', 1, '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(6, 'CCJE', 'College of Criminal Justice Education', 'Dr. Ricardo Morales, RCrim, PhD', 'Criminology, Forensic Studies, and Public Safety Administration', 1, '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(7, 'CHTM', 'College of Hospitality and Tourism Management', 'Dr. Clarissa M. Tolentino, CHP, DBA', 'Hospitality Management, Culinary Arts, and International Tourism Programs', 1, '2026-11-06 14:28:39', '2026-11-06 14:28:39'),
	(8, 'BED', 'Basic Education and Technical-Vocational Department', 'Dr. Evelyn S. Bautista, LPT, EdD', 'Senior High School, Junior High School, Elementary, and TESDA TVET Programs', 1, '2026-11-06 14:28:39', '2026-11-06 14:28:39');

-- Dumping structure for table clinic_management_demo.dental_consultations
DROP TABLE IF EXISTS `dental_consultations`;
CREATE TABLE IF NOT EXISTS `dental_consultations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `clinic_visit_id` bigint unsigned NOT NULL,
  `oral_examination_findings` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `tooth_chart` json DEFAULT NULL,
  `procedures` json DEFAULT NULL,
  `teeth_involved` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `anesthesia_used` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `diagnosis` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `treatment_rendered` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `recommendations` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `oral_hygiene_status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `previous_dental_treatment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `dental_treatment_frequency` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_dental_visit` date DEFAULT NULL,
  `dental_fears` tinyint(1) NOT NULL DEFAULT '0',
  `dental_concerns` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `has_toothache` tinyint(1) NOT NULL DEFAULT '0',
  `has_bleeding_gums` tinyint(1) NOT NULL DEFAULT '0',
  `has_bad_breath` tinyint(1) NOT NULL DEFAULT '0',
  `has_tooth_sensitivity` tinyint(1) NOT NULL DEFAULT '0',
  `has_jaw_pain` tinyint(1) NOT NULL DEFAULT '0',
  `has_loose_teeth` tinyint(1) NOT NULL DEFAULT '0',
  `has_swelling` tinyint(1) NOT NULL DEFAULT '0',
  `systemic_diabetes` tinyint(1) NOT NULL DEFAULT '0',
  `systemic_hypertension` tinyint(1) NOT NULL DEFAULT '0',
  `systemic_heart_disease` tinyint(1) NOT NULL DEFAULT '0',
  `systemic_bleeding_disorder` tinyint(1) NOT NULL DEFAULT '0',
  `systemic_allergies` tinyint(1) NOT NULL DEFAULT '0',
  `systemic_allergy_details` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `soft_tissue_lips` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `soft_tissue_cheeks` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `soft_tissue_tongue` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `soft_tissue_palate` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `soft_tissue_gingiva` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `soft_tissue_floor_of_mouth` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `periodontal_status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `calculus_index` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gingival_index` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `plaque_index` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dmft_decayed` tinyint unsigned DEFAULT NULL,
  `dmft_missing` tinyint unsigned DEFAULT NULL,
  `dmft_filled` tinyint unsigned DEFAULT NULL,
  `dmfs_decayed` tinyint unsigned DEFAULT NULL,
  `dmfs_missing` tinyint unsigned DEFAULT NULL,
  `dmfs_filled` tinyint unsigned DEFAULT NULL,
  `treatment_plan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `priority_level` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `primary_tooth_chart` json DEFAULT NULL,
  `follow_up_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `dental_consultations_clinic_visit_id_unique` (`clinic_visit_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.dental_consultations: ~0 rows (approximately)
DELETE FROM `dental_consultations`;

-- Dumping structure for table clinic_management_demo.disease_categories
DROP TABLE IF EXISTS `disease_categories`;
CREATE TABLE IF NOT EXISTS `disease_categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `classification` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'non_communicable',
  `keywords` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `sort_order` smallint unsigned NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `disease_categories_code_unique` (`code`),
  KEY `disease_categories_classification_index` (`classification`),
  KEY `disease_categories_is_active_index` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.disease_categories: ~14 rows (approximately)
DELETE FROM `disease_categories`;
INSERT INTO `disease_categories` (`id`, `code`, `name`, `classification`, `keywords`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
	(1, 'COMM-TB', 'Tuberculosis', 'communicable', 'tuberculosis,ptb,tb ,tb-,pulmonary tb,koch', 10, 1, '2026-11-06 15:22:17', '2026-11-06 15:22:17'),
	(2, 'COMM-URTI', 'URTI (cough, colds, fever, runny nose, sore throat and tonsilitis)', 'communicable', 'urti,upper respiratory,cough,cold,colds,fever,pyrexia,runny nose,rhinitis,coryza,sore throat,pharyngitis,tonsillitis,tonsilitis,influenza,flu,bronchitis,pneumonia', 20, 1, '2026-11-06 15:22:17', '2026-11-06 15:22:17'),
	(3, 'COMM-SVI', 'SVI (Chickenpox, Conjunctivitis, Dengue, Herpes Zoster)', 'communicable', 'svi,chickenpox,varicella,conjunctivitis,pink eye,sore eyes,dengue,herpes,shingles,zoster,measles,mumps,rubella,viral exanthem', 30, 1, '2026-11-06 15:22:17', '2026-11-06 15:22:17'),
	(4, 'NCD-DISABILITY', 'Illness of Student of Disabiltiy', 'non_communicable', 'disabilit,disabiltiy,pwd,special needs,orthopedic impairment,mobility assistance', 10, 1, '2026-11-06 15:22:17', '2026-11-06 15:22:17'),
	(5, 'NCD-REPRO', 'Reproductive (Pregnancy, Cyst and Dysmenorrhea)', 'non_communicable', 'reproductive,pregnan,cyst,pcos,ovarian,dysmenorrhea,menstrual,amenorrhea,menorrhagia', 20, 1, '2026-11-06 15:22:17', '2026-11-06 15:22:17'),
	(6, 'NCD-GI', 'Gastrointestinal (Gallstones, Ulcer,Hemorrhoids, abdominal pain, bloating, diarrhea, constipation, nausea, vomiting, and blood in the stool)', 'non_communicable', 'gastro,gallstone,cholelithiasis,ulcer,peptic,gastritis,gerd,hyperacidity,dyspepsia,hemorrhoid,abdominal pain,stomach,epigastric,bloating,diarrhea,loose watery,constipation,nausea,vomiting,blood in the stool,hematochezia,melena', 30, 1, '2026-11-06 15:22:17', '2026-11-06 15:22:17'),
	(7, 'NCD-SKIN', 'Skin and Subcutaneous Tissue (Dermatitis, Rashes)', 'non_communicable', 'dermatitis,rash,rashes,eczema,urticaria,hives,pruritus,allergy,allergic,skin,cellulitis,abscess,boil,folliculitis,insect bite', 40, 1, '2026-11-06 15:22:17', '2026-11-06 15:22:17'),
	(8, 'NCD-GU', 'Genitourinary (UTI and painful Urination)', 'non_communicable', 'uti,urinary tract,dysuria,painful urination,hematuria,renal,kidney,genitourinary', 50, 1, '2026-11-06 15:22:17', '2026-11-06 15:22:17'),
	(9, 'NCD-NEURO', 'Neurological ( Epilepsy, Blurring of vision, Ear pain, Epistaxis, Headache, Vertigo, dizziness, fainting, muscle weakness, numbness, tremors, vision changes, insomnia, migraine)', 'non_communicable', 'neurolog,epilepsy,seizure,blurring of vision,vision,ear pain,otalgia,otitis,epistaxis,nosebleed,headache,cephalalgia,vertigo,dizziness,dizzy,faint,syncope,muscle weakness,numbness,tremor,insomnia,migraine', 60, 1, '2026-11-06 15:22:17', '2026-11-06 15:22:17'),
	(10, 'NCD-MSK', 'Muskoskeletal and Connective Tissue ( Arthritis, Back/ Neck Pain, Injury, Fracture, Wound, Burns, Swelling)', 'non_communicable', 'musculo,muskoskeletal,arthritis,gout,back pain,neck pain,myalgia,muscle spasm,strain,sprain,injury,trauma,fracture,dislocation,wound,laceration,abrasion,puncture,contusion,bruise,burn,swelling', 70, 1, '2026-11-06 15:22:17', '2026-11-06 15:22:17'),
	(11, 'NCD-MENTAL', 'Mental and Behavioral (Depression and Anxiety)', 'non_communicable', 'mental,behavioral,depression,depressive,anxiety,panic,hyperventilation,stress,psych', 80, 1, '2026-11-06 15:22:17', '2026-11-06 15:22:17'),
	(12, 'NCD-ENDO', 'Endocrine, Nutritional and Metabolic ( Obesity, Malnutrition and Anorexia)', 'non_communicable', 'endocrine,nutritional,metabolic,obesity,overweight,malnutrition,underweight,anorexia,diabetes,hyperglycemia,hypoglycemia,thyroid,goiter,anemia', 90, 1, '2026-11-06 15:22:17', '2026-11-06 15:22:17'),
	(13, 'NCD-RESP', 'Respiratory (Asthma and Dyspnea)', 'non_communicable', 'asthma,dyspnea,shortness of breath,wheez,bronchospasm,difficulty of breathing', 100, 1, '2026-11-06 15:22:17', '2026-11-06 15:22:17'),
	(14, 'NCD-CARDIO', 'Cardiovascular (Heart Disease, Hypertension, Chest Pain, Elevated BP)', 'non_communicable', 'cardiovascular,cardiac,heart disease,hypertension,high blood,chest pain,angina,elevated bp,elevated blood pressure,palpitation,tachycardia', 110, 1, '2026-11-06 15:22:17', '2026-11-06 15:22:17');

-- Dumping structure for table clinic_management_demo.emergency_records
DROP TABLE IF EXISTS `emergency_records`;
CREATE TABLE IF NOT EXISTS `emergency_records` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `clinic_visit_id` bigint unsigned NOT NULL,
  `incident_datetime` datetime DEFAULT NULL,
  `incident_location` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `emergency_nature` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `triage_level` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `level_of_consciousness` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gcs_score` tinyint unsigned DEFAULT NULL,
  `incident_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `interventions` json DEFAULT NULL,
  `intervention_notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `ambulance_called` tinyint(1) NOT NULL DEFAULT '0',
  `transferred_to_hospital` tinyint(1) NOT NULL DEFAULT '0',
  `hospital_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `transport_mode` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `transferred_at` datetime DEFAULT NULL,
  `guardian_notified` tinyint(1) NOT NULL DEFAULT '0',
  `notified_person` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notified_at` datetime DEFAULT NULL,
  `incident_report_number` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `outcome` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `emergency_records_clinic_visit_id_unique` (`clinic_visit_id`),
  KEY `emergency_records_triage_level_index` (`triage_level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.emergency_records: ~0 rows (approximately)
DELETE FROM `emergency_records`;

-- Dumping structure for table clinic_management_demo.failed_jobs
DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.failed_jobs: ~0 rows (approximately)
DELETE FROM `failed_jobs`;

-- Dumping structure for table clinic_management_demo.first_aid_records
DROP TABLE IF EXISTS `first_aid_records`;
CREATE TABLE IF NOT EXISTS `first_aid_records` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `clinic_visit_id` bigint unsigned NOT NULL,
  `injury_type` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `body_part` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `incident_location` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `incident_cause` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `first_aid_given` json DEFAULT NULL,
  `treatment_notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `supplies_used` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `was_referred` tinyint(1) NOT NULL DEFAULT '0',
  `referred_to` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `first_aid_records_clinic_visit_id_unique` (`clinic_visit_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.first_aid_records: ~0 rows (approximately)
DELETE FROM `first_aid_records`;

-- Dumping structure for table clinic_management_demo.inventory_transactions
DROP TABLE IF EXISTS `inventory_transactions`;
CREATE TABLE IF NOT EXISTS `inventory_transactions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `transaction_number` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `medicine_id` bigint unsigned NOT NULL,
  `batch_id` bigint unsigned DEFAULT NULL,
  `type` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL,
  `quantity_before` int NOT NULL,
  `quantity_after` int NOT NULL,
  `reference_number` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `patient_id` bigint unsigned DEFAULT NULL,
  `clinician_id` bigint unsigned DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `transaction_date` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `inventory_transactions_transaction_number_unique` (`transaction_number`),
  KEY `inventory_transactions_medicine_id_foreign` (`medicine_id`),
  KEY `inventory_transactions_batch_id_foreign` (`batch_id`),
  KEY `inventory_transactions_patient_id_foreign` (`patient_id`),
  KEY `inventory_transactions_clinician_id_foreign` (`clinician_id`),
  KEY `inventory_transactions_user_id_foreign` (`user_id`),
  KEY `inventory_transactions_type_index` (`type`),
  KEY `inventory_transactions_transaction_date_index` (`transaction_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.inventory_transactions: ~0 rows (approximately)
DELETE FROM `inventory_transactions`;

-- Dumping structure for table clinic_management_demo.jobs
DROP TABLE IF EXISTS `jobs`;
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.jobs: ~0 rows (approximately)
DELETE FROM `jobs`;

-- Dumping structure for table clinic_management_demo.job_batches
DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.job_batches: ~0 rows (approximately)
DELETE FROM `job_batches`;

-- Dumping structure for table clinic_management_demo.medical_consultations
DROP TABLE IF EXISTS `medical_consultations`;
CREATE TABLE IF NOT EXISTS `medical_consultations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `clinic_visit_id` bigint unsigned NOT NULL,
  `disease_category_id` bigint unsigned DEFAULT NULL,
  `history_of_present_illness` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `physical_findings` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `diagnosis` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `icd_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `treatment_plan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `medications_prescribed` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `advice` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `medical_certificate_issued` tinyint(1) NOT NULL DEFAULT '0',
  `rest_days` smallint unsigned DEFAULT NULL,
  `referred_to` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `referral_reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `follow_up_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `medical_consultations_clinic_visit_id_unique` (`clinic_visit_id`),
  KEY `medical_consultations_disease_category_id_foreign` (`disease_category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.medical_consultations: ~0 rows (approximately)
DELETE FROM `medical_consultations`;

-- Dumping structure for table clinic_management_demo.medical_profiles
DROP TABLE IF EXISTS `medical_profiles`;
CREATE TABLE IF NOT EXISTS `medical_profiles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` bigint unsigned NOT NULL,
  `past_medical_history` json DEFAULT NULL,
  `past_medical_history_notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `family_medical_history` json DEFAULT NULL,
  `family_medical_history_notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `allergies_food` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `allergies_drugs` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `allergies_others` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `existing_conditions` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `current_medications` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `hospitalization_history` json DEFAULT NULL,
  `surgical_history` json DEFAULT NULL,
  `smoking_status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alcohol_status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `immunizations` json DEFAULT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `updated_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `medical_profiles_patient_id_unique` (`patient_id`),
  KEY `medical_profiles_updated_by_foreign` (`updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.medical_profiles: ~0 rows (approximately)
DELETE FROM `medical_profiles`;

-- Dumping structure for table clinic_management_demo.medicines
DROP TABLE IF EXISTS `medicines`;
CREATE TABLE IF NOT EXISTS `medicines` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` bigint unsigned NOT NULL,
  `generic_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `brand_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dosage_form` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `strength` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unit` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'tablet',
  `reorder_level` int unsigned NOT NULL DEFAULT '50',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `side_effects` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `storage_conditions` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_prescription_required` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `medicines_code_unique` (`code`),
  KEY `medicines_category_id_foreign` (`category_id`),
  KEY `medicines_generic_name_index` (`generic_name`),
  KEY `medicines_brand_name_index` (`brand_name`),
  KEY `medicines_is_active_index` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.medicines: ~10 rows (approximately)
DELETE FROM `medicines`;
INSERT INTO `medicines` (`id`, `code`, `category_id`, `generic_name`, `brand_name`, `dosage_form`, `strength`, `unit`, `reorder_level`, `description`, `side_effects`, `storage_conditions`, `is_prescription_required`, `is_active`, `created_at`, `updated_at`) VALUES
	(1, 'MED-0001', 1, 'Paracetamol', 'Biogesic', 'Tablet', '500mg', 'tablet', 100, 'First-line relief for mild to moderate pain and headache/fever.', 'Rare in normal dosage; potential hepatotoxicity in extreme overdose.', 'Store at temperatures not exceeding 30Ã‚Â°C.', 0, 1, '2026-11-06 05:01:03', '2026-11-06 05:01:03'),
	(2, 'MED-0002', 1, 'Ibuprofen', 'Medicol Advance', 'Capsule', '200mg', 'capsule', 60, 'NSAID for inflammatory headache, toothache, and dysmenorrhea.', 'Gastric irritation, take with meals.', 'Store below 25Ã‚Â°C in a dry place.', 0, 1, '2026-11-06 05:01:03', '2026-11-06 05:01:03'),
	(3, 'MED-0003', 1, 'Mefenamic Acid', 'Dolfenal', 'Capsule', '500mg', 'capsule', 50, 'For acute post-traumatic pain and severe dysmenorrhea.', 'GI discomfort, nausea.', 'Store at room temperature.', 1, 1, '2026-11-06 05:01:03', '2026-11-06 05:01:03'),
	(4, 'MED-0004', 3, 'Cetirizine Dihydrochloride', 'Alnix', 'Tablet', '10mg', 'tablet', 50, 'Second generation antihistamine for allergic rhinitis and skin rashes.', 'Mild drowsiness in sensitive patients.', 'Protect from moisture and heat.', 0, 1, '2026-11-06 05:01:03', '2026-11-06 05:01:03'),
	(5, 'MED-0005', 4, 'Salbutamol Sulfate', 'Ventolin Nebules', 'Nebule', '2.5mg/2.5ml', 'nebule', 30, 'Short-acting beta2-agonist for acute bronchospasm and asthma relief.', 'Fine tremor, palpitations, headache.', 'Store below 30Ã‚Â°C. Protect from light.', 1, 1, '2026-11-06 05:01:03', '2026-11-06 05:01:03'),
	(6, 'MED-0006', 5, 'Antacid (AlOH + MgOH + Simethicone)', 'Kremil-S', 'Chewable Tablet', 'Standard', 'tablet', 60, 'Fast acting antacid for hyperacidity, gas, and heartburn.', 'Chalky taste.', 'Keep container tightly closed.', 0, 1, '2026-11-06 05:01:03', '2026-11-06 05:01:03'),
	(7, 'MED-0007', 5, 'Oral Rehydration Salts', 'Hydrite', 'Sachet', 'Formula 75', 'sachet', 40, 'Restores fluid and electrolytes lost during diarrhea or dehydration.', 'None when properly reconstituted with drinking water.', 'Store in a cool dry area.', 0, 1, '2026-11-06 05:01:03', '2026-11-06 05:01:03'),
	(8, 'MED-0008', 6, 'Ascorbic Acid + Zinc', 'ImmunPro', 'Tablet', '500mg/10mg', 'tablet', 100, 'Immune defense supplement for staff and student athletes.', 'Minimal.', 'Store in cool dry conditions.', 0, 1, '2026-11-06 05:01:03', '2026-11-06 05:01:03'),
	(9, 'MED-0009', 7, 'Povidone Iodine Solution', 'Betadine 10%', 'Bottle', '10% w/v 60ml', 'bottle', 15, 'Broad spectrum antiseptic for wounds, cuts, and scrapes.', 'Local skin irritation in iodine-sensitive patients.', 'Store below 30Ã‚Â°C.', 0, 1, '2026-11-06 05:01:03', '2026-11-06 05:01:03'),
	(10, 'MED-0010', 8, 'Amlodipine Besilate', 'Norvasc', 'Tablet', '5mg', 'tablet', 40, 'Calcium channel blocker for faculty and staff hypertension maintenance.', 'Peripheral edema, flushing, dizziness.', 'Store at 15-30Ã‚Â°C.', 1, 1, '2026-11-06 05:01:03', '2026-11-06 05:01:03');

-- Dumping structure for table clinic_management_demo.medicine_batches
DROP TABLE IF EXISTS `medicine_batches`;
CREATE TABLE IF NOT EXISTS `medicine_batches` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `medicine_id` bigint unsigned NOT NULL,
  `batch_number` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplier` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expiration_date` date NOT NULL,
  `quantity_received` int unsigned NOT NULL,
  `quantity_remaining` int unsigned NOT NULL DEFAULT '0',
  `unit_cost` decimal(10,2) DEFAULT NULL,
  `received_date` date NOT NULL,
  `remarks` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `medicine_batches_medicine_id_foreign` (`medicine_id`),
  KEY `medicine_batches_batch_number_index` (`batch_number`),
  KEY `medicine_batches_expiration_date_index` (`expiration_date`),
  KEY `medicine_batches_quantity_remaining_index` (`quantity_remaining`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.medicine_batches: ~11 rows (approximately)
DELETE FROM `medicine_batches`;
INSERT INTO `medicine_batches` (`id`, `medicine_id`, `batch_number`, `supplier`, `expiration_date`, `quantity_received`, `quantity_remaining`, `unit_cost`, `received_date`, `remarks`, `created_at`, `updated_at`) VALUES
	(1, 1, 'LOT-PCM-2026-A1', 'Unilab Pharmaceuticals', '2028-07-06', 50000, 45000, 3.50, '2026-10-17', NULL, '2026-11-06 05:01:03', '2026-11-06 15:22:19'),
	(2, 2, 'LOT-IBU-2026-03', 'Zuellig Pharma', '2028-03-06', 50000, 44993, 6.25, '2026-10-22', NULL, '2026-11-06 05:01:03', '2026-11-14 02:41:25'),
	(3, 3, 'LOT-MEF-2025-08', 'Metro Drug Distribution', '2026-12-16', 100, 11, 12.00, '2026-05-06', NULL, '2026-11-06 05:01:03', '2026-11-14 02:41:25'),
	(4, 4, 'LOT-CET-2026-X1', 'Zuellig Pharma', '2028-11-06', 50000, 44984, 8.50, '2026-10-27', NULL, '2026-11-06 05:01:03', '2026-11-09 04:57:46'),
	(5, 5, 'LOT-SAL-2026-09', 'GlaxoSmithKline Philippines', '2028-05-06', 50000, 45000, 28.00, '2026-10-12', NULL, '2026-11-06 05:01:03', '2026-11-06 15:22:19'),
	(6, 6, 'LOT-KRM-2026-11', 'Unilab Pharmaceuticals', '2028-01-06', 50000, 43992, 7.00, '2026-10-19', NULL, '2026-11-06 05:01:03', '2026-11-10 06:57:56'),
	(7, 7, 'LOT-ORS-2026-01', 'DOH Provincial Supply Depot', '2028-09-06', 50000, 45000, 5.00, '2026-10-07', NULL, '2026-11-06 05:01:03', '2026-11-06 15:22:19'),
	(8, 8, 'LOT-VIT-2026-55', 'Unilab Pharmaceuticals', '2028-06-06', 50000, 44986, 9.20, '2026-10-23', NULL, '2026-11-06 05:01:03', '2026-11-09 04:57:46'),
	(9, 9, 'LOT-BET-2026-02', 'Mundipharma Philippines', '2029-01-06', 30, 24, 125.00, '2026-10-15', NULL, '2026-11-06 05:01:03', '2026-11-06 05:01:03'),
	(10, 10, 'LOT-AML-2024-99', 'Pfizer Philippines', '2026-10-27', 50, 0, 18.00, '2025-05-06', NULL, '2026-11-06 05:01:03', '2026-11-06 05:27:05'),
	(11, 7, 'LOT-EXPIRING-2026-SOON', 'NVC Medical & Pharma Distributors', '2026-11-20', 5000, 45, 5.50, '2026-03-06', NULL, '2026-11-06 05:01:03', '2026-11-06 05:01:03');

-- Dumping structure for table clinic_management_demo.medicine_categories
DROP TABLE IF EXISTS `medicine_categories`;
CREATE TABLE IF NOT EXISTS `medicine_categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `medicine_categories_code_unique` (`code`),
  KEY `medicine_categories_is_active_index` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.medicine_categories: ~8 rows (approximately)
DELETE FROM `medicine_categories`;
INSERT INTO `medicine_categories` (`id`, `name`, `code`, `description`, `is_active`, `created_at`, `updated_at`) VALUES
	(1, 'Analgesics & Antipyretics', 'ANAL', 'Pain relievers and fever reducers', 1, '2026-11-06 05:01:03', '2026-11-06 05:01:03'),
	(2, 'Antibiotics & Antimicrobials', 'ANTI', 'Prescription antibacterial agents', 1, '2026-11-06 05:01:03', '2026-11-06 05:01:03'),
	(3, 'Antihistamines & Anti-Allergy', 'HIST', 'Allergy, rhinitis, and urticaria relief', 1, '2026-11-06 05:01:03', '2026-11-06 05:01:03'),
	(4, 'Respiratory & Cough / Cold', 'RESP', 'Bronchodilators, mucolytics, and decongestants', 1, '2026-11-06 05:01:03', '2026-11-06 05:01:03'),
	(5, 'Gastrointestinal Preparations', 'GI', 'Antacids, anti-diarrheal, and digestive aids', 1, '2026-11-06 05:01:03', '2026-11-06 05:01:03'),
	(6, 'Vitamins & Nutritional Supplements', 'VIT', 'Immune boosters and daily multivitamins', 1, '2026-11-06 05:01:03', '2026-11-06 05:01:03'),
	(7, 'First Aid & Antiseptics', 'AID', 'Wound care solutions and emergency clinic supplies', 1, '2026-11-06 05:01:03', '2026-11-06 05:01:03'),
	(8, 'Cardiovascular & Emergency', 'CARD', 'Blood pressure and vital emergency medications', 1, '2026-11-06 05:01:03', '2026-11-06 05:01:03');

-- Dumping structure for table clinic_management_demo.medicine_dispensings
DROP TABLE IF EXISTS `medicine_dispensings`;
CREATE TABLE IF NOT EXISTS `medicine_dispensings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `dispensing_number` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `patient_id` bigint unsigned NOT NULL,
  `clinician_id` bigint unsigned DEFAULT NULL,
  `dispensed_by` bigint unsigned DEFAULT NULL,
  `dispensed_date` datetime NOT NULL,
  `diagnosis` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `instructions` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `total_items` smallint unsigned NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `medicine_dispensings_dispensing_number_unique` (`dispensing_number`),
  KEY `medicine_dispensings_patient_id_foreign` (`patient_id`),
  KEY `medicine_dispensings_clinician_id_foreign` (`clinician_id`),
  KEY `medicine_dispensings_dispensed_by_foreign` (`dispensed_by`),
  KEY `medicine_dispensings_dispensed_date_index` (`dispensed_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.medicine_dispensings: ~0 rows (approximately)
DELETE FROM `medicine_dispensings`;

-- Dumping structure for table clinic_management_demo.medicine_dispensing_items
DROP TABLE IF EXISTS `medicine_dispensing_items`;
CREATE TABLE IF NOT EXISTS `medicine_dispensing_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `dispensing_id` bigint unsigned NOT NULL,
  `medicine_id` bigint unsigned NOT NULL,
  `batch_id` bigint unsigned DEFAULT NULL,
  `quantity` int unsigned NOT NULL,
  `dosage_instruction` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `medicine_dispensing_items_dispensing_id_foreign` (`dispensing_id`),
  KEY `medicine_dispensing_items_medicine_id_foreign` (`medicine_id`),
  KEY `medicine_dispensing_items_batch_id_foreign` (`batch_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.medicine_dispensing_items: ~0 rows (approximately)
DELETE FROM `medicine_dispensing_items`;

-- Dumping structure for table clinic_management_demo.migrations
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.migrations: ~22 rows (approximately)
DELETE FROM `migrations`;
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2026_11_04_135218_create_permission_tables', 1),
	(5, '2026_11_04_135243_add_status_columns_to_users_table', 1),
	(6, '2026_11_04_135244_create_audit_logs_table', 1),
	(7, '2026_11_04_135245_create_settings_table', 1),
	(8, '2026_11_04_135246_create_backups_table', 1),
	(9, '2026_11_04_135247_create_notifications_table', 1),
	(10, '2026_11_04_143038_add_google_id_to_users_table', 1),
	(11, '2026_11_04_152344_create_academic_years_table', 1),
	(12, '2026_11_04_152359_create_colleges_and_programs_tables', 1),
	(13, '2026_11_04_153500_create_clinicians_table', 1),
	(14, '2026_11_04_154301_create_patients_and_profiles_tables', 1),
	(15, '2026_11_04_161355_create_medical_profiles_and_physical_examinations_tables', 1),
	(16, '2026_11_04_170000_create_medicines_and_inventory_tables', 1),
	(17, '2026_11_05_004154_create_clinic_operations_tables', 1),
	(18, '2026_11_05_021925_add_oral_health_fields_to_dental_consultations', 1),
	(19, '2026_11_06_231151_create_disease_categories_table', 2),
	(21, '2026_11_09_115328_create_clinic_logbooks_table', 3),
	(22, '2026_11_09_163921_add_indexes_to_patients_table', 4),
	(23, '2026_11_09_170352_create_appointments_table', 5);

-- Dumping structure for table clinic_management_demo.model_has_permissions
DROP TABLE IF EXISTS `model_has_permissions`;
CREATE TABLE IF NOT EXISTS `model_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `model_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.model_has_permissions: ~0 rows (approximately)
DELETE FROM `model_has_permissions`;

-- Dumping structure for table clinic_management_demo.model_has_roles
DROP TABLE IF EXISTS `model_has_roles`;
CREATE TABLE IF NOT EXISTS `model_has_roles` (
  `role_id` bigint unsigned NOT NULL,
  `model_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.model_has_roles: ~5 rows (approximately)
DELETE FROM `model_has_roles`;
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
	(1, 'App\\Models\\User', 1),
	(1, 'App\\Models\\User', 2),
	(1, 'App\\Models\\User', 3),
	(5, 'App\\Models\\User', 4),
	(3, 'App\\Models\\User', 5);

-- Dumping structure for table clinic_management_demo.notifications
DROP TABLE IF EXISTS `notifications`;
CREATE TABLE IF NOT EXISTS `notifications` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_id` bigint unsigned NOT NULL,
  `data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.notifications: ~0 rows (approximately)
DELETE FROM `notifications`;

-- Dumping structure for table clinic_management_demo.password_reset_tokens
DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.password_reset_tokens: ~0 rows (approximately)
DELETE FROM `password_reset_tokens`;

-- Dumping structure for table clinic_management_demo.patients
DROP TABLE IF EXISTS `patients`;
CREATE TABLE IF NOT EXISTS `patients` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `patient_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `school_id_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `middle_name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `suffix` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gender` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `date_of_birth` date NOT NULL,
  `civil_status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Single',
  `blood_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `emergency_contact_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `emergency_contact_relationship` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `emergency_contact_phone` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `allergies` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `medical_history` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `college_id` bigint unsigned DEFAULT NULL,
  `program_id` bigint unsigned DEFAULT NULL,
  `academic_year_id` bigint unsigned DEFAULT NULL,
  `year_level` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `section` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `enrollment_status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `office_department` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `employment_classification` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `position` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `employment_status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `patients_patient_number_unique` (`patient_number`),
  KEY `patients_college_id_foreign` (`college_id`),
  KEY `patients_program_id_foreign` (`program_id`),
  KEY `patients_academic_year_id_foreign` (`academic_year_id`),
  KEY `patients_school_id_number_index` (`school_id_number`),
  KEY `patients_type_index` (`type`),
  KEY `patients_email_index` (`email`),
  KEY `patients_phone_index` (`phone`),
  KEY `patients_status_index` (`status`),
  KEY `patients_last_name_index` (`last_name`),
  KEY `patients_first_name_index` (`first_name`),
  KEY `patients_last_name_first_name_index` (`last_name`,`first_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.patients: ~0 rows (approximately)
DELETE FROM `patients`;

-- Dumping structure for table clinic_management_demo.permissions
DROP TABLE IF EXISTS `permissions`;
CREATE TABLE IF NOT EXISTS `permissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=98 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.permissions: ~97 rows (approximately)
DELETE FROM `permissions`;
INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
	(1, 'dashboard.view', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(2, 'users.view', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(3, 'users.create', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(4, 'users.edit', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(5, 'users.delete', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(6, 'roles.view', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(7, 'roles.create', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(8, 'roles.edit', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(9, 'roles.delete', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(10, 'permissions.view', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(11, 'permissions.create', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(12, 'permissions.edit', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(13, 'permissions.delete', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(14, 'audit-logs.view', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(15, 'settings.manage', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(16, 'backups.view', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(17, 'backups.create', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(18, 'backups.download', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(19, 'backups.delete', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(20, 'academic-years.view', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(21, 'academic-years.create', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(22, 'academic-years.edit', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(23, 'academic-years.delete', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(24, 'colleges.view', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(25, 'colleges.create', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(26, 'colleges.edit', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(27, 'colleges.delete', 'web', '2026-11-06 05:01:01', '2026-11-06 05:01:01'),
	(28, 'programs.view', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(29, 'programs.create', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(30, 'programs.edit', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(31, 'programs.delete', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(32, 'clinicians.view', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(33, 'clinicians.create', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(34, 'clinicians.edit', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(35, 'clinicians.delete', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(36, 'patients.view', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(37, 'patients.create', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(38, 'patients.edit', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(39, 'patients.delete', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(40, 'patients.import', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(41, 'students.view', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(42, 'students.create', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(43, 'students.edit', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(44, 'students.delete', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(45, 'students.import', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(46, 'employees.view', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(47, 'employees.create', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(48, 'employees.edit', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(49, 'employees.delete', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(50, 'employees.import', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(51, 'physical-examinations.view', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(52, 'physical-examinations.create', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(53, 'physical-examinations.edit', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(54, 'physical-examinations.delete', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(55, 'physical-examinations.print', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(56, 'medical-profiles.view', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(57, 'medical-profiles.edit', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(58, 'medical-certificates.view', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(59, 'medical-certificates.create', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(60, 'medical-certificates.print', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(61, 'medicines.view', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(62, 'medicines.create', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(63, 'medicines.edit', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(64, 'medicines.delete', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(65, 'medicine-categories.view', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(66, 'medicine-categories.create', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(67, 'medicine-categories.edit', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(68, 'medicine-categories.delete', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(69, 'inventory.view', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(70, 'inventory.stock-in', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(71, 'inventory.stock-out', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(72, 'inventory.dispense', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(73, 'inventory.reports', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(74, 'clinic-visits.view', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(75, 'clinic-visits.create', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(76, 'clinic-visits.edit', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(77, 'clinic-visits.delete', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(78, 'medical-consultations.view', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(79, 'medical-consultations.create', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(80, 'medical-consultations.edit', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(81, 'medical-consultations.delete', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(82, 'dental-consultations.view', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(83, 'dental-consultations.create', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(84, 'dental-consultations.edit', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(85, 'dental-consultations.delete', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(86, 'emergency-records.view', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(87, 'emergency-records.create', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(88, 'emergency-records.edit', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(89, 'emergency-records.delete', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(90, 'first-aid-records.view', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(91, 'first-aid-records.create', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(92, 'first-aid-records.edit', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(93, 'first-aid-records.delete', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(94, 'physical-exam-schedules.view', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(95, 'physical-exam-schedules.create', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(96, 'physical-exam-schedules.edit', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(97, 'physical-exam-schedules.delete', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02');

-- Dumping structure for table clinic_management_demo.physical_examinations
DROP TABLE IF EXISTS `physical_examinations`;
CREATE TABLE IF NOT EXISTS `physical_examinations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `pe_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `patient_id` bigint unsigned NOT NULL,
  `academic_year_id` bigint unsigned DEFAULT NULL,
  `examiner_id` bigint unsigned DEFAULT NULL,
  `clinician_id` bigint unsigned DEFAULT NULL,
  `examiner_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `examiner_license_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `exam_date` date NOT NULL,
  `purpose` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Annual Physical Exam',
  `systolic` smallint unsigned DEFAULT NULL,
  `diastolic` smallint unsigned DEFAULT NULL,
  `pulse_rate` smallint unsigned DEFAULT NULL,
  `respiratory_rate` smallint unsigned DEFAULT NULL,
  `temperature` decimal(4,1) DEFAULT NULL,
  `oxygen_saturation` smallint unsigned DEFAULT NULL,
  `height_cm` decimal(5,2) DEFAULT NULL,
  `weight_kg` decimal(5,2) DEFAULT NULL,
  `bmi` decimal(4,2) DEFAULT NULL,
  `bmi_category` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `visual_acuity_right` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '20/20',
  `visual_acuity_left` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '20/20',
  `visual_acuity_is_corrected` tinyint(1) NOT NULL DEFAULT '0',
  `color_vision` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Normal',
  `hearing` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Normal',
  `general_appearance` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Conscious, coherent, ambulatory, well-nourished',
  `skin` json DEFAULT NULL,
  `heent` json DEFAULT NULL,
  `neck` json DEFAULT NULL,
  `chest_lungs` json DEFAULT NULL,
  `heart` json DEFAULT NULL,
  `abdomen` json DEFAULT NULL,
  `musculoskeletal` json DEFAULT NULL,
  `neurological` json DEFAULT NULL,
  `dental` json DEFAULT NULL,
  `chest_xray_findings` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `chest_xray_date` date DEFAULT NULL,
  `laboratory_notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `clinical_findings` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `medical_recommendations` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `fitness_assessment` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Class A',
  `fitness_activities` json DEFAULT NULL,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'completed',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `physical_examinations_pe_number_unique` (`pe_number`),
  KEY `physical_examinations_patient_id_foreign` (`patient_id`),
  KEY `physical_examinations_academic_year_id_foreign` (`academic_year_id`),
  KEY `physical_examinations_examiner_id_foreign` (`examiner_id`),
  KEY `physical_examinations_clinician_id_foreign` (`clinician_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.physical_examinations: ~0 rows (approximately)
DELETE FROM `physical_examinations`;

-- Dumping structure for table clinic_management_demo.physical_exam_schedules
DROP TABLE IF EXISTS `physical_exam_schedules`;
CREATE TABLE IF NOT EXISTS `physical_exam_schedules` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `schedule_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `purpose` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Annual Physical Exam',
  `target_classification` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'student',
  `academic_year_id` bigint unsigned DEFAULT NULL,
  `college_id` bigint unsigned DEFAULT NULL,
  `program_id` bigint unsigned DEFAULT NULL,
  `year_level` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `office_department` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `scheduled_date` date NOT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `venue` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `capacity` int unsigned DEFAULT NULL,
  `clinician_id` bigint unsigned DEFAULT NULL,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'scheduled',
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `physical_exam_schedules_schedule_number_unique` (`schedule_number`),
  KEY `physical_exam_schedules_academic_year_id_foreign` (`academic_year_id`),
  KEY `physical_exam_schedules_college_id_foreign` (`college_id`),
  KEY `physical_exam_schedules_program_id_foreign` (`program_id`),
  KEY `physical_exam_schedules_clinician_id_foreign` (`clinician_id`),
  KEY `physical_exam_schedules_created_by_foreign` (`created_by`),
  KEY `physical_exam_schedules_target_classification_index` (`target_classification`),
  KEY `physical_exam_schedules_scheduled_date_index` (`scheduled_date`),
  KEY `physical_exam_schedules_status_index` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.physical_exam_schedules: ~0 rows (approximately)
DELETE FROM `physical_exam_schedules`;

-- Dumping structure for table clinic_management_demo.physical_exam_schedule_attendees
DROP TABLE IF EXISTS `physical_exam_schedule_attendees`;
CREATE TABLE IF NOT EXISTS `physical_exam_schedule_attendees` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `physical_exam_schedule_id` bigint unsigned NOT NULL,
  `patient_id` bigint unsigned NOT NULL,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `physical_examination_id` bigint unsigned DEFAULT NULL,
  `clinic_visit_id` bigint unsigned DEFAULT NULL,
  `attended_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pes_att_unique` (`physical_exam_schedule_id`,`patient_id`),
  KEY `fk_pes_att_pat` (`patient_id`),
  KEY `fk_pes_att_pe` (`physical_examination_id`),
  KEY `fk_pes_att_vis` (`clinic_visit_id`),
  KEY `physical_exam_schedule_attendees_status_index` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.physical_exam_schedule_attendees: ~0 rows (approximately)
DELETE FROM `physical_exam_schedule_attendees`;

-- Dumping structure for table clinic_management_demo.programs
DROP TABLE IF EXISTS `programs`;
CREATE TABLE IF NOT EXISTS `programs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `college_id` bigint unsigned NOT NULL,
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `degree_level` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Undergraduate',
  `years` tinyint unsigned NOT NULL DEFAULT '4',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `programs_code_unique` (`code`),
  KEY `programs_college_id_foreign` (`college_id`),
  KEY `programs_is_active_index` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.programs: ~18 rows (approximately)
DELETE FROM `programs`;
INSERT INTO `programs` (`id`, `college_id`, `code`, `name`, `degree_level`, `years`, `is_active`, `created_at`, `updated_at`) VALUES
	(1, 1, 'BSIT', 'Bachelor of Science in Information Technology', 'Undergraduate', 4, 1, '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(2, 1, 'BSCS', 'Bachelor of Science in Computer Science', 'Undergraduate', 4, 1, '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(3, 2, 'BSCE', 'Bachelor of Science in Civil Engineering', 'Undergraduate', 4, 1, '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(4, 2, 'BSEE', 'Bachelor of Science in Electrical Engineering', 'Undergraduate', 4, 1, '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(5, 3, 'BSN', 'Bachelor of Science in Nursing', 'Undergraduate', 4, 1, '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(6, 4, 'BSBA', 'Bachelor of Science in Business Administration', 'Undergraduate', 4, 1, '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(7, 4, 'BSA', 'Bachelor of Science in Accountancy', 'Undergraduate', 4, 1, '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(8, 5, 'BSED', 'Bachelor of Secondary Education', 'Undergraduate', 4, 1, '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(9, 5, 'BEED', 'Bachelor of Elementary Education', 'Undergraduate', 4, 1, '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(10, 6, 'BSCRIM', 'Bachelor of Science in Criminology', 'Undergraduate', 4, 1, '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(11, 6, 'BSFS', 'Bachelor of Science in Forensic Science', 'Undergraduate', 4, 1, '2026-11-06 14:28:39', '2026-11-06 14:28:39'),
	(12, 5, 'BACOMM', 'Bachelor of Arts in Communication', 'Undergraduate', 4, 1, '2026-11-06 14:28:39', '2026-11-06 14:28:39'),
	(13, 7, 'BSHM', 'Bachelor of Science in Hospitality Management', 'Undergraduate', 4, 1, '2026-11-06 14:28:39', '2026-11-06 14:28:39'),
	(14, 7, 'BSTM', 'Bachelor of Science in Tourism Management', 'Undergraduate', 4, 1, '2026-11-06 14:28:39', '2026-11-06 14:28:39'),
	(15, 8, 'TESDA', 'TESDA Technical-Vocational Programs', 'Certificate / Diploma', 2, 1, '2026-11-06 14:28:39', '2026-11-06 14:28:39'),
	(16, 8, 'SHS', 'Senior High School (Grades 11-12)', 'Basic Education', 2, 1, '2026-11-06 14:28:39', '2026-11-06 14:28:39'),
	(17, 8, 'JHS', 'Junior High School (Grades 7-10)', 'Basic Education', 4, 1, '2026-11-06 14:28:39', '2026-11-06 14:28:39'),
	(18, 8, 'ELEM', 'Elementary Education (Grades 1-6)', 'Basic Education', 6, 1, '2026-11-06 14:28:39', '2026-11-06 14:28:39');

-- Dumping structure for table clinic_management_demo.roles
DROP TABLE IF EXISTS `roles`;
CREATE TABLE IF NOT EXISTS `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.roles: ~5 rows (approximately)
DELETE FROM `roles`;
INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
	(1, 'Super Admin', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(2, 'Administrator', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(3, 'Doctor', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(4, 'Nurse', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(5, 'Receptionist', 'web', '2026-11-06 05:01:02', '2026-11-06 05:01:02');

-- Dumping structure for table clinic_management_demo.role_has_permissions
DROP TABLE IF EXISTS `role_has_permissions`;
CREATE TABLE IF NOT EXISTS `role_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `role_has_permissions_role_id_foreign` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.role_has_permissions: ~194 rows (approximately)
DELETE FROM `role_has_permissions`;
INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
	(1, 2),
	(2, 2),
	(3, 2),
	(4, 2),
	(5, 2),
	(6, 2),
	(14, 2),
	(15, 2),
	(16, 2),
	(17, 2),
	(18, 2),
	(20, 2),
	(21, 2),
	(22, 2),
	(23, 2),
	(24, 2),
	(25, 2),
	(26, 2),
	(27, 2),
	(28, 2),
	(29, 2),
	(30, 2),
	(31, 2),
	(32, 2),
	(33, 2),
	(34, 2),
	(35, 2),
	(36, 2),
	(37, 2),
	(38, 2),
	(39, 2),
	(40, 2),
	(41, 2),
	(42, 2),
	(43, 2),
	(44, 2),
	(45, 2),
	(46, 2),
	(47, 2),
	(48, 2),
	(49, 2),
	(50, 2),
	(51, 2),
	(52, 2),
	(53, 2),
	(54, 2),
	(55, 2),
	(56, 2),
	(57, 2),
	(58, 2),
	(59, 2),
	(60, 2),
	(61, 2),
	(62, 2),
	(63, 2),
	(64, 2),
	(65, 2),
	(66, 2),
	(67, 2),
	(68, 2),
	(69, 2),
	(70, 2),
	(71, 2),
	(72, 2),
	(73, 2),
	(74, 2),
	(75, 2),
	(76, 2),
	(77, 2),
	(78, 2),
	(79, 2),
	(80, 2),
	(81, 2),
	(82, 2),
	(83, 2),
	(84, 2),
	(85, 2),
	(86, 2),
	(87, 2),
	(88, 2),
	(89, 2),
	(90, 2),
	(91, 2),
	(92, 2),
	(93, 2),
	(94, 2),
	(95, 2),
	(96, 2),
	(97, 2),
	(1, 3),
	(36, 3),
	(37, 3),
	(38, 3),
	(41, 3),
	(42, 3),
	(43, 3),
	(46, 3),
	(47, 3),
	(48, 3),
	(51, 3),
	(52, 3),
	(53, 3),
	(55, 3),
	(56, 3),
	(57, 3),
	(58, 3),
	(59, 3),
	(60, 3),
	(69, 3),
	(72, 3),
	(73, 3),
	(74, 3),
	(75, 3),
	(76, 3),
	(78, 3),
	(79, 3),
	(80, 3),
	(82, 3),
	(83, 3),
	(84, 3),
	(86, 3),
	(87, 3),
	(88, 3),
	(90, 3),
	(91, 3),
	(92, 3),
	(94, 3),
	(95, 3),
	(96, 3),
	(1, 4),
	(32, 4),
	(33, 4),
	(34, 4),
	(36, 4),
	(37, 4),
	(38, 4),
	(41, 4),
	(42, 4),
	(43, 4),
	(46, 4),
	(47, 4),
	(48, 4),
	(51, 4),
	(52, 4),
	(53, 4),
	(55, 4),
	(56, 4),
	(57, 4),
	(58, 4),
	(59, 4),
	(60, 4),
	(61, 4),
	(62, 4),
	(63, 4),
	(65, 4),
	(66, 4),
	(67, 4),
	(69, 4),
	(70, 4),
	(71, 4),
	(72, 4),
	(73, 4),
	(74, 4),
	(75, 4),
	(76, 4),
	(78, 4),
	(79, 4),
	(80, 4),
	(82, 4),
	(83, 4),
	(84, 4),
	(86, 4),
	(87, 4),
	(88, 4),
	(90, 4),
	(91, 4),
	(92, 4),
	(94, 4),
	(95, 4),
	(96, 4),
	(1, 5),
	(36, 5),
	(37, 5),
	(38, 5),
	(41, 5),
	(42, 5),
	(43, 5),
	(46, 5),
	(47, 5),
	(48, 5),
	(51, 5),
	(74, 5),
	(75, 5),
	(94, 5);

-- Dumping structure for table clinic_management_demo.sessions
DROP TABLE IF EXISTS `sessions`;
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.sessions: ~1 rows (approximately)
DELETE FROM `sessions`;
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('PcNS2fulV8cBGzIMBV0t5GaZiQ14Af36MxtdGCwK', 2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'eyJfdG9rZW4iOiJ3Wm95WlB1aHB4V1MyVHViRGtZbEx5UkVxZGpTTVNoMVV4NE51a210IiwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjIsIl9wcmV2aW91cyI6eyJ1cmwiOiJodHRwOlwvXC9jbGluaWMuZGV2LmNvbVwvcGF0aWVudHMiLCJyb3V0ZSI6InBhdGllbnRzLmluZGV4In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1796910852);

-- Dumping structure for table clinic_management_demo.settings
DROP TABLE IF EXISTS `settings`;
CREATE TABLE IF NOT EXISTS `settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `group` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'general',
  `key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `settings_key_unique` (`key`),
  KEY `settings_group_index` (`group`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.settings: ~45 rows (approximately)
DELETE FROM `settings`;
INSERT INTO `settings` (`id`, `group`, `key`, `value`, `created_at`, `updated_at`) VALUES
	(1, 'university', 'university_name', 'NORTHWESTERN VISAYAN COLLEGES INC.', '2026-11-06 05:01:02', '2026-11-09 05:40:02'),
	(2, 'university', 'university_short_name', 'NVC', '2026-11-06 05:01:02', '2026-11-09 05:40:02'),
	(3, 'university', 'university_campus', 'Main Campus, Surigao City', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(4, 'university', 'university_address', 'Narciso Street, Surigao City, Surigao del Norte, Philippines', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(5, 'university', 'university_president', 'Dr. Gregorio Z. Gamboa Jr.', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(6, 'university', 'university_website', 'https://NVC.edu.ph', '2026-11-06 05:01:02', '2026-12-01 12:55:11'),
	(7, 'general', 'clinic_name', 'University Health Department', '2026-11-06 05:01:02', '2026-11-09 08:21:13'),
	(8, 'general', 'clinic_head', 'Dr. Maria Elena Santos, MD', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(9, 'general', 'clinic_license_no', 'DOH-R13-CLN-2026-088', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(10, 'general', 'clinic_email', 'clinic@NVC.edu.ph', '2026-11-06 05:01:02', '2026-12-01 12:55:11'),
	(11, 'general', 'clinic_phone', '+63 (86) 826-0135', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(12, 'general', 'clinic_address', 'Ground Floor, Student Services Center, NVC Main Campus', '2026-11-06 05:01:02', '2026-12-01 12:55:11'),
	(13, 'general', 'date_format', 'M d, Y', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(14, 'general', 'table_page_length', '10', '2026-11-06 05:01:02', '2026-11-11 00:37:36'),
	(15, 'backup', 'backup_enabled', '1', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(16, 'backup', 'backup_retention_days', '30', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(17, 'security', 'audit_log_retention_days', '365', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(18, 'branding', 'logo_original', 'logos/original_XCERfeLshsQf.png', '2026-11-06 05:01:02', '2026-12-04 07:33:23'),
	(19, 'branding', 'logo_large', 'logos/large_XCERfeLshsQf.png', '2026-11-06 05:01:02', '2026-12-04 07:33:23'),
	(20, 'branding', 'logo_medium', 'logos/medium_XCERfeLshsQf.png', '2026-11-06 05:01:02', '2026-12-04 07:33:23'),
	(21, 'branding', 'logo_small', 'logos/small_XCERfeLshsQf.png', '2026-11-06 05:01:02', '2026-12-04 07:33:23'),
	(22, 'branding', 'logo_favicon', 'logos/favicon_XCERfeLshsQf.png', '2026-11-06 05:01:02', '2026-12-04 07:33:23'),
	(23, 'branding', 'logo_transparent', 'logos/transparent_XCERfeLshsQf.png', '2026-11-06 05:01:02', '2026-12-04 07:33:23'),
	(24, 'branding', 'logo_seal', 'logos/seal_XCERfeLshsQf.png', '2026-11-06 05:01:02', '2026-12-04 07:33:23'),
	(25, 'branding', 'logo_grayscale', 'logos/grayscale_XCERfeLshsQf.png', '2026-11-06 05:01:02', '2026-12-04 07:33:23'),
	(26, 'branding', 'logo_watermark', 'logos/watermark_XCERfeLshsQf.png', '2026-11-06 05:01:02', '2026-12-04 07:33:23'),
	(27, 'branding', 'logo_compact', 'logos/small_XCERfeLshsQf.png', '2026-11-06 05:01:02', '2026-12-04 07:33:23'),
	(28, 'branding', 'logo_print_enabled', '1', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(29, 'branding', 'logo_print_variant', 'seal', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(30, 'branding', 'logo_print_size', 'medium', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(31, 'branding', 'logo_print_position', 'left', '2026-11-06 05:01:02', '2026-11-06 05:01:02'),
	(32, 'branding', 'logo_primary', 'logos/large_XCERfeLshsQf.png', '2026-11-06 05:01:02', '2026-12-04 07:33:23'),
	(33, 'features', 'feature_lock_display_mode', 'badge', '2026-11-09 05:54:05', '2026-11-09 05:54:05'),
	(34, 'features', 'feature_dashboard', '1', '2026-11-09 05:54:05', '2026-11-09 07:48:09'),
	(35, 'features', 'feature_patients', '1', '2026-11-09 05:54:05', '2026-11-09 07:48:09'),
	(36, 'features', 'feature_logbook', '1', '2026-11-09 05:54:05', '2026-11-09 07:48:09'),
	(37, 'features', 'feature_medical_consultations', '0', '2026-11-09 05:54:05', '2026-11-10 05:51:22'),
	(38, 'features', 'feature_dental_consultations', '0', '2026-11-09 05:54:05', '2026-11-10 05:51:22'),
	(39, 'features', 'feature_emergency_first_aid', '0', '2026-11-09 05:54:05', '2026-11-10 05:51:22'),
	(40, 'features', 'feature_physical_examinations', '0', '2026-11-09 05:54:05', '2026-11-09 06:21:51'),
	(41, 'features', 'feature_pharmacy_dispensing', '0', '2026-11-09 05:54:05', '2026-11-09 06:21:51'),
	(42, 'features', 'feature_pharmacy_inventory', '0', '2026-11-09 05:54:05', '2026-11-09 06:21:51'),
	(43, 'features', 'feature_reports_analytics', '0', '2026-11-09 05:54:05', '2026-11-09 05:56:13'),
	(44, 'features', 'feature_administration', '0', '2026-11-09 05:54:05', '2026-11-09 05:56:13'),
	(45, 'features', 'feature_configuration_backups', '0', '2026-11-09 05:54:05', '2026-11-09 05:56:13');

-- Dumping structure for table clinic_management_demo.users
DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `google_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `last_login_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_google_id_unique` (`google_id`),
  KEY `users_is_active_name_index` (`is_active`,`name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table clinic_management_demo.users: ~5 rows (approximately)
DELETE FROM `users`;
INSERT INTO `users` (`id`, `name`, `email`, `phone`, `email_verified_at`, `password`, `google_id`, `avatar`, `is_active`, `last_login_at`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, 'System Administrator', 'admin@clinic.test', NULL, '2026-11-06 05:01:02', '$2y$12$/J35bV2qJHlN93udhGu4DujqTfmwnwcWGBzucggkgHpKsvPcKNM0S', NULL, NULL, 1, '2026-12-04 07:27:20', NULL, '2026-11-06 05:01:02', '2026-12-04 07:27:20'),
	(2, 'Super Admin (NVC)', 'apiloton1@snsu.edu.ph', NULL, '2026-11-06 05:01:02', '$2y$12$y.azOdFS/51NdpEKCSLg2up4PsbpTi/Sfqjtu2VjwIv5Xi0jO.JMW', '117952079880321133596', 'https://lh3.googleusercontent.com/a/ACg8ocICxZuvbmnED8B5vH9nAzZ75oj4EyyJOq04YOMO7jxaSaNGZqsv=s96-c', 1, '2026-12-10 13:53:13', '1nNPX04zLjIzRbUb2ixWzaumNU8RiZU2s9tDZ0gYV6LLFovFMPa7AxuyjDI7', '2026-11-06 05:01:03', '2026-12-10 13:53:13'),
	(3, 'Super Admin (ADSSU)', 'alpiloton@adssu.edu.ph', NULL, '2026-11-06 05:01:03', '$2y$12$ifiu1hUHVAOPYBFFbfSrzeIXMCP12dkl5y5aExWP5EVpF9Jh.bKrC', NULL, NULL, 1, NULL, NULL, '2026-11-06 05:01:03', '2026-11-06 05:01:03'),
	(4, 'ANTONIO JR. PILOTON', 'antoniojrpiloton@gmail.com', NULL, NULL, NULL, '112090857259724913006', 'https://lh3.googleusercontent.com/a/ACg8ocKkyDZe64PBZKwzpp0RZycR0EkIrvLozpRb9PuWO14e-MU6Upk=s96-c', 1, '2026-11-09 06:09:55', 'LxCiupiHx6kJOSVG76zPsLhkqF2YzeMGDXBitF691nJvH04JqijhIvh8C4uS', '2026-11-09 06:09:55', '2026-11-09 06:09:55'),
	(5, 'DR. CARMINA V. DELOS REYES, MD', 'carmina.delosreyes@nvc.edu.ph', '+63 918 222 3344', NULL, '$2y$12$fke9ZiYA6Qks5TWcfECzbOQvgR93QfGlSN7hNO2qBB7hpXQqtPSYm', NULL, NULL, 1, '2026-12-10 06:07:34', NULL, '2026-12-10 06:07:14', '2026-12-10 06:07:34');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
