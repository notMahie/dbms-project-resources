-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: hms_db
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admissions`
--

DROP TABLE IF EXISTS `admissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admissions` (
  `admission_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `bed_id` int NOT NULL,
  `doctor_id` int NOT NULL,
  `admit_datetime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `discharge_datetime` datetime DEFAULT NULL,
  `reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('Admitted','Discharged') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Admitted',
  PRIMARY KEY (`admission_id`),
  KEY `patient_id` (`patient_id`),
  KEY `bed_id` (`bed_id`),
  KEY `doctor_id` (`doctor_id`),
  KEY `idx_admissions_status` (`status`),
  CONSTRAINT `admissions_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`),
  CONSTRAINT `admissions_ibfk_2` FOREIGN KEY (`bed_id`) REFERENCES `beds` (`bed_id`),
  CONSTRAINT `admissions_ibfk_3` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`),
  CONSTRAINT `admissions_chk_1` CHECK (((`discharge_datetime` is null) or (`discharge_datetime` >= `admit_datetime`)))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admissions`
--

LOCK TABLES `admissions` WRITE;
/*!40000 ALTER TABLE `admissions` DISABLE KEYS */;
INSERT INTO `admissions` VALUES (1,4,5,5,'2026-11-25 08:00:00',NULL,'Femur fracture surgery','Admitted'),(2,1,6,1,'2026-12-15 20:30:00',NULL,'Unstable angina','Admitted'),(3,9,7,2,'2026-12-17 02:15:00',NULL,'Cardiac monitoring after arrhythmia','Admitted'),(4,7,1,7,'2026-10-10 09:00:00','2026-10-14 11:00:00','Uncontrolled diabetes','Discharged'),(5,3,10,4,'2026-11-05 17:00:00','2026-11-08 10:00:00','Dengue fever observation','Discharged'),(6,12,3,6,'2026-12-01 16:00:00','2026-12-03 12:00:00','Acute gastritis','Discharged');
/*!40000 ALTER TABLE `admissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `appointments`
--

DROP TABLE IF EXISTS `appointments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointments` (
  `appointment_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `doctor_id` int NOT NULL,
  `appointment_datetime` datetime NOT NULL,
  `status` enum('Scheduled','Completed','Cancelled','No-Show') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Scheduled',
  `reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`appointment_id`),
  UNIQUE KEY `doctor_id` (`doctor_id`,`appointment_datetime`),
  KEY `idx_appointments_date` (`appointment_datetime`),
  KEY `idx_appointments_patient` (`patient_id`),
  CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`),
  CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointments`
--

LOCK TABLES `appointments` WRITE;
/*!40000 ALTER TABLE `appointments` DISABLE KEYS */;
INSERT INTO `appointments` VALUES (1,1,1,'2026-11-02 10:00:00','Completed','Chest pain'),(2,2,3,'2026-11-03 11:00:00','Completed','Recurring headache'),(3,3,4,'2026-11-05 09:30:00','Completed','Fever in child'),(4,4,5,'2026-11-07 14:00:00','Completed','Knee pain'),(5,5,6,'2026-11-10 10:30:00','Completed','Cough and cold'),(6,6,2,'2026-11-12 12:00:00','Completed','High blood pressure'),(7,7,7,'2026-11-15 09:00:00','Completed','Diabetes follow-up'),(8,8,3,'2026-11-18 15:00:00','Completed','Migraine'),(9,9,1,'2026-11-20 10:00:00','Completed','Palpitations'),(10,10,5,'2026-11-24 11:30:00','Completed','Fracture follow-up'),(11,11,8,'2026-11-28 09:30:00','Completed','Vaccination consultation'),(12,12,6,'2026-12-01 13:00:00','Completed','Abdominal pain'),(13,13,4,'2026-12-03 10:00:00','Cancelled','Routine checkup'),(14,14,7,'2026-12-05 16:00:00','No-Show','Back pain'),(15,15,2,'2026-12-08 11:00:00','Cancelled','ECG review'),(16,1,1,'2026-12-21 10:00:00','Scheduled','Follow-up'),(17,3,4,'2026-12-21 11:00:00','Scheduled','Follow-up after fever'),(18,5,6,'2026-12-22 09:30:00','Scheduled','Cough follow-up'),(19,9,1,'2026-12-23 10:30:00','Scheduled','ECG'),(20,15,2,'2026-12-24 12:00:00','Scheduled','Rescheduled ECG review');
/*!40000 ALTER TABLE `appointments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `beds`
--

DROP TABLE IF EXISTS `beds`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `beds` (
  `bed_id` int NOT NULL AUTO_INCREMENT,
  `room_id` int NOT NULL,
  `bed_number` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('Available','Occupied','Maintenance') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Available',
  PRIMARY KEY (`bed_id`),
  UNIQUE KEY `room_id` (`room_id`,`bed_number`),
  CONSTRAINT `beds_ibfk_1` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`room_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `beds`
--

LOCK TABLES `beds` WRITE;
/*!40000 ALTER TABLE `beds` DISABLE KEYS */;
INSERT INTO `beds` VALUES (1,1,'B1','Available'),(2,1,'B2','Available'),(3,2,'B1','Available'),(4,2,'B2','Available'),(5,3,'B1','Occupied'),(6,4,'B1','Occupied'),(7,5,'B1','Occupied'),(8,5,'B2','Available'),(9,6,'B1','Available'),(10,7,'B1','Available'),(11,7,'B2','Maintenance'),(12,1,'B3','Available');
/*!40000 ALTER TABLE `beds` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bill_items`
--

DROP TABLE IF EXISTS `bill_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bill_items` (
  `bill_item_id` int NOT NULL AUTO_INCREMENT,
  `bill_id` int NOT NULL,
  `item_type` enum('Consultation','Room','Medicine','Lab Test','Other') COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `line_total` decimal(12,2) GENERATED ALWAYS AS ((`quantity` * `unit_price`)) STORED,
  PRIMARY KEY (`bill_item_id`),
  KEY `bill_id` (`bill_id`),
  CONSTRAINT `bill_items_ibfk_1` FOREIGN KEY (`bill_id`) REFERENCES `bills` (`bill_id`) ON DELETE CASCADE,
  CONSTRAINT `bill_items_chk_1` CHECK ((`quantity` > 0)),
  CONSTRAINT `bill_items_chk_2` CHECK ((`unit_price` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bill_items`
--

LOCK TABLES `bill_items` WRITE;
/*!40000 ALTER TABLE `bill_items` DISABLE KEYS */;
INSERT INTO `bill_items` (`bill_item_id`, `bill_id`, `item_type`, `description`, `quantity`, `unit_price`) VALUES (1,1,'Consultation','Cardiology consultation',1,1500.00),(2,1,'Lab Test','Lipid Profile',1,800.00),(3,1,'Lab Test','CBC (Complete Blood Count)',1,500.00),(4,1,'Medicine','Ecosprin 75',30,1.50),(5,1,'Medicine','Atova 10',30,10.00),(6,2,'Consultation','Neurology consultation',1,1500.00),(7,2,'Medicine','Napa 500',15,2.00),(8,2,'Medicine','Seclo 20',14,6.00),(9,3,'Consultation','Pediatric consultation',1,1000.00),(10,3,'Lab Test','CBC (Complete Blood Count)',1,500.00),(11,3,'Medicine','Napa Syrup',1,60.00),(12,3,'Medicine','Alatrol',3,2.50),(13,4,'Consultation','Orthopedic consultation',1,1300.00),(14,4,'Medicine','Brufen 400',14,3.00),(15,4,'Medicine','Flexi Gel',1,90.00),(16,5,'Consultation','General medicine consultation',1,800.00),(17,5,'Lab Test','CBC (Complete Blood Count)',1,500.00),(18,5,'Medicine','Alatrol',5,2.50),(19,5,'Medicine','Moxacil 500',15,12.00),(20,6,'Consultation','Cardiology consultation',1,1200.00),(21,6,'Lab Test','Serum Creatinine',1,400.00),(22,6,'Medicine','Amdocal 5',30,4.50),(23,7,'Consultation','General medicine consultation',1,800.00),(24,7,'Lab Test','Fasting Blood Sugar',1,150.00),(25,7,'Lab Test','HbA1c',1,900.00),(26,7,'Medicine','Glucomin 500',60,5.00),(27,8,'Consultation','Cardiology consultation',1,1500.00),(28,8,'Lab Test','Lipid Profile',1,800.00),(29,8,'Medicine','Ecosprin 75',30,1.50),(30,8,'Medicine','Amdocal 5',30,4.50),(31,9,'Room','General room G-101, 4 days',4,1000.00),(32,9,'Consultation','Daily doctor rounds',4,800.00),(33,9,'Medicine','Ceftron 1g injection',4,150.00),(34,9,'Other','Nursing care',1,1500.00),(35,10,'Room','General room P-501, 3 days',3,1200.00),(36,10,'Consultation','Daily doctor rounds',3,1000.00),(37,10,'Lab Test','Dengue NS1 Antigen',1,1200.00),(38,10,'Medicine','Napa Syrup',6,60.00),(39,11,'Room','General room G-102, 2 days',2,1000.00),(40,11,'Consultation','Daily doctor rounds',2,800.00),(41,11,'Medicine','Ceftron 1g injection',2,150.00),(42,11,'Other','Nursing care',1,800.00),(43,12,'Room','Private room O-201, 24 days',24,3000.00),(44,12,'Other','Surgery charge',1,60000.00),(45,12,'Consultation','Doctor rounds',5,1300.00),(46,12,'Medicine','Ceftron 1g injection',10,150.00),(47,13,'Room','Private room C-301, 4 days',4,3500.00),(48,13,'Consultation','Daily doctor rounds',4,1500.00),(49,14,'Room','ICU-1, 3 days',3,8000.00),(50,14,'Consultation','Daily doctor rounds',3,1200.00);
/*!40000 ALTER TABLE `bill_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bills`
--

DROP TABLE IF EXISTS `bills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bills` (
  `bill_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `visit_id` int DEFAULT NULL,
  `admission_id` int DEFAULT NULL,
  `bill_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `total_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `status` enum('Unpaid','Partial','Paid') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Unpaid',
  PRIMARY KEY (`bill_id`),
  KEY `patient_id` (`patient_id`),
  KEY `visit_id` (`visit_id`),
  KEY `admission_id` (`admission_id`),
  KEY `idx_bills_status` (`status`),
  CONSTRAINT `bills_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`),
  CONSTRAINT `bills_ibfk_2` FOREIGN KEY (`visit_id`) REFERENCES `visits` (`visit_id`),
  CONSTRAINT `bills_ibfk_3` FOREIGN KEY (`admission_id`) REFERENCES `admissions` (`admission_id`),
  CONSTRAINT `bills_chk_1` CHECK ((`total_amount` >= 0)),
  CONSTRAINT `bills_chk_2` CHECK (((`visit_id` is not null) or (`admission_id` is not null)))
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bills`
--

LOCK TABLES `bills` WRITE;
/*!40000 ALTER TABLE `bills` DISABLE KEYS */;
INSERT INTO `bills` VALUES (1,1,1,NULL,'2026-11-02 11:00:00',3145.00,'Paid'),(2,2,2,NULL,'2026-11-03 12:00:00',1614.00,'Paid'),(3,3,3,NULL,'2026-11-05 10:30:00',1567.50,'Paid'),(4,4,4,NULL,'2026-11-07 15:00:00',1432.00,'Partial'),(5,5,5,NULL,'2026-11-10 12:00:00',1492.50,'Paid'),(6,6,6,NULL,'2026-11-12 13:00:00',1735.00,'Paid'),(7,7,7,NULL,'2026-11-15 10:30:00',2150.00,'Unpaid'),(8,9,9,NULL,'2026-11-20 11:30:00',2480.00,'Partial'),(9,7,NULL,4,'2026-10-14 12:00:00',9300.00,'Paid'),(10,3,NULL,5,'2026-11-08 11:00:00',8160.00,'Paid'),(11,12,NULL,6,'2026-12-03 13:00:00',4700.00,'Paid'),(12,4,NULL,1,'2026-12-19 09:00:00',140000.00,'Partial'),(13,1,NULL,2,'2026-12-19 09:00:00',20000.00,'Partial'),(14,9,NULL,3,'2026-12-19 09:00:00',27600.00,'Unpaid');
/*!40000 ALTER TABLE `bills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `department_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`department_id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,'Cardiology','Building A, Floor 3'),(2,'Neurology','Building A, Floor 4'),(3,'Pediatrics','Building B, Floor 5'),(4,'Orthopedics','Building B, Floor 2'),(5,'General Medicine','Building A, Floor 1'),(6,'Administration','Main Block, Ground Floor'),(7,'Pathology','Building C, Ground Floor');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `diagnoses`
--

DROP TABLE IF EXISTS `diagnoses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `diagnoses` (
  `diagnosis_id` int NOT NULL AUTO_INCREMENT,
  `visit_id` int NOT NULL,
  `diagnosis_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `severity` enum('Mild','Moderate','Severe','Critical') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Mild',
  PRIMARY KEY (`diagnosis_id`),
  KEY `visit_id` (`visit_id`),
  CONSTRAINT `diagnoses_ibfk_1` FOREIGN KEY (`visit_id`) REFERENCES `visits` (`visit_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `diagnoses`
--

LOCK TABLES `diagnoses` WRITE;
/*!40000 ALTER TABLE `diagnoses` DISABLE KEYS */;
INSERT INTO `diagnoses` VALUES (1,1,'Unstable angina','Moderate'),(2,1,'Dyslipidemia','Mild'),(3,2,'Migraine','Mild'),(4,3,'Viral fever','Mild'),(5,4,'Osteoarthritis of knee','Moderate'),(6,5,'Upper respiratory tract infection','Mild'),(7,6,'Hypertension','Moderate'),(8,7,'Type 2 diabetes mellitus','Moderate'),(9,8,'Migraine with aura','Moderate'),(10,9,'Cardiac arrhythmia','Severe'),(11,10,'Healing forearm fracture','Moderate'),(12,11,'Routine immunization','Mild'),(13,12,'Acute gastritis','Mild');
/*!40000 ALTER TABLE `diagnoses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctors`
--

DROP TABLE IF EXISTS `doctors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctors` (
  `doctor_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `department_id` int NOT NULL,
  `specialization_id` int NOT NULL,
  `first_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `license_no` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `consultation_fee` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`doctor_id`),
  UNIQUE KEY `user_id` (`user_id`),
  UNIQUE KEY `license_no` (`license_no`),
  KEY `department_id` (`department_id`),
  KEY `specialization_id` (`specialization_id`),
  CONSTRAINT `doctors_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `doctors_ibfk_2` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`),
  CONSTRAINT `doctors_ibfk_3` FOREIGN KEY (`specialization_id`) REFERENCES `specializations` (`specialization_id`),
  CONSTRAINT `doctors_chk_1` CHECK ((`consultation_fee` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctors`
--

LOCK TABLES `doctors` WRITE;
/*!40000 ALTER TABLE `doctors` DISABLE KEYS */;
INSERT INTO `doctors` VALUES (1,2,1,1,'Rahim','Uddin','01711000001','BMDC-A-10001',1500.00),(2,3,1,1,'Nusrat','Jahan','01711000002','BMDC-A-10002',1200.00),(3,4,2,2,'Kamal','Hossain','01711000003','BMDC-A-10003',1500.00),(4,5,3,3,'Farzana','Akter','01711000004','BMDC-A-10004',1000.00),(5,6,4,4,'Mahbub','Alam','01711000005','BMDC-A-10005',1300.00),(6,7,5,5,'Sabina','Yasmin','01711000006','BMDC-A-10006',800.00),(7,8,5,5,'Tanvir','Ahmed','01711000007','BMDC-A-10007',800.00),(8,9,3,3,'Imran','Chowdhury','01711000008','BMDC-A-10008',1000.00);
/*!40000 ALTER TABLE `doctors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `insurance_providers`
--

DROP TABLE IF EXISTS `insurance_providers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `insurance_providers` (
  `insurance_id` int NOT NULL AUTO_INCREMENT,
  `provider_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `coverage_percent` decimal(5,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`insurance_id`),
  UNIQUE KEY `provider_name` (`provider_name`),
  CONSTRAINT `insurance_providers_chk_1` CHECK ((`coverage_percent` between 0 and 100))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `insurance_providers`
--

LOCK TABLES `insurance_providers` WRITE;
/*!40000 ALTER TABLE `insurance_providers` DISABLE KEYS */;
INSERT INTO `insurance_providers` VALUES (1,'Green Delta Insurance','09611000001',70.00),(2,'Pragati Life Insurance','09611000002',60.00),(3,'Popular Life Insurance','09611000003',50.00),(4,'Sadharan Bima','09611000004',80.00);
/*!40000 ALTER TABLE `insurance_providers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lab_orders`
--

DROP TABLE IF EXISTS `lab_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lab_orders` (
  `lab_order_id` int NOT NULL AUTO_INCREMENT,
  `visit_id` int NOT NULL,
  `test_id` int NOT NULL,
  `ordered_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('Ordered','Sample Collected','Completed','Cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Ordered',
  PRIMARY KEY (`lab_order_id`),
  KEY `visit_id` (`visit_id`),
  KEY `test_id` (`test_id`),
  CONSTRAINT `lab_orders_ibfk_1` FOREIGN KEY (`visit_id`) REFERENCES `visits` (`visit_id`),
  CONSTRAINT `lab_orders_ibfk_2` FOREIGN KEY (`test_id`) REFERENCES `lab_tests` (`test_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lab_orders`
--

LOCK TABLES `lab_orders` WRITE;
/*!40000 ALTER TABLE `lab_orders` DISABLE KEYS */;
INSERT INTO `lab_orders` VALUES (1,1,4,'2026-11-02 10:20:00','Completed'),(2,1,1,'2026-11-02 10:20:00','Completed'),(3,5,1,'2026-11-10 10:50:00','Completed'),(4,6,5,'2026-11-12 12:20:00','Completed'),(5,7,2,'2026-11-15 09:20:00','Completed'),(6,7,3,'2026-11-15 09:20:00','Completed'),(7,9,4,'2026-11-20 10:20:00','Completed'),(8,12,1,'2026-12-01 13:20:00','Completed'),(9,12,6,'2026-12-01 13:20:00','Sample Collected'),(10,3,1,'2026-11-05 09:50:00','Ordered');
/*!40000 ALTER TABLE `lab_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lab_results`
--

DROP TABLE IF EXISTS `lab_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lab_results` (
  `result_id` int NOT NULL AUTO_INCREMENT,
  `lab_order_id` int NOT NULL,
  `technician_id` int NOT NULL,
  `result_value` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remarks` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reported_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`result_id`),
  UNIQUE KEY `lab_order_id` (`lab_order_id`),
  KEY `technician_id` (`technician_id`),
  CONSTRAINT `lab_results_ibfk_1` FOREIGN KEY (`lab_order_id`) REFERENCES `lab_orders` (`lab_order_id`),
  CONSTRAINT `lab_results_ibfk_2` FOREIGN KEY (`technician_id`) REFERENCES `staff` (`staff_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lab_results`
--

LOCK TABLES `lab_results` WRITE;
/*!40000 ALTER TABLE `lab_results` DISABLE KEYS */;
INSERT INTO `lab_results` VALUES (1,1,4,'LDL 162 mg/dL','High','2026-11-02 15:00:00'),(2,2,4,'WBC 7.2 x10^9/L','Normal','2026-11-02 15:10:00'),(3,3,5,'WBC 12.8 x10^9/L','Elevated, possible infection','2026-11-10 14:00:00'),(4,4,5,'1.0 mg/dL','Normal','2026-11-12 16:00:00'),(5,5,4,'156 mg/dL','High','2026-11-15 11:00:00'),(6,6,4,'8.1 %','Poor glycemic control','2026-11-15 17:00:00'),(7,7,5,'LDL 148 mg/dL','Borderline high','2026-11-20 15:00:00'),(8,8,5,'Hb 12.4 g/dL','Normal','2026-12-01 17:00:00');
/*!40000 ALTER TABLE `lab_results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lab_tests`
--

DROP TABLE IF EXISTS `lab_tests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lab_tests` (
  `test_id` int NOT NULL AUTO_INCREMENT,
  `test_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `normal_range` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`test_id`),
  UNIQUE KEY `test_name` (`test_name`),
  CONSTRAINT `lab_tests_chk_1` CHECK ((`price` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lab_tests`
--

LOCK TABLES `lab_tests` WRITE;
/*!40000 ALTER TABLE `lab_tests` DISABLE KEYS */;
INSERT INTO `lab_tests` VALUES (1,'CBC (Complete Blood Count)',500.00,'WBC 4.0-11.0 x10^9/L'),(2,'Fasting Blood Sugar',150.00,'70-100 mg/dL'),(3,'HbA1c',900.00,'4.0-5.6 %'),(4,'Lipid Profile',800.00,'LDL below 130 mg/dL'),(5,'Serum Creatinine',400.00,'0.6-1.3 mg/dL'),(6,'Urine R/E',200.00,'No abnormal cells');
/*!40000 ALTER TABLE `lab_tests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medicine_stock`
--

DROP TABLE IF EXISTS `medicine_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medicine_stock` (
  `stock_id` int NOT NULL AUTO_INCREMENT,
  `medicine_id` int NOT NULL,
  `supplier_id` int NOT NULL,
  `batch_no` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL,
  `expiry_date` date NOT NULL,
  `purchase_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`stock_id`),
  UNIQUE KEY `medicine_id` (`medicine_id`,`batch_no`),
  KEY `supplier_id` (`supplier_id`),
  KEY `idx_stock_expiry` (`expiry_date`),
  CONSTRAINT `medicine_stock_ibfk_1` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`medicine_id`),
  CONSTRAINT `medicine_stock_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`),
  CONSTRAINT `medicine_stock_chk_1` CHECK ((`quantity` >= 0)),
  CONSTRAINT `medicine_stock_chk_2` CHECK ((`purchase_price` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medicine_stock`
--

LOCK TABLES `medicine_stock` WRITE;
/*!40000 ALTER TABLE `medicine_stock` DISABLE KEYS */;
INSERT INTO `medicine_stock` VALUES (1,1,1,'NP-2601',500,'2028-03-31',1.20),(2,1,2,'NP-2509',120,'2027-01-31',1.10),(3,2,1,'MX-2602',300,'2027-09-30',8.00),(4,3,2,'SC-2603',400,'2028-01-31',3.50),(5,4,3,'GM-2604',600,'2028-05-31',3.00),(6,5,3,'AD-2605',250,'2027-11-30',2.50),(7,6,1,'AT-2606',8,'2027-08-31',6.50),(8,7,4,'EC-2607',700,'2028-02-29',0.80),(9,8,4,'BR-2608',350,'2027-12-31',1.80),(10,9,2,'AL-2609',15,'2027-06-30',1.40),(11,10,1,'NS-2610',60,'2026-11-30',38.00),(12,11,3,'CT-2611',90,'2027-10-31',110.00),(13,12,2,'FG-2612',45,'2027-04-30',60.00);
/*!40000 ALTER TABLE `medicine_stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medicines`
--

DROP TABLE IF EXISTS `medicines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medicines` (
  `medicine_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `generic_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dosage_form` enum('Tablet','Capsule','Syrup','Injection','Ointment','Drops') COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`medicine_id`),
  CONSTRAINT `medicines_chk_1` CHECK ((`unit_price` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medicines`
--

LOCK TABLES `medicines` WRITE;
/*!40000 ALTER TABLE `medicines` DISABLE KEYS */;
INSERT INTO `medicines` VALUES (1,'Napa 500','Paracetamol','Tablet',2.00),(2,'Moxacil 500','Amoxicillin','Capsule',12.00),(3,'Seclo 20','Omeprazole','Capsule',6.00),(4,'Glucomin 500','Metformin','Tablet',5.00),(5,'Amdocal 5','Amlodipine','Tablet',4.50),(6,'Atova 10','Atorvastatin','Tablet',10.00),(7,'Ecosprin 75','Aspirin','Tablet',1.50),(8,'Brufen 400','Ibuprofen','Tablet',3.00),(9,'Alatrol','Cetirizine','Tablet',2.50),(10,'Napa Syrup','Paracetamol','Syrup',60.00),(11,'Ceftron 1g','Ceftriaxone','Injection',150.00),(12,'Flexi Gel','Diclofenac','Ointment',90.00);
/*!40000 ALTER TABLE `medicines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nurses`
--

DROP TABLE IF EXISTS `nurses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nurses` (
  `nurse_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `department_id` int NOT NULL,
  `first_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`nurse_id`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `department_id` (`department_id`),
  CONSTRAINT `nurses_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `nurses_ibfk_2` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nurses`
--

LOCK TABLES `nurses` WRITE;
/*!40000 ALTER TABLE `nurses` DISABLE KEYS */;
INSERT INTO `nurses` VALUES (1,10,1,'Salma','Khatun','01811000001'),(2,11,3,'Rima','Sultana','01811000002'),(3,12,4,'Joli','Begum','01811000003'),(4,13,5,'Mitu','Akter','01811000004');
/*!40000 ALTER TABLE `nurses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients`
--

DROP TABLE IF EXISTS `patients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients` (
  `patient_id` int NOT NULL AUTO_INCREMENT,
  `insurance_id` int DEFAULT NULL,
  `policy_no` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `first_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `gender` enum('Male','Female','Other') COLLATE utf8mb4_unicode_ci NOT NULL,
  `date_of_birth` date NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `blood_group` enum('A+','A-','B+','B-','AB+','AB-','O+','O-') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`patient_id`),
  KEY `insurance_id` (`insurance_id`),
  KEY `idx_patients_phone` (`phone`),
  KEY `idx_patients_name` (`last_name`,`first_name`),
  CONSTRAINT `patients_ibfk_1` FOREIGN KEY (`insurance_id`) REFERENCES `insurance_providers` (`insurance_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients`
--

LOCK TABLES `patients` WRITE;
/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
INSERT INTO `patients` VALUES (1,1,'GD-100231','Abdul','Karim','Male','1975-03-12','01512000001','O+','Mirpur, Dhaka','2026-12-19 12:19:36'),(2,NULL,NULL,'Shirin','Akter','Female','1988-07-21','01512000002','B+','Mymensingh Sadar','2026-12-19 12:19:36'),(3,2,'PL-200145','Rafi','Islam','Male','2018-05-09','01512000003','A+','Sarishabari, Jamalpur','2026-12-19 12:19:36'),(4,NULL,NULL,'Jamal','Uddin','Male','1969-11-30','01512000004','B-','Tangail Sadar','2026-12-19 12:19:36'),(5,NULL,NULL,'Mim','Chowdhury','Female','1995-02-14','01512000005','O+','Uttara, Dhaka','2026-12-19 12:19:36'),(6,3,'PO-300982','Anwar','Hossain','Male','1960-09-05','01512000006','AB+','Netrokona Sadar','2026-12-19 12:19:36'),(7,NULL,NULL,'Rokeya','Begum','Female','1972-01-25','01512000007','A+','Bhaluka, Mymensingh','2026-12-19 12:19:36'),(8,1,'GD-100877','Tasnim','Rahman','Female','1991-06-18','01512000008','O-','Gulshan, Dhaka','2026-12-19 12:19:36'),(9,4,'SB-400556','Habib','Khan','Male','1980-12-02','01512000009','B+','Kishoreganj Sadar','2026-12-19 12:19:36'),(10,NULL,NULL,'Sohel','Rana','Male','1985-04-27','01512000010','A-','Gazipur Chowrasta','2026-12-19 12:19:36'),(11,2,'PL-200146','Anika','Tabassum','Female','2023-08-15','01512000011','O+','Sarishabari, Jamalpur','2026-12-19 12:19:36'),(12,NULL,NULL,'Mahmuda','Khatun','Female','1978-10-10','01512000012','AB-','Muktagacha, Mymensingh','2026-12-19 12:19:36'),(13,NULL,NULL,'Fahim','Ahmed','Male','2001-03-03','01512000013','B+','Dhanmondi, Dhaka','2026-12-19 12:19:36'),(14,NULL,NULL,'Jesmin','Ara','Female','1983-08-29','01512000014',NULL,'Trishal, Mymensingh','2026-12-19 12:19:36'),(15,4,'SB-400912','Nasir','Uddin','Male','1955-05-20','01512000015','A+','Jamalpur Sadar','2026-12-19 12:19:36');
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `bill_id` int NOT NULL,
  `received_by` int NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `payment_method` enum('Cash','Card','Mobile Banking','Insurance') COLLATE utf8mb4_unicode_ci NOT NULL,
  `paid_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`payment_id`),
  KEY `bill_id` (`bill_id`),
  KEY `received_by` (`received_by`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`bill_id`) REFERENCES `bills` (`bill_id`),
  CONSTRAINT `payments_ibfk_2` FOREIGN KEY (`received_by`) REFERENCES `staff` (`staff_id`),
  CONSTRAINT `payments_chk_1` CHECK ((`amount` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,1,2,2201.50,'Insurance','2026-11-02 11:30:00'),(2,1,2,943.50,'Cash','2026-11-02 11:35:00'),(3,2,2,1614.00,'Cash','2026-11-03 12:10:00'),(4,3,3,1567.50,'Mobile Banking','2026-11-05 10:45:00'),(5,4,3,1000.00,'Cash','2026-11-07 15:10:00'),(6,5,2,1492.50,'Card','2026-11-10 12:15:00'),(7,6,3,1735.00,'Cash','2026-11-12 13:10:00'),(8,8,2,1500.00,'Card','2026-11-20 11:40:00'),(9,9,3,5000.00,'Cash','2026-10-14 12:10:00'),(10,9,3,4300.00,'Card','2026-10-14 12:20:00'),(11,10,2,4896.00,'Insurance','2026-11-08 11:15:00'),(12,10,2,3264.00,'Cash','2026-11-08 11:20:00'),(13,11,3,4700.00,'Mobile Banking','2026-12-03 13:10:00'),(14,12,2,50000.00,'Cash','2026-12-10 10:00:00'),(15,13,3,10000.00,'Card','2026-12-18 17:00:00');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prescription_items`
--

DROP TABLE IF EXISTS `prescription_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prescription_items` (
  `item_id` int NOT NULL AUTO_INCREMENT,
  `prescription_id` int NOT NULL,
  `medicine_id` int NOT NULL,
  `dosage` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `frequency` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `duration_days` int NOT NULL,
  `quantity` int NOT NULL,
  PRIMARY KEY (`item_id`),
  KEY `prescription_id` (`prescription_id`),
  KEY `medicine_id` (`medicine_id`),
  CONSTRAINT `prescription_items_ibfk_1` FOREIGN KEY (`prescription_id`) REFERENCES `prescriptions` (`prescription_id`) ON DELETE CASCADE,
  CONSTRAINT `prescription_items_ibfk_2` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`medicine_id`),
  CONSTRAINT `prescription_items_chk_1` CHECK ((`duration_days` > 0)),
  CONSTRAINT `prescription_items_chk_2` CHECK ((`quantity` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prescription_items`
--

LOCK TABLES `prescription_items` WRITE;
/*!40000 ALTER TABLE `prescription_items` DISABLE KEYS */;
INSERT INTO `prescription_items` VALUES (1,1,7,'75mg','0+1+0',30,30),(2,1,6,'10mg','0+0+1',30,30),(3,2,1,'500mg','1+1+1',5,15),(4,2,3,'20mg','1+0+0',14,14),(5,3,10,'5ml','1+1+1',5,1),(6,3,9,'5mg','0+0+1',3,3),(7,4,8,'400mg','1+0+1',7,14),(8,4,12,'topical','as needed',10,1),(9,5,9,'10mg','0+0+1',5,5),(10,5,2,'500mg','1+1+1',5,15),(11,6,5,'5mg','1+0+0',30,30),(12,7,4,'500mg','1+0+1',30,60),(13,8,1,'500mg','1+1+1',5,15),(14,9,7,'75mg','0+1+0',30,30),(15,9,5,'5mg','1+0+0',30,30),(16,10,8,'400mg','1+0+1',5,10),(17,10,3,'20mg','1+0+0',5,5),(18,11,3,'20mg','1+0+1',14,28);
/*!40000 ALTER TABLE `prescription_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prescriptions`
--

DROP TABLE IF EXISTS `prescriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prescriptions` (
  `prescription_id` int NOT NULL AUTO_INCREMENT,
  `visit_id` int NOT NULL,
  `issued_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `notes` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`prescription_id`),
  KEY `visit_id` (`visit_id`),
  CONSTRAINT `prescriptions_ibfk_1` FOREIGN KEY (`visit_id`) REFERENCES `visits` (`visit_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prescriptions`
--

LOCK TABLES `prescriptions` WRITE;
/*!40000 ALTER TABLE `prescriptions` DISABLE KEYS */;
INSERT INTO `prescriptions` VALUES (1,1,'2026-11-02 10:30:00','Take regularly. Review after lab results.'),(2,2,'2026-11-03 11:30:00','Avoid bright light during attacks.'),(3,3,'2026-11-05 10:00:00','Plenty of fluids.'),(4,4,'2026-11-07 14:30:00','Weight reduction advised.'),(5,5,'2026-11-10 11:00:00',NULL),(6,6,'2026-11-12 12:30:00','Low salt diet.'),(7,7,'2026-11-15 09:30:00','Diet control. Recheck in 1 month.'),(8,8,'2026-11-18 15:30:00',NULL),(9,9,'2026-11-20 10:30:00','Avoid caffeine.'),(10,10,'2026-11-24 12:00:00',NULL),(11,12,'2026-12-01 13:30:00','Avoid spicy food.');
/*!40000 ALTER TABLE `prescriptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rooms`
--

DROP TABLE IF EXISTS `rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rooms` (
  `room_id` int NOT NULL AUTO_INCREMENT,
  `department_id` int NOT NULL,
  `room_number` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `room_type` enum('General','Private','ICU','Operation Theatre') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'General',
  `daily_charge` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`room_id`),
  UNIQUE KEY `room_number` (`room_number`),
  KEY `department_id` (`department_id`),
  CONSTRAINT `rooms_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`),
  CONSTRAINT `rooms_chk_1` CHECK ((`daily_charge` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rooms`
--

LOCK TABLES `rooms` WRITE;
/*!40000 ALTER TABLE `rooms` DISABLE KEYS */;
INSERT INTO `rooms` VALUES (1,5,'G-101','General',1000.00),(2,5,'G-102','General',1000.00),(3,4,'O-201','Private',3000.00),(4,1,'C-301','Private',3500.00),(5,1,'ICU-1','ICU',8000.00),(6,2,'N-401','Private',3000.00),(7,3,'P-501','General',1200.00),(8,4,'OT-1','Operation Theatre',10000.00);
/*!40000 ALTER TABLE `rooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `specializations`
--

DROP TABLE IF EXISTS `specializations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `specializations` (
  `specialization_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`specialization_id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `specializations`
--

LOCK TABLES `specializations` WRITE;
/*!40000 ALTER TABLE `specializations` DISABLE KEYS */;
INSERT INTO `specializations` VALUES (1,'Cardiologist'),(5,'General Physician'),(2,'Neurologist'),(4,'Orthopedic Surgeon'),(3,'Pediatrician');
/*!40000 ALTER TABLE `specializations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff` (
  `staff_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `department_id` int NOT NULL,
  `first_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `job_title` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`staff_id`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `department_id` (`department_id`),
  CONSTRAINT `staff_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `staff_ibfk_2` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff`
--

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` VALUES (1,14,6,'Lina','Parvin','Receptionist','01911000001'),(2,15,6,'Babul','Mia','Cashier','01911000002'),(3,16,6,'Shumi','Rahman','Cashier','01911000003'),(4,17,7,'Rubel','Hasan','Lab Technician','01911000004'),(5,18,7,'Sumaiya','Islam','Lab Technician','01911000005');
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `suppliers`
--

DROP TABLE IF EXISTS `suppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `suppliers` (
  `supplier_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`supplier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `suppliers`
--

LOCK TABLES `suppliers` WRITE;
/*!40000 ALTER TABLE `suppliers` DISABLE KEYS */;
INSERT INTO `suppliers` VALUES (1,'MediSupply BD','01611000001','sales@medisupply.example'),(2,'HealthCare Distributors','01611000002','orders@healthcaredist.example'),(3,'Dhaka Pharma Traders','01611000003','info@dhakapharma.example'),(4,'Unity Medical Supplies','01611000004','contact@unitymed.example');
/*!40000 ALTER TABLE `suppliers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','doctor','nurse','staff') COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','$2y$10$placeholderplaceholderplaceholderplaceholderplaceholder1','admin',1,'2026-12-19 12:19:36'),(2,'dr.rahim','$2y$10$placeholderplaceholderplaceholderplaceholderplaceholder2','doctor',1,'2026-12-19 12:19:36'),(3,'dr.nusrat','$2y$10$placeholderplaceholderplaceholderplaceholderplaceholder3','doctor',1,'2026-12-19 12:19:36'),(4,'dr.kamal','$2y$10$placeholderplaceholderplaceholderplaceholderplaceholder4','doctor',1,'2026-12-19 12:19:36'),(5,'dr.farzana','$2y$10$placeholderplaceholderplaceholderplaceholderplaceholder5','doctor',1,'2026-12-19 12:19:36'),(6,'dr.mahbub','$2y$10$placeholderplaceholderplaceholderplaceholderplaceholder6','doctor',1,'2026-12-19 12:19:36'),(7,'dr.sabina','$2y$10$placeholderplaceholderplaceholderplaceholderplaceholder7','doctor',1,'2026-12-19 12:19:36'),(8,'dr.tanvir','$2y$10$placeholderplaceholderplaceholderplaceholderplaceholder8','doctor',1,'2026-12-19 12:19:36'),(9,'dr.imran','$2y$10$placeholderplaceholderplaceholderplaceholderplaceholder9','doctor',0,'2026-12-19 12:19:36'),(10,'nurse.salma','$2y$10$placeholderplaceholderplaceholderplaceholderplaceholder10','nurse',1,'2026-12-19 12:19:36'),(11,'nurse.rima','$2y$10$placeholderplaceholderplaceholderplaceholderplaceholder11','nurse',1,'2026-12-19 12:19:36'),(12,'nurse.joli','$2y$10$placeholderplaceholderplaceholderplaceholderplaceholder12','nurse',1,'2026-12-19 12:19:36'),(13,'nurse.mitu','$2y$10$placeholderplaceholderplaceholderplaceholderplaceholder13','nurse',1,'2026-12-19 12:19:36'),(14,'reception.lina','$2y$10$placeholderplaceholderplaceholderplaceholderplaceholder14','staff',1,'2026-12-19 12:19:36'),(15,'cashier.babul','$2y$10$placeholderplaceholderplaceholderplaceholderplaceholder15','staff',1,'2026-12-19 12:19:36'),(16,'cashier.shumi','$2y$10$placeholderplaceholderplaceholderplaceholderplaceholder16','staff',1,'2026-12-19 12:19:36'),(17,'lab.rubel','$2y$10$placeholderplaceholderplaceholderplaceholderplaceholder17','staff',1,'2026-12-19 12:19:36'),(18,'lab.sumaiya','$2y$10$placeholderplaceholderplaceholderplaceholderplaceholder18','staff',1,'2026-12-19 12:19:36');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_current_inpatients`
--

DROP TABLE IF EXISTS `v_current_inpatients`;
/*!50001 DROP VIEW IF EXISTS `v_current_inpatients`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_current_inpatients` AS SELECT 
 1 AS `admission_id`,
 1 AS `patient`,
 1 AS `room_number`,
 1 AS `bed_number`,
 1 AS `doctor`,
 1 AS `admit_datetime`,
 1 AS `days_stayed`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_department_workload`
--

DROP TABLE IF EXISTS `v_department_workload`;
/*!50001 DROP VIEW IF EXISTS `v_department_workload`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_department_workload` AS SELECT 
 1 AS `department_id`,
 1 AS `department`,
 1 AS `doctors`,
 1 AS `total_appointments`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_doctor_schedule`
--

DROP TABLE IF EXISTS `v_doctor_schedule`;
/*!50001 DROP VIEW IF EXISTS `v_doctor_schedule`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_doctor_schedule` AS SELECT 
 1 AS `appointment_id`,
 1 AS `appointment_datetime`,
 1 AS `doctor`,
 1 AS `department`,
 1 AS `patient`,
 1 AS `reason`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_patient_bill_summary`
--

DROP TABLE IF EXISTS `v_patient_bill_summary`;
/*!50001 DROP VIEW IF EXISTS `v_patient_bill_summary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_patient_bill_summary` AS SELECT 
 1 AS `patient_id`,
 1 AS `patient_name`,
 1 AS `total_billed`,
 1 AS `total_paid`,
 1 AS `balance_due`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_stock_alerts`
--

DROP TABLE IF EXISTS `v_stock_alerts`;
/*!50001 DROP VIEW IF EXISTS `v_stock_alerts`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_stock_alerts` AS SELECT 
 1 AS `medicine`,
 1 AS `batch_no`,
 1 AS `quantity`,
 1 AS `expiry_date`,
 1 AS `alert`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `visits`
--

DROP TABLE IF EXISTS `visits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visits` (
  `visit_id` int NOT NULL AUTO_INCREMENT,
  `appointment_id` int NOT NULL,
  `patient_id` int NOT NULL,
  `doctor_id` int NOT NULL,
  `visit_datetime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `symptoms` text COLLATE utf8mb4_unicode_ci,
  `notes` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`visit_id`),
  UNIQUE KEY `appointment_id` (`appointment_id`),
  KEY `doctor_id` (`doctor_id`),
  KEY `idx_visits_patient` (`patient_id`),
  CONSTRAINT `visits_ibfk_1` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`appointment_id`),
  CONSTRAINT `visits_ibfk_2` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`),
  CONSTRAINT `visits_ibfk_3` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visits`
--

LOCK TABLES `visits` WRITE;
/*!40000 ALTER TABLE `visits` DISABLE KEYS */;
INSERT INTO `visits` VALUES (1,1,1,1,'2026-11-02 10:05:00','Chest tightness on exertion','ECG done. Advised lipid profile and CBC.'),(2,2,2,3,'2026-11-03 11:05:00','Throbbing headache, nausea','No neurological deficit.'),(3,3,3,4,'2026-11-05 09:35:00','High fever for 3 days, body ache','Advised rest, fluids, CBC.'),(4,4,4,5,'2026-11-07 14:05:00','Right knee pain on walking','X-ray shows joint space narrowing.'),(5,5,5,6,'2026-11-10 10:35:00','Cough, runny nose, sore throat','Mild throat congestion.'),(6,6,6,2,'2026-11-12 12:05:00','Headache, BP 160/100','Started antihypertensive. Creatinine ordered.'),(7,7,7,7,'2026-11-15 09:05:00','Increased thirst, frequent urination','Blood sugar tests ordered.'),(8,8,8,3,'2026-11-18 15:05:00','Headache with visual aura','MRI not required at this stage.'),(9,9,9,1,'2026-11-20 10:05:00','Irregular heartbeat, dizziness','Holter monitoring advised. Lipid profile ordered.'),(10,10,10,5,'2026-11-24 11:35:00','Follow-up of forearm fracture','Healing well. Continue pain relief.'),(11,11,11,8,'2026-11-28 09:35:00','Routine immunization query','Growth normal. Vaccine schedule explained.'),(12,12,12,6,'2026-12-01 13:05:00','Upper abdominal pain, acidity','CBC and urine test ordered.');
/*!40000 ALTER TABLE `visits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `v_current_inpatients`
--

/*!50001 DROP VIEW IF EXISTS `v_current_inpatients`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_current_inpatients` AS select `a`.`admission_id` AS `admission_id`,concat(`p`.`first_name`,' ',`p`.`last_name`) AS `patient`,`r`.`room_number` AS `room_number`,`b`.`bed_number` AS `bed_number`,concat('Dr. ',`d`.`first_name`,' ',`d`.`last_name`) AS `doctor`,`a`.`admit_datetime` AS `admit_datetime`,greatest(1,(to_days(curdate()) - to_days(`a`.`admit_datetime`))) AS `days_stayed` from ((((`admissions` `a` join `patients` `p` on((`a`.`patient_id` = `p`.`patient_id`))) join `beds` `b` on((`a`.`bed_id` = `b`.`bed_id`))) join `rooms` `r` on((`b`.`room_id` = `r`.`room_id`))) join `doctors` `d` on((`a`.`doctor_id` = `d`.`doctor_id`))) where (`a`.`status` = 'Admitted') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_department_workload`
--

/*!50001 DROP VIEW IF EXISTS `v_department_workload`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_department_workload` AS select `dep`.`department_id` AS `department_id`,`dep`.`name` AS `department`,count(distinct `d`.`doctor_id`) AS `doctors`,count(`a`.`appointment_id`) AS `total_appointments` from ((`departments` `dep` left join `doctors` `d` on((`d`.`department_id` = `dep`.`department_id`))) left join `appointments` `a` on((`a`.`doctor_id` = `d`.`doctor_id`))) group by `dep`.`department_id`,`dep`.`name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_doctor_schedule`
--

/*!50001 DROP VIEW IF EXISTS `v_doctor_schedule`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_doctor_schedule` AS select `a`.`appointment_id` AS `appointment_id`,`a`.`appointment_datetime` AS `appointment_datetime`,concat('Dr. ',`d`.`first_name`,' ',`d`.`last_name`) AS `doctor`,`dep`.`name` AS `department`,concat(`p`.`first_name`,' ',`p`.`last_name`) AS `patient`,`a`.`reason` AS `reason` from (((`appointments` `a` join `doctors` `d` on((`a`.`doctor_id` = `d`.`doctor_id`))) join `departments` `dep` on((`d`.`department_id` = `dep`.`department_id`))) join `patients` `p` on((`a`.`patient_id` = `p`.`patient_id`))) where (`a`.`status` = 'Scheduled') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_patient_bill_summary`
--

/*!50001 DROP VIEW IF EXISTS `v_patient_bill_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_patient_bill_summary` AS select `p`.`patient_id` AS `patient_id`,concat(`p`.`first_name`,' ',`p`.`last_name`) AS `patient_name`,coalesce(sum(`b`.`total_amount`),0) AS `total_billed`,coalesce(sum(`pay`.`paid`),0) AS `total_paid`,(coalesce(sum(`b`.`total_amount`),0) - coalesce(sum(`pay`.`paid`),0)) AS `balance_due` from ((`patients` `p` left join `bills` `b` on((`b`.`patient_id` = `p`.`patient_id`))) left join (select `payments`.`bill_id` AS `bill_id`,sum(`payments`.`amount`) AS `paid` from `payments` group by `payments`.`bill_id`) `pay` on((`pay`.`bill_id` = `b`.`bill_id`))) group by `p`.`patient_id`,`p`.`first_name`,`p`.`last_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_stock_alerts`
--

/*!50001 DROP VIEW IF EXISTS `v_stock_alerts`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_stock_alerts` AS select `m`.`name` AS `medicine`,`s`.`batch_no` AS `batch_no`,`s`.`quantity` AS `quantity`,`s`.`expiry_date` AS `expiry_date`,'Expired' AS `alert` from (`medicine_stock` `s` join `medicines` `m` on((`s`.`medicine_id` = `m`.`medicine_id`))) where (`s`.`expiry_date` < curdate()) union all select `m`.`name` AS `name`,`s`.`batch_no` AS `batch_no`,`s`.`quantity` AS `quantity`,`s`.`expiry_date` AS `expiry_date`,'Expiring within 90 days' AS `Expiring within 90 days` from (`medicine_stock` `s` join `medicines` `m` on((`s`.`medicine_id` = `m`.`medicine_id`))) where ((`s`.`expiry_date` >= curdate()) and (`s`.`expiry_date` <= (curdate() + interval 90 day))) union all select `m`.`name` AS `name`,`s`.`batch_no` AS `batch_no`,`s`.`quantity` AS `quantity`,`s`.`expiry_date` AS `expiry_date`,'Low stock' AS `Low stock` from (`medicine_stock` `s` join `medicines` `m` on((`s`.`medicine_id` = `m`.`medicine_id`))) where (`s`.`quantity` < 20) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-19 18:38:53
