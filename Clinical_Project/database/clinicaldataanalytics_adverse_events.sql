-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: clinicaldataanalytics
-- ------------------------------------------------------
-- Server version	9.7.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ 'bc82f0a8-64a6-11f1-94e2-c03eba1f5c04:1-105';

--
-- Table structure for table `adverse_events`
--

DROP TABLE IF EXISTS `adverse_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adverse_events` (
  `ae_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `event_term` varchar(150) DEFAULT NULL,
  `severity` varchar(20) DEFAULT NULL,
  `serious` tinyint(1) DEFAULT NULL,
  `onset_date` date DEFAULT NULL,
  `outcome` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ae_id`),
  KEY `patient_id` (`patient_id`),
  CONSTRAINT `adverse_events_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adverse_events`
--

LOCK TABLES `adverse_events` WRITE;
/*!40000 ALTER TABLE `adverse_events` DISABLE KEYS */;
INSERT INTO `adverse_events` VALUES (1,1,'Headache','Mild',0,'2026-02-05','Recovered'),(2,2,'Nausea','Moderate',0,'2026-02-20','Recovered'),(3,3,'Dizziness','Severe',1,'2026-03-01','Recovered'),(4,5,'Hypotension','Moderate',0,'2026-03-18','Recovered'),(5,6,'Cough','Mild',0,'2026-04-01','Recovered'),(6,7,'Throat Irritation','Mild',0,'2026-04-05','Recovered');
/*!40000 ALTER TABLE `adverse_events` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-11  0:44:21
