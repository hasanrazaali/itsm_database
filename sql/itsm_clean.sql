-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: itsm
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `assignment_group`
--

DROP TABLE IF EXISTS `assignment_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assignment_group` (
  `group_id` int NOT NULL AUTO_INCREMENT,
  `group_name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`group_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assignment_group`
--

LOCK TABLES `assignment_group` WRITE;
/*!40000 ALTER TABLE `assignment_group` DISABLE KEYS */;
INSERT INTO `assignment_group` VALUES (1,'Network Team'),(2,'Database Team'),(3,'Security Team'),(4,'Cloud Team'),(5,'Service Desk'),(6,'Application Support'),(7,'Infrastructure Team'),(8,'Monitoring Team'),(9,'Backup Team'),(10,'Endpoint Support');
/*!40000 ALTER TABLE `assignment_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1,'Email'),(2,'Network'),(3,'Hardware'),(4,'Software'),(5,'Database'),(6,'Cloud'),(7,'Security'),(8,'Email'),(9,'Application'),(10,'VPN'),(11,'Printer'),(12,'Storage'),(13,'Backup'),(14,'Access Management'),(15,'Server'),(16,'Monitoring');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `change`
--

DROP TABLE IF EXISTS `change`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `change` (
  `change_id` int NOT NULL AUTO_INCREMENT,
  `change_number` varchar(20) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `change_type` varchar(50) DEFAULT NULL,
  `risk_level` varchar(50) DEFAULT NULL,
  `implementation_plan` text,
  `rollback_plan` text,
  `status_id` int DEFAULT NULL,
  `scheduled_start` datetime DEFAULT NULL,
  `scheduled_end` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`change_id`),
  UNIQUE KEY `change_number` (`change_number`),
  KEY `status_id` (`status_id`),
  CONSTRAINT `change_ibfk_1` FOREIGN KEY (`status_id`) REFERENCES `status` (`status_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `change`
--

LOCK TABLES `change` WRITE;
/*!40000 ALTER TABLE `change` DISABLE KEYS */;
INSERT INTO `change` VALUES (1,'CHG00001','Firewall Upgrade','Infrastructure','High','Upgrade firewall firmware during maintenance window','Restore previous firmware backup',1,'2026-06-01 22:00:00','2026-06-02 02:00:00','2026-05-26 10:25:22'),(2,'CHG00002','Database Patch','Database','Medium','Apply latest security patch','Rollback database snapshot',2,'2026-06-05 23:00:00','2026-06-06 01:00:00','2026-05-26 10:25:22'),(3,'CHG00003','Application Release','Application','Medium','Deploy new application release','Restore previous release package',1,'2026-06-10 21:00:00','2026-06-10 23:00:00','2026-05-26 10:25:22');
/*!40000 ALTER TABLE `change` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_change_number` BEFORE INSERT ON `change` FOR EACH ROW BEGIN

    DECLARE next_number INT;

    SELECT IFNULL(MAX(change_id),0) + 1
    INTO next_number
    FROM `change`;

    SET NEW.change_number =
        CONCAT(
            'CHG',
            LPAD(next_number, 5, '0')
        );

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `change_ci_map`
--

DROP TABLE IF EXISTS `change_ci_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `change_ci_map` (
  `map_id` int NOT NULL AUTO_INCREMENT,
  `change_id` int DEFAULT NULL,
  `ci_id` int DEFAULT NULL,
  PRIMARY KEY (`map_id`),
  KEY `change_id` (`change_id`),
  KEY `ci_id` (`ci_id`),
  CONSTRAINT `change_ci_map_ibfk_1` FOREIGN KEY (`change_id`) REFERENCES `change` (`change_id`),
  CONSTRAINT `change_ci_map_ibfk_2` FOREIGN KEY (`ci_id`) REFERENCES `ci_asset` (`ci_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `change_ci_map`
--

LOCK TABLES `change_ci_map` WRITE;
/*!40000 ALTER TABLE `change_ci_map` DISABLE KEYS */;
INSERT INTO `change_ci_map` VALUES (6,1,15),(7,1,14),(8,2,11),(9,3,12),(10,3,13);
/*!40000 ALTER TABLE `change_ci_map` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ci_asset`
--

DROP TABLE IF EXISTS `ci_asset`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ci_asset` (
  `ci_id` int NOT NULL AUTO_INCREMENT,
  `ci_name` varchar(255) DEFAULT NULL,
  `ci_type` varchar(100) DEFAULT NULL,
  `owner_id` int DEFAULT NULL,
  `environment_name` varchar(50) DEFAULT NULL,
  `criticality` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ci_id`),
  KEY `owner_id` (`owner_id`),
  CONSTRAINT `ci_asset_ibfk_1` FOREIGN KEY (`owner_id`) REFERENCES `user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ci_asset`
--

LOCK TABLES `ci_asset` WRITE;
/*!40000 ALTER TABLE `ci_asset` DISABLE KEYS */;
INSERT INTO `ci_asset` VALUES (11,'DB-PROD-01','Database Server',11,'PROD','High'),(12,'APP-PROD-01','Application Server',12,'PROD','High'),(13,'WEB-PROD-01','Web Server',13,'PROD','Medium'),(14,'VPN-GW-01','VPN Gateway',14,'PROD','Critical'),(15,'FW-EDGE-01','Firewall',15,'PROD','Critical'),(16,'MAIL-EX-01','Mail Server',16,'PROD','High'),(17,'VM-HOST-01','VM Host',17,'PROD','High'),(18,'STORAGE-01','Storage',18,'PROD','High'),(19,'BACKUP-01','Backup Server',19,'PROD','Medium'),(20,'MONITOR-01','Monitoring Server',20,'PROD','Medium');
/*!40000 ALTER TABLE `ci_asset` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department` (
  `department_id` int NOT NULL AUTO_INCREMENT,
  `department_name` varchar(100) NOT NULL,
  PRIMARY KEY (`department_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department`
--

LOCK TABLES `department` WRITE;
/*!40000 ALTER TABLE `department` DISABLE KEYS */;
INSERT INTO `department` VALUES (1,'IT Operations'),(2,'Service Desk'),(3,'Database'),(4,'Network'),(5,'Cloud');
/*!40000 ALTER TABLE `department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incident`
--

DROP TABLE IF EXISTS `incident`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incident` (
  `incident_id` int NOT NULL AUTO_INCREMENT,
  `incident_number` varchar(20) DEFAULT NULL,
  `short_description` varchar(255) DEFAULT NULL,
  `detailed_description` text,
  `category_id` int DEFAULT NULL,
  `priority_id` int DEFAULT NULL,
  `status_id` int DEFAULT NULL,
  `reported_by` int DEFAULT NULL,
  `assigned_to` int DEFAULT NULL,
  `assignment_group_id` int DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `resolved_at` datetime DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `impact` varchar(50) DEFAULT NULL,
  `urgency` varchar(50) DEFAULT NULL,
  `sla_hours` int DEFAULT NULL,
  PRIMARY KEY (`incident_id`),
  UNIQUE KEY `incident_number` (`incident_number`),
  KEY `category_id` (`category_id`),
  KEY `priority_id` (`priority_id`),
  KEY `status_id` (`status_id`),
  KEY `reported_by` (`reported_by`),
  KEY `assigned_to` (`assigned_to`),
  KEY `assignment_group_id` (`assignment_group_id`),
  CONSTRAINT `incident_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `category` (`category_id`),
  CONSTRAINT `incident_ibfk_2` FOREIGN KEY (`priority_id`) REFERENCES `priority` (`priority_id`),
  CONSTRAINT `incident_ibfk_3` FOREIGN KEY (`status_id`) REFERENCES `status` (`status_id`),
  CONSTRAINT `incident_ibfk_4` FOREIGN KEY (`reported_by`) REFERENCES `user` (`user_id`),
  CONSTRAINT `incident_ibfk_5` FOREIGN KEY (`assigned_to`) REFERENCES `user` (`user_id`),
  CONSTRAINT `incident_ibfk_6` FOREIGN KEY (`assignment_group_id`) REFERENCES `assignment_group` (`group_id`)
) ENGINE=InnoDB AUTO_INCREMENT=433 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incident`
--

LOCK TABLES `incident` WRITE;
/*!40000 ALTER TABLE `incident` DISABLE KEYS */;
INSERT INTO `incident` VALUES (24,'INC00024','VPN connection issue','Remote users unable to connect VPN',9,2,2,13,14,1,'2026-05-26 10:21:01',NULL,NULL,'Medium','High',8),(25,'INC00025','Database latency','Production database responding slowly',4,1,3,15,13,2,'2026-05-26 10:21:01',NULL,NULL,'High','High',2),(26,'INC00026','Printer issue','Office printer not responding',10,4,1,12,17,10,'2026-05-26 10:21:01',NULL,NULL,'Low','Low',24),(27,'INC00027','Application crash','ERP application crashes during login',8,2,2,14,18,6,'2026-05-26 10:21:01',NULL,NULL,'High','Medium',6),(28,'INC00028','Firewall alert','Suspicious traffic detected on edge firewall',6,1,3,16,16,3,'2026-05-26 10:21:01',NULL,NULL,'Critical','High',1),(29,'INC00029','Storage threshold exceeded','Storage utilization exceeded 90%',11,2,2,17,18,7,'2026-05-26 10:21:01',NULL,NULL,'High','Medium',8),(30,'INC00030','Backup failed','Nightly backup process failed',12,3,1,18,19,9,'2026-05-26 10:21:01',NULL,NULL,'Medium','Medium',12),(31,'INC00031','Server down','Production web server unavailable',14,1,1,19,15,7,'2026-05-26 10:21:01',NULL,NULL,'Critical','Critical',1),(32,'INC00032','Monitoring alert','CPU utilization exceeded threshold',15,3,2,20,20,8,'2026-05-26 10:21:01',NULL,NULL,'Medium','Low',16),(234,'INC00234','Application Crash','Users unable to access email services across organization',11,2,5,14,19,1,'2026-05-26 10:36:28',NULL,NULL,'High','High',17),(235,'INC00235','WiFi Connectivity Problem','Authentication service unavailable for domain users',8,5,4,18,17,1,'2026-05-26 10:36:28',NULL,NULL,'Medium','Low',5),(236,'INC00236','Teams Call Quality Issue','Users reporting slow network response time',11,4,4,17,16,7,'2026-05-26 10:36:28',NULL,NULL,'High','Critical',14),(237,'INC00237','Storage Capacity Alert','DNS server unable to resolve hostnames',7,3,3,15,12,5,'2026-05-26 10:36:28',NULL,NULL,'High','High',1),(238,'INC00238','Active Directory Authentication Failed','CPU utilization exceeded critical threshold on server',13,5,4,13,15,8,'2026-05-26 10:36:28',NULL,NULL,'Low','High',4),(239,'INC00239','Printer Not Responding','Users unable to connect to enterprise WiFi',14,2,3,17,19,3,'2026-05-26 10:36:28',NULL,NULL,'Critical','Critical',8),(240,'INC00240','VPN Connection Failed','Scheduled backup job failed during execution',14,1,6,14,20,7,'2026-05-26 10:36:28',NULL,NULL,'High','Critical',19),(241,'INC00241','Application Crash','Outlook mailbox synchronization failed',9,5,4,11,20,5,'2026-05-26 10:36:28',NULL,NULL,'Low','Critical',5),(242,'INC00242','Website Not Accessible','Disk space critically low on production server',14,1,4,18,13,7,'2026-05-26 10:36:28',NULL,NULL,'High','Low',3),(243,'INC00243','Cloud VM Unreachable','Office network printer not responding to print requests',8,4,5,18,16,5,'2026-05-26 10:36:28',NULL,NULL,'High','Medium',6),(244,'INC00244','Printer Not Responding','Scheduled backup job failed during execution',9,3,3,11,18,8,'2026-05-26 10:36:28',NULL,NULL,'High','Medium',3),(245,'INC00245','Server CPU Utilization High','Production database showing high latency and timeout',4,5,3,14,17,2,'2026-05-26 10:36:28',NULL,NULL,'Critical','Medium',23),(246,'INC00246','Network Latency Detected','Outlook mailbox synchronization failed',6,4,6,13,14,9,'2026-05-26 10:36:28',NULL,NULL,'High','Low',23),(247,'INC00247','Network Latency Detected','Corporate website inaccessible from external network',9,4,1,19,12,1,'2026-05-26 10:36:28',NULL,NULL,'Critical','Low',23),(248,'INC00248','Backup Process Failed','Office network printer not responding to print requests',14,4,6,13,18,9,'2026-05-26 10:36:28',NULL,NULL,'Low','High',12),(249,'INC00249','Network Latency Detected','Virtual machine became unreachable in cloud environment',12,1,4,11,20,3,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',23),(250,'INC00250','Outlook Not Syncing','Office network printer not responding to print requests',6,1,3,16,17,9,'2026-05-26 10:36:28',NULL,NULL,'Critical','Medium',7),(251,'INC00251','SAP Login Failure','Business application crashes during login process',14,1,5,12,15,2,'2026-05-26 10:36:28',NULL,NULL,'Medium','Medium',15),(252,'INC00252','Cloud VM Unreachable','Disk space critically low on production server',2,2,1,19,20,3,'2026-05-26 10:36:28',NULL,NULL,'Medium','Critical',21),(253,'INC00253','Firewall Security Alert','Storage utilization exceeded defined threshold',8,3,2,18,19,10,'2026-05-26 10:36:28',NULL,NULL,'Low','Critical',9),(254,'INC00254','DNS Resolution Failure','Scheduled backup job failed during execution',7,4,4,17,16,9,'2026-05-26 10:36:28',NULL,NULL,'Medium','Critical',11),(255,'INC00255','SAP Login Failure','CPU utilization exceeded critical threshold on server',9,2,5,20,15,3,'2026-05-26 10:36:28',NULL,NULL,'Low','Medium',9),(256,'INC00256','DNS Resolution Failure','Firewall detected suspicious inbound traffic',4,5,1,17,19,5,'2026-05-26 10:36:28',NULL,NULL,'High','High',13),(257,'INC00257','Website Not Accessible','Users unable to connect to enterprise WiFi',11,2,4,18,12,6,'2026-05-26 10:36:28',NULL,NULL,'Medium','Low',11),(258,'INC00258','Cloud VM Unreachable','Office network printer not responding to print requests',5,1,1,15,11,9,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',19),(259,'INC00259','WiFi Connectivity Problem','Users reporting slow network response time',3,1,1,20,15,5,'2026-05-26 10:36:28',NULL,NULL,'Critical','High',22),(260,'INC00260','Teams Call Quality Issue','Production database showing high latency and timeout',15,2,6,12,14,5,'2026-05-26 10:36:28',NULL,NULL,'Critical','Medium',8),(261,'INC00261','Network Latency Detected','Firewall detected suspicious inbound traffic',3,4,6,15,14,6,'2026-05-26 10:36:28',NULL,NULL,'High','Critical',17),(262,'INC00262','Active Directory Authentication Failed','Authentication service unavailable for domain users',3,1,3,18,13,9,'2026-05-26 10:36:28',NULL,NULL,'Critical','Medium',23),(263,'INC00263','DNS Resolution Failure','Teams meetings experiencing audio and video lag',5,4,4,11,12,9,'2026-05-26 10:36:28',NULL,NULL,'Critical','Critical',21),(264,'INC00264','Teams Call Quality Issue','Business application crashes during login process',3,2,5,20,15,7,'2026-05-26 10:36:28',NULL,NULL,'High','Medium',15),(265,'INC00265','Email Service Down','CPU utilization exceeded critical threshold on server',4,5,3,17,19,3,'2026-05-26 10:36:28',NULL,NULL,'Critical','Critical',23),(266,'INC00266','Disk Space Threshold Exceeded','Remote employees unable to establish VPN connection',2,2,6,18,12,4,'2026-05-26 10:36:28',NULL,NULL,'High','Medium',13),(267,'INC00267','Firewall Security Alert','Office network printer not responding to print requests',2,4,1,15,20,4,'2026-05-26 10:36:28',NULL,NULL,'Low','High',10),(268,'INC00268','Network Latency Detected','Production database showing high latency and timeout',14,1,2,13,20,8,'2026-05-26 10:36:28',NULL,NULL,'Critical','Low',13),(269,'INC00269','Antivirus Detection Alert','Corporate website inaccessible from external network',13,2,4,13,17,6,'2026-05-26 10:36:28',NULL,NULL,'High','Critical',15),(270,'INC00270','Database Performance Issue','Endpoint protection detected malware activity',13,4,1,14,16,5,'2026-05-26 10:36:28',NULL,NULL,'High','Critical',20),(271,'INC00271','Application Crash','Scheduled backup job failed during execution',10,5,2,20,11,5,'2026-05-26 10:36:28',NULL,NULL,'Critical','Medium',24),(272,'INC00272','Antivirus Detection Alert','Users reporting slow network response time',12,5,4,18,12,4,'2026-05-26 10:36:28',NULL,NULL,'Medium','Critical',17),(273,'INC00273','Backup Process Failed','Office network printer not responding to print requests',11,4,5,15,12,5,'2026-05-26 10:36:28',NULL,NULL,'Critical','Critical',22),(274,'INC00274','Antivirus Detection Alert','CPU utilization exceeded critical threshold on server',12,3,6,20,13,3,'2026-05-26 10:36:28',NULL,NULL,'High','Critical',21),(275,'INC00275','Active Directory Authentication Failed','Office network printer not responding to print requests',8,4,2,12,19,8,'2026-05-26 10:36:28',NULL,NULL,'Medium','Medium',16),(276,'INC00276','Application Crash','Remote employees unable to establish VPN connection',13,1,4,16,11,6,'2026-05-26 10:36:28',NULL,NULL,'High','Medium',22),(277,'INC00277','Active Directory Authentication Failed','Users unable to access email services across organization',7,2,6,15,18,3,'2026-05-26 10:36:28',NULL,NULL,'Low','High',7),(278,'INC00278','Application Crash','Business application crashes during login process',5,5,1,14,17,10,'2026-05-26 10:36:28',NULL,NULL,'Low','Medium',6),(279,'INC00279','Network Latency Detected','Disk space critically low on production server',15,3,3,18,13,4,'2026-05-26 10:36:28',NULL,NULL,'Critical','Low',19),(280,'INC00280','Website Not Accessible','Remote employees unable to establish VPN connection',5,2,3,15,11,7,'2026-05-26 10:36:28',NULL,NULL,'Medium','Critical',7),(281,'INC00281','Outlook Not Syncing','Storage utilization exceeded defined threshold',11,4,2,11,17,3,'2026-05-26 10:36:28',NULL,NULL,'Low','Low',22),(282,'INC00282','Network Latency Detected','Users unable to connect to enterprise WiFi',11,3,2,18,12,5,'2026-05-26 10:36:28',NULL,NULL,'High','Critical',15),(283,'INC00283','Storage Capacity Alert','Endpoint protection detected malware activity',3,3,5,14,17,1,'2026-05-26 10:36:28',NULL,NULL,'Medium','Critical',5),(284,'INC00284','Printer Not Responding','Outlook mailbox synchronization failed',7,2,6,18,12,3,'2026-05-26 10:36:28',NULL,NULL,'Low','Critical',14),(285,'INC00285','Server CPU Utilization High','Corporate website inaccessible from external network',14,3,6,12,18,6,'2026-05-26 10:36:28',NULL,NULL,'Medium','Low',22),(286,'INC00286','DNS Resolution Failure','Outlook mailbox synchronization failed',9,5,1,14,17,1,'2026-05-26 10:36:28',NULL,NULL,'High','High',19),(287,'INC00287','Outlook Not Syncing','DNS server unable to resolve hostnames',8,4,2,11,16,8,'2026-05-26 10:36:28',NULL,NULL,'Critical','Critical',22),(288,'INC00288','Antivirus Detection Alert','Authentication service unavailable for domain users',1,4,4,16,19,10,'2026-05-26 10:36:28',NULL,NULL,'Critical','Low',21),(289,'INC00289','Website Not Accessible','SAP users unable to authenticate into ERP system',12,5,5,17,17,5,'2026-05-26 10:36:28',NULL,NULL,'Medium','Low',13),(290,'INC00290','Firewall Security Alert','Firewall detected suspicious inbound traffic',10,2,2,12,14,1,'2026-05-26 10:36:28',NULL,NULL,'Low','High',4),(291,'INC00291','Server CPU Utilization High','Remote employees unable to establish VPN connection',13,1,4,12,20,10,'2026-05-26 10:36:28',NULL,NULL,'Low','Low',17),(292,'INC00292','Network Latency Detected','Scheduled backup job failed during execution',2,3,5,13,12,3,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',21),(293,'INC00293','Storage Capacity Alert','SAP users unable to authenticate into ERP system',15,5,3,14,17,1,'2026-05-26 10:36:28',NULL,NULL,'Low','Low',17),(294,'INC00294','Network Latency Detected','Office network printer not responding to print requests',5,5,3,17,17,7,'2026-05-26 10:36:28',NULL,NULL,'Low','Low',20),(295,'INC00295','Antivirus Detection Alert','Outlook mailbox synchronization failed',12,5,1,12,11,2,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',17),(296,'INC00296','Outlook Not Syncing','Production database showing high latency and timeout',10,5,6,14,13,3,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',6),(297,'INC00297','Teams Call Quality Issue','Business application crashes during login process',3,2,1,15,19,2,'2026-05-26 10:36:28',NULL,NULL,'Critical','Medium',18),(298,'INC00298','Antivirus Detection Alert','DNS server unable to resolve hostnames',15,1,5,11,14,5,'2026-05-26 10:36:28',NULL,NULL,'Low','Medium',9),(299,'INC00299','Disk Space Threshold Exceeded','Endpoint protection detected malware activity',11,1,6,19,12,6,'2026-05-26 10:36:28',NULL,NULL,'Low','High',2),(300,'INC00300','Firewall Security Alert','Users unable to connect to enterprise WiFi',7,5,3,13,19,6,'2026-05-26 10:36:28',NULL,NULL,'Low','Critical',13),(301,'INC00301','Website Not Accessible','Disk space critically low on production server',13,4,4,13,16,2,'2026-05-26 10:36:28',NULL,NULL,'Low','Low',12),(302,'INC00302','Antivirus Detection Alert','Outlook mailbox synchronization failed',11,4,4,19,15,9,'2026-05-26 10:36:28',NULL,NULL,'High','High',4),(303,'INC00303','SAP Login Failure','CPU utilization exceeded critical threshold on server',7,4,1,12,17,9,'2026-05-26 10:36:28',NULL,NULL,'Medium','Medium',2),(304,'INC00304','DNS Resolution Failure','Users reporting slow network response time',11,4,1,13,12,10,'2026-05-26 10:36:28',NULL,NULL,'Low','Medium',12),(305,'INC00305','Email Service Down','Users unable to connect to enterprise WiFi',10,5,1,12,19,6,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',21),(306,'INC00306','VPN Connection Failed','Disk space critically low on production server',10,5,3,18,15,8,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',5),(307,'INC00307','SAP Login Failure','Office network printer not responding to print requests',6,1,2,13,13,7,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',9),(308,'INC00308','Disk Space Threshold Exceeded','Virtual machine became unreachable in cloud environment',6,5,3,17,17,6,'2026-05-26 10:36:28',NULL,NULL,'High','Critical',15),(309,'INC00309','Printer Not Responding','Users reporting slow network response time',12,5,1,20,16,6,'2026-05-26 10:36:28',NULL,NULL,'Medium','Medium',2),(310,'INC00310','Disk Space Threshold Exceeded','Endpoint protection detected malware activity',13,3,2,20,18,2,'2026-05-26 10:36:28',NULL,NULL,'Medium','Low',5),(311,'INC00311','DNS Resolution Failure','Endpoint protection detected malware activity',9,2,6,20,16,3,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',8),(312,'INC00312','Email Service Down','Business application crashes during login process',12,2,1,19,19,7,'2026-05-26 10:36:28',NULL,NULL,'High','High',12),(313,'INC00313','Application Crash','Scheduled backup job failed during execution',11,1,2,20,13,5,'2026-05-26 10:36:28',NULL,NULL,'Medium','Low',24),(314,'INC00314','Firewall Security Alert','DNS server unable to resolve hostnames',6,1,4,17,14,8,'2026-05-26 10:36:28',NULL,NULL,'Critical','High',4),(315,'INC00315','Website Not Accessible','Endpoint protection detected malware activity',3,3,5,13,19,9,'2026-05-26 10:36:28',NULL,NULL,'High','Low',3),(316,'INC00316','Application Crash','Authentication service unavailable for domain users',1,3,3,20,12,2,'2026-05-26 10:36:28',NULL,NULL,'Low','Medium',3),(317,'INC00317','Active Directory Authentication Failed','CPU utilization exceeded critical threshold on server',11,5,6,19,12,4,'2026-05-26 10:36:28',NULL,NULL,'Medium','Critical',1),(318,'INC00318','Active Directory Authentication Failed','Corporate website inaccessible from external network',10,2,4,13,13,4,'2026-05-26 10:36:28',NULL,NULL,'Medium','Medium',8),(319,'INC00319','Application Crash','SAP users unable to authenticate into ERP system',5,3,1,17,19,5,'2026-05-26 10:36:28',NULL,NULL,'High','Critical',22),(320,'INC00320','Server CPU Utilization High','Endpoint protection detected malware activity',9,3,3,19,11,8,'2026-05-26 10:36:28',NULL,NULL,'High','Critical',14),(321,'INC00321','VPN Connection Failed','Users unable to connect to enterprise WiFi',7,5,2,13,20,7,'2026-05-26 10:36:28',NULL,NULL,'High','High',1),(322,'INC00322','SAP Login Failure','Endpoint protection detected malware activity',4,3,6,14,20,8,'2026-05-26 10:36:28',NULL,NULL,'Critical','Low',3),(323,'INC00323','VPN Connection Failed','Production database showing high latency and timeout',5,2,3,15,19,8,'2026-05-26 10:36:28',NULL,NULL,'High','Low',6),(324,'INC00324','WiFi Connectivity Problem','Users unable to access email services across organization',12,5,1,15,12,4,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',12),(325,'INC00325','Printer Not Responding','Corporate website inaccessible from external network',12,4,2,15,15,6,'2026-05-26 10:36:28',NULL,NULL,'Critical','Low',1),(326,'INC00326','Antivirus Detection Alert','Remote employees unable to establish VPN connection',1,4,5,17,19,6,'2026-05-26 10:36:28',NULL,NULL,'Critical','Critical',9),(327,'INC00327','Firewall Security Alert','Endpoint protection detected malware activity',15,3,4,13,18,1,'2026-05-26 10:36:28',NULL,NULL,'Critical','Medium',16),(328,'INC00328','Server CPU Utilization High','CPU utilization exceeded critical threshold on server',15,2,3,15,18,7,'2026-05-26 10:36:28',NULL,NULL,'Low','Medium',17),(329,'INC00329','Network Latency Detected','Firewall detected suspicious inbound traffic',2,2,2,20,14,8,'2026-05-26 10:36:28',NULL,NULL,'Critical','Medium',5),(330,'INC00330','WiFi Connectivity Problem','Remote employees unable to establish VPN connection',3,4,1,15,18,6,'2026-05-26 10:36:28',NULL,NULL,'Medium','Low',15),(331,'INC00331','Outlook Not Syncing','Scheduled backup job failed during execution',3,4,4,11,15,2,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',10),(332,'INC00332','Firewall Security Alert','Outlook mailbox synchronization failed',3,4,3,11,11,8,'2026-05-26 10:36:28',NULL,NULL,'High','Low',22),(333,'INC00333','Cloud VM Unreachable','DNS server unable to resolve hostnames',9,1,2,17,17,3,'2026-05-26 10:36:28',NULL,NULL,'Low','Critical',7),(334,'INC00334','Active Directory Authentication Failed','Endpoint protection detected malware activity',8,1,6,15,15,8,'2026-05-26 10:36:28',NULL,NULL,'Medium','Critical',21),(335,'INC00335','Disk Space Threshold Exceeded','Storage utilization exceeded defined threshold',4,2,3,17,20,6,'2026-05-26 10:36:28',NULL,NULL,'Critical','Medium',9),(336,'INC00336','Email Service Down','SAP users unable to authenticate into ERP system',14,3,2,13,17,3,'2026-05-26 10:36:28',NULL,NULL,'High','High',13),(337,'INC00337','Database Performance Issue','Remote employees unable to establish VPN connection',14,2,3,14,17,3,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',23),(338,'INC00338','Email Service Down','Scheduled backup job failed during execution',15,3,3,15,12,6,'2026-05-26 10:36:28',NULL,NULL,'Low','Critical',22),(339,'INC00339','VPN Connection Failed','Users unable to connect to enterprise WiFi',6,4,2,20,11,6,'2026-05-26 10:36:28',NULL,NULL,'High','Critical',5),(340,'INC00340','Database Performance Issue','SAP users unable to authenticate into ERP system',9,1,2,14,18,8,'2026-05-26 10:36:28',NULL,NULL,'Medium','Critical',15),(341,'INC00341','Email Service Down','Storage utilization exceeded defined threshold',7,3,5,14,18,8,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',6),(342,'INC00342','VPN Connection Failed','Endpoint protection detected malware activity',12,2,1,11,16,6,'2026-05-26 10:36:28',NULL,NULL,'Low','Medium',8),(343,'INC00343','Server CPU Utilization High','Firewall detected suspicious inbound traffic',9,3,1,18,14,7,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',6),(344,'INC00344','Network Latency Detected','Corporate website inaccessible from external network',7,1,2,12,11,7,'2026-05-26 10:36:28',NULL,NULL,'Low','Low',4),(345,'INC00345','Cloud VM Unreachable','Storage utilization exceeded defined threshold',13,1,3,12,20,2,'2026-05-26 10:36:28',NULL,NULL,'Low','High',8),(346,'INC00346','Server CPU Utilization High','Authentication service unavailable for domain users',3,2,6,15,18,2,'2026-05-26 10:36:28',NULL,NULL,'High','High',9),(347,'INC00347','Disk Space Threshold Exceeded','Endpoint protection detected malware activity',14,5,6,17,15,4,'2026-05-26 10:36:28',NULL,NULL,'High','High',16),(348,'INC00348','Application Crash','SAP users unable to authenticate into ERP system',6,5,5,18,18,3,'2026-05-26 10:36:28',NULL,NULL,'Critical','Critical',2),(349,'INC00349','Server CPU Utilization High','Production database showing high latency and timeout',3,4,4,18,12,4,'2026-05-26 10:36:28',NULL,NULL,'Medium','Medium',12),(350,'INC00350','SAP Login Failure','Firewall detected suspicious inbound traffic',15,4,6,20,12,1,'2026-05-26 10:36:28',NULL,NULL,'Critical','Medium',1),(351,'INC00351','SAP Login Failure','Endpoint protection detected malware activity',4,4,6,16,19,6,'2026-05-26 10:36:28',NULL,NULL,'Medium','Medium',19),(352,'INC00352','Active Directory Authentication Failed','Storage utilization exceeded defined threshold',1,2,6,11,15,9,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',12),(353,'INC00353','Storage Capacity Alert','Storage utilization exceeded defined threshold',10,2,1,20,14,9,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',11),(354,'INC00354','Teams Call Quality Issue','Authentication service unavailable for domain users',1,2,5,19,19,8,'2026-05-26 10:36:28',NULL,NULL,'Low','Medium',15),(355,'INC00355','Cloud VM Unreachable','Corporate website inaccessible from external network',12,4,1,11,15,9,'2026-05-26 10:36:28',NULL,NULL,'Low','Medium',7),(356,'INC00356','Cloud VM Unreachable','DNS server unable to resolve hostnames',10,3,6,20,11,2,'2026-05-26 10:36:28',NULL,NULL,'High','High',23),(357,'INC00357','Email Service Down','Firewall detected suspicious inbound traffic',12,4,6,20,17,8,'2026-05-26 10:36:28',NULL,NULL,'Medium','Medium',5),(358,'INC00358','SAP Login Failure','Users reporting slow network response time',8,4,4,12,11,10,'2026-05-26 10:36:28',NULL,NULL,'Medium','Low',3),(359,'INC00359','Backup Process Failed','Disk space critically low on production server',11,1,3,15,13,1,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',11),(360,'INC00360','Database Performance Issue','Storage utilization exceeded defined threshold',4,1,2,17,18,5,'2026-05-26 10:36:28',NULL,NULL,'Low','Low',8),(361,'INC00361','Application Crash','Virtual machine became unreachable in cloud environment',4,2,6,19,13,8,'2026-05-26 10:36:28',NULL,NULL,'Low','Medium',2),(362,'INC00362','Server CPU Utilization High','Users reporting slow network response time',13,3,4,16,11,6,'2026-05-26 10:36:28',NULL,NULL,'High','High',11),(363,'INC00363','Application Crash','Scheduled backup job failed during execution',11,1,6,18,12,6,'2026-05-26 10:36:28',NULL,NULL,'Medium','Critical',24),(364,'INC00364','Antivirus Detection Alert','Office network printer not responding to print requests',11,4,2,14,12,6,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',18),(365,'INC00365','WiFi Connectivity Problem','Scheduled backup job failed during execution',15,3,3,20,13,6,'2026-05-26 10:36:28',NULL,NULL,'Critical','Medium',8),(366,'INC00366','Disk Space Threshold Exceeded','Remote employees unable to establish VPN connection',14,2,4,11,17,10,'2026-05-26 10:36:28',NULL,NULL,'Critical','Low',21),(367,'INC00367','Database Performance Issue','Business application crashes during login process',7,4,4,16,12,9,'2026-05-26 10:36:28',NULL,NULL,'High','Low',15),(368,'INC00368','Active Directory Authentication Failed','Users unable to connect to enterprise WiFi',4,5,5,11,20,9,'2026-05-26 10:36:28',NULL,NULL,'Medium','Critical',4),(369,'INC00369','Storage Capacity Alert','Office network printer not responding to print requests',3,1,1,15,16,7,'2026-05-26 10:36:28',NULL,NULL,'High','Low',15),(370,'INC00370','Website Not Accessible','Teams meetings experiencing audio and video lag',14,5,4,16,20,2,'2026-05-26 10:36:28',NULL,NULL,'Critical','Medium',22),(371,'INC00371','Backup Process Failed','CPU utilization exceeded critical threshold on server',15,3,3,20,15,4,'2026-05-26 10:36:28',NULL,NULL,'Medium','Critical',19),(372,'INC00372','Active Directory Authentication Failed','Office network printer not responding to print requests',11,5,1,19,11,6,'2026-05-26 10:36:28',NULL,NULL,'Critical','High',1),(373,'INC00373','Server CPU Utilization High','Firewall detected suspicious inbound traffic',6,4,5,13,13,5,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',9),(374,'INC00374','WiFi Connectivity Problem','Scheduled backup job failed during execution',2,1,2,12,20,3,'2026-05-26 10:36:28',NULL,NULL,'Low','Medium',10),(375,'INC00375','Disk Space Threshold Exceeded','Disk space critically low on production server',8,1,6,12,14,2,'2026-05-26 10:36:28',NULL,NULL,'High','Medium',8),(376,'INC00376','Server CPU Utilization High','Users reporting slow network response time',2,4,6,17,16,9,'2026-05-26 10:36:28',NULL,NULL,'Medium','Medium',1),(377,'INC00377','Antivirus Detection Alert','Production database showing high latency and timeout',4,3,2,19,12,5,'2026-05-26 10:36:28',NULL,NULL,'High','Low',15),(378,'INC00378','Website Not Accessible','CPU utilization exceeded critical threshold on server',7,5,5,13,12,8,'2026-05-26 10:36:28',NULL,NULL,'High','Medium',10),(379,'INC00379','WiFi Connectivity Problem','CPU utilization exceeded critical threshold on server',2,1,3,18,13,4,'2026-05-26 10:36:28',NULL,NULL,'High','Medium',18),(380,'INC00380','Outlook Not Syncing','SAP users unable to authenticate into ERP system',1,2,2,12,20,7,'2026-05-26 10:36:28',NULL,NULL,'Low','High',13),(381,'INC00381','SAP Login Failure','Firewall detected suspicious inbound traffic',14,3,3,18,17,10,'2026-05-26 10:36:28',NULL,NULL,'Critical','Critical',16),(382,'INC00382','Network Latency Detected','Authentication service unavailable for domain users',11,5,3,15,12,3,'2026-05-26 10:36:28',NULL,NULL,'High','Low',20),(383,'INC00383','Database Performance Issue','Remote employees unable to establish VPN connection',1,5,5,11,18,8,'2026-05-26 10:36:28',NULL,NULL,'High','Critical',2),(384,'INC00384','Cloud VM Unreachable','Scheduled backup job failed during execution',6,3,5,14,14,7,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',23),(385,'INC00385','DNS Resolution Failure','Corporate website inaccessible from external network',10,1,5,16,13,7,'2026-05-26 10:36:28',NULL,NULL,'High','High',9),(386,'INC00386','Firewall Security Alert','Outlook mailbox synchronization failed',3,5,4,18,20,4,'2026-05-26 10:36:28',NULL,NULL,'Low','Medium',3),(387,'INC00387','WiFi Connectivity Problem','Storage utilization exceeded defined threshold',5,4,5,16,17,5,'2026-05-26 10:36:28',NULL,NULL,'Medium','Critical',19),(388,'INC00388','Backup Process Failed','Endpoint protection detected malware activity',13,5,3,18,15,1,'2026-05-26 10:36:28',NULL,NULL,'Critical','Critical',2),(389,'INC00389','Outlook Not Syncing','DNS server unable to resolve hostnames',9,2,3,15,18,7,'2026-05-26 10:36:28',NULL,NULL,'Critical','Critical',10),(390,'INC00390','Storage Capacity Alert','Authentication service unavailable for domain users',11,5,1,13,19,7,'2026-05-26 10:36:28',NULL,NULL,'High','High',16),(391,'INC00391','Firewall Security Alert','Endpoint protection detected malware activity',15,3,4,11,19,10,'2026-05-26 10:36:28',NULL,NULL,'Low','Low',23),(392,'INC00392','Storage Capacity Alert','SAP users unable to authenticate into ERP system',12,1,6,11,18,9,'2026-05-26 10:36:28',NULL,NULL,'High','High',18),(393,'INC00393','Backup Process Failed','Users unable to access email services across organization',14,2,6,14,12,9,'2026-05-26 10:36:28',NULL,NULL,'High','Critical',23),(394,'INC00394','Storage Capacity Alert','Endpoint protection detected malware activity',3,2,4,15,17,7,'2026-05-26 10:36:28',NULL,NULL,'Low','Medium',15),(395,'INC00395','Printer Not Responding','Scheduled backup job failed during execution',6,4,2,11,18,5,'2026-05-26 10:36:28',NULL,NULL,'Critical','Critical',11),(396,'INC00396','Network Latency Detected','Users unable to access email services across organization',5,2,6,19,11,1,'2026-05-26 10:36:28',NULL,NULL,'Critical','Critical',19),(397,'INC00397','Backup Process Failed','Endpoint protection detected malware activity',12,3,2,16,11,9,'2026-05-26 10:36:28',NULL,NULL,'Critical','Medium',24),(398,'INC00398','Server CPU Utilization High','Authentication service unavailable for domain users',2,1,6,13,16,2,'2026-05-26 10:36:28',NULL,NULL,'Low','Medium',21),(399,'INC00399','Active Directory Authentication Failed','SAP users unable to authenticate into ERP system',5,4,4,19,15,6,'2026-05-26 10:36:28',NULL,NULL,'High','Critical',7),(400,'INC00400','Server CPU Utilization High','Scheduled backup job failed during execution',13,5,6,16,14,10,'2026-05-26 10:36:28',NULL,NULL,'Critical','Low',24),(401,'INC00401','Outlook Not Syncing','Production database showing high latency and timeout',14,1,3,18,19,10,'2026-05-26 10:36:28',NULL,NULL,'Low','Medium',9),(402,'INC00402','Cloud VM Unreachable','Teams meetings experiencing audio and video lag',2,4,4,18,11,9,'2026-05-26 10:36:28',NULL,NULL,'Low','High',3),(403,'INC00403','Outlook Not Syncing','DNS server unable to resolve hostnames',7,3,1,13,20,10,'2026-05-26 10:36:28',NULL,NULL,'Critical','Low',4),(404,'INC00404','Firewall Security Alert','Authentication service unavailable for domain users',7,4,5,18,19,8,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',13),(405,'INC00405','SAP Login Failure','Storage utilization exceeded defined threshold',13,5,3,15,18,6,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',13),(406,'INC00406','SAP Login Failure','Production database showing high latency and timeout',14,5,1,20,12,10,'2026-05-26 10:36:28',NULL,NULL,'High','High',12),(407,'INC00407','Teams Call Quality Issue','Firewall detected suspicious inbound traffic',4,5,5,12,17,6,'2026-05-26 10:36:28',NULL,NULL,'Critical','Critical',23),(408,'INC00408','Antivirus Detection Alert','Firewall detected suspicious inbound traffic',7,5,1,11,18,7,'2026-05-26 10:36:28',NULL,NULL,'Low','Critical',21),(409,'INC00409','Active Directory Authentication Failed','Business application crashes during login process',5,5,6,20,19,4,'2026-05-26 10:36:28',NULL,NULL,'Low','High',3),(410,'INC00410','Server CPU Utilization High','Users unable to access email services across organization',12,4,2,19,18,3,'2026-05-26 10:36:28',NULL,NULL,'Critical','Critical',10),(411,'INC00411','Teams Call Quality Issue','Teams meetings experiencing audio and video lag',5,4,3,12,14,3,'2026-05-26 10:36:28',NULL,NULL,'Low','Low',8),(412,'INC00412','VPN Connection Failed','CPU utilization exceeded critical threshold on server',2,1,2,18,11,9,'2026-05-26 10:36:28',NULL,NULL,'Medium','Critical',19),(413,'INC00413','Email Service Down','Endpoint protection detected malware activity',2,5,4,12,20,5,'2026-05-26 10:36:28',NULL,NULL,'Medium','Medium',21),(414,'INC00414','Database Performance Issue','Remote employees unable to establish VPN connection',15,4,5,18,12,6,'2026-05-26 10:36:28',NULL,NULL,'High','Critical',2),(415,'INC00415','Active Directory Authentication Failed','CPU utilization exceeded critical threshold on server',13,3,3,17,20,9,'2026-05-26 10:36:28',NULL,NULL,'Low','Medium',24),(416,'INC00416','Database Performance Issue','Teams meetings experiencing audio and video lag',7,4,5,11,18,9,'2026-05-26 10:36:28',NULL,NULL,'Critical','Medium',15),(417,'INC00417','VPN Connection Failed','Outlook mailbox synchronization failed',13,3,3,13,18,9,'2026-05-26 10:36:28',NULL,NULL,'Low','Critical',11),(418,'INC00418','Firewall Security Alert','CPU utilization exceeded critical threshold on server',5,2,1,18,15,9,'2026-05-26 10:36:28',NULL,NULL,'Low','Medium',4),(419,'INC00419','WiFi Connectivity Problem','Office network printer not responding to print requests',14,4,1,19,15,5,'2026-05-26 10:36:28',NULL,NULL,'Low','Medium',13),(420,'INC00420','Storage Capacity Alert','Users unable to access email services across organization',4,1,4,16,12,1,'2026-05-26 10:36:28',NULL,NULL,'High','Medium',9),(421,'INC00421','SAP Login Failure','Users unable to connect to enterprise WiFi',12,3,4,13,14,2,'2026-05-26 10:36:28',NULL,NULL,'High','Low',13),(422,'INC00422','Database Performance Issue','Production database showing high latency and timeout',5,1,4,19,15,5,'2026-05-26 10:36:28',NULL,NULL,'Low','High',13),(423,'INC00423','Disk Space Threshold Exceeded','Business application crashes during login process',10,3,5,14,12,1,'2026-05-26 10:36:28',NULL,NULL,'High','Low',23),(424,'INC00424','Database Performance Issue','Endpoint protection detected malware activity',13,3,3,16,16,8,'2026-05-26 10:36:28',NULL,NULL,'Medium','Medium',23),(425,'INC00425','Server CPU Utilization High','CPU utilization exceeded critical threshold on server',1,5,1,20,14,2,'2026-05-26 10:36:28',NULL,NULL,'Medium','High',14),(426,'INC00426','Printer Not Responding','Firewall detected suspicious inbound traffic',6,3,3,19,20,3,'2026-05-26 10:36:28',NULL,NULL,'Medium','Medium',1),(427,'INC00427','Network Latency Detected','Scheduled backup job failed during execution',5,2,5,14,20,5,'2026-05-26 10:36:28',NULL,NULL,'High','Medium',20),(428,'INC00428','Application Crash','CPU utilization exceeded critical threshold on server',12,3,1,13,20,8,'2026-05-26 10:36:28',NULL,NULL,'Low','Low',21),(429,'INC00429','Printer Not Responding','Corporate website inaccessible from external network',9,5,6,19,15,8,'2026-05-26 10:36:28',NULL,NULL,'High','Low',12),(430,'INC00430','Antivirus Detection Alert','Teams meetings experiencing audio and video lag',9,1,3,19,14,10,'2026-05-26 10:36:28',NULL,NULL,'High','Low',11),(431,'INC00431','Active Directory Authentication Failed','Storage utilization exceeded defined threshold',15,5,5,19,20,4,'2026-05-26 10:36:28',NULL,NULL,'Critical','Critical',9),(432,'INC00432','SAP Login Failure','DNS server unable to resolve hostnames',5,5,3,17,11,2,'2026-05-26 10:36:28',NULL,NULL,'Critical','Medium',19);
/*!40000 ALTER TABLE `incident` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_incident_number` BEFORE INSERT ON `incident` FOR EACH ROW BEGIN

    DECLARE next_number INT;

    SELECT IFNULL(MAX(incident_id),0) + 1
    INTO next_number
    FROM incident;

    SET NEW.incident_number =
        CONCAT(
            'INC',
            LPAD(next_number, 5, '0')
        );

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `incident_problem_map`
--

DROP TABLE IF EXISTS `incident_problem_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incident_problem_map` (
  `map_id` int NOT NULL AUTO_INCREMENT,
  `incident_id` int DEFAULT NULL,
  `problem_id` int DEFAULT NULL,
  PRIMARY KEY (`map_id`),
  KEY `incident_id` (`incident_id`),
  KEY `problem_id` (`problem_id`),
  CONSTRAINT `incident_problem_map_ibfk_1` FOREIGN KEY (`incident_id`) REFERENCES `incident` (`incident_id`),
  CONSTRAINT `incident_problem_map_ibfk_2` FOREIGN KEY (`problem_id`) REFERENCES `problem` (`problem_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incident_problem_map`
--

LOCK TABLES `incident_problem_map` WRITE;
/*!40000 ALTER TABLE `incident_problem_map` DISABLE KEYS */;
INSERT INTO `incident_problem_map` VALUES (11,24,1),(12,25,1),(13,26,2);
/*!40000 ALTER TABLE `incident_problem_map` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `priority`
--

DROP TABLE IF EXISTS `priority`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `priority` (
  `priority_id` int NOT NULL AUTO_INCREMENT,
  `priority_name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`priority_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `priority`
--

LOCK TABLES `priority` WRITE;
/*!40000 ALTER TABLE `priority` DISABLE KEYS */;
INSERT INTO `priority` VALUES (1,'Critical'),(2,'High'),(3,'Medium'),(4,'Low'),(5,'Critical'),(6,'High'),(7,'Medium'),(8,'Low'),(9,'Planning');
/*!40000 ALTER TABLE `priority` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `problem`
--

DROP TABLE IF EXISTS `problem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `problem` (
  `problem_id` int NOT NULL AUTO_INCREMENT,
  `problem_number` varchar(20) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `root_cause` text,
  `workaround` text,
  `status_id` int DEFAULT NULL,
  `priority_id` int DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `resolved_at` datetime DEFAULT NULL,
  PRIMARY KEY (`problem_id`),
  UNIQUE KEY `problem_number` (`problem_number`),
  KEY `status_id` (`status_id`),
  KEY `priority_id` (`priority_id`),
  CONSTRAINT `problem_ibfk_1` FOREIGN KEY (`status_id`) REFERENCES `status` (`status_id`),
  CONSTRAINT `problem_ibfk_2` FOREIGN KEY (`priority_id`) REFERENCES `priority` (`priority_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `problem`
--

LOCK TABLES `problem` WRITE;
/*!40000 ALTER TABLE `problem` DISABLE KEYS */;
INSERT INTO `problem` VALUES (1,'PRB00001','Recurring VPN issue','Firewall firmware bug','Restart VPN gateway',2,1,'2026-05-26 10:23:34',NULL),(2,'PRB00002','Database deadlocks','Improper indexing','Kill blocking sessions',3,1,'2026-05-26 10:23:34',NULL),(3,'PRB00003','Email outage root cause','Exchange storage full','Expand storage allocation',2,2,'2026-05-26 10:23:34',NULL),(4,'PRB00004','Frequent application crash','Memory leak in application','Restart service daily',1,2,'2026-05-26 10:23:34',NULL),(5,'PRB00005','Backup inconsistency','Network interruption during backup','Retry backup manually',4,3,'2026-05-26 10:23:34',NULL),(6,'PRB00006','Frequent application crash','Database indexing issue','Restart database service',1,1,'2026-05-26 10:56:11',NULL);
/*!40000 ALTER TABLE `problem` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_problem_number` BEFORE INSERT ON `problem` FOR EACH ROW BEGIN

    DECLARE next_number INT;

    SELECT IFNULL(MAX(problem_id),0) + 1
    INTO next_number
    FROM problem;

    SET NEW.problem_number =
        CONCAT(
            'PRB',
            LPAD(next_number, 5, '0')
        );

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `status`
--

DROP TABLE IF EXISTS `status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `status` (
  `status_id` int NOT NULL AUTO_INCREMENT,
  `status_name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`status_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `status`
--

LOCK TABLES `status` WRITE;
/*!40000 ALTER TABLE `status` DISABLE KEYS */;
INSERT INTO `status` VALUES (1,'Open'),(2,'Assigned'),(3,'In Progress'),(4,'Pending'),(5,'Resolved'),(6,'Closed'),(7,'New'),(8,'Assigned'),(9,'In Progress'),(10,'Pending'),(11,'Resolved'),(12,'Closed');
/*!40000 ALTER TABLE `status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `role_name` varchar(50) DEFAULT NULL,
  `department_id` int DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  KEY `department_id` (`department_id`),
  CONSTRAINT `user_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`)
) ENGINE=InnoDB AUTO_INCREMENT=71 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (11,'Ali Khan','ali.khan@itsm.com','Administrator',1),(12,'Ahmed Raza','ahmed.raza@itsm.com','Service Desk Analyst',2),(13,'Sara Noor','sara.noor@itsm.com','Database Administrator',3),(14,'Fatima Ali','fatima.ali@itsm.com','Network Engineer',4),(15,'Usman Tariq','usman.tariq@itsm.com','Cloud Engineer',5),(16,'Hamza Sheikh','hamza.sheikh@itsm.com','Security Analyst',1),(17,'Ayesha Malik','ayesha.malik@itsm.com','Support Engineer',2),(18,'Bilal Ahmed','bilal.ahmed@itsm.com','Application Support',3),(19,'Hassan Raza','hassan.raza@itsm.com','Incident Manager',4),(20,'Zain Ali','zain.ali@itsm.com','Problem Manager',5),(21,'Bilal Malik 1','user1@itsm.com','Cloud Engineer',1),(22,'Usman Khan 2','user2@itsm.com','Problem Manager',4),(23,'Hamza Farooq 3','user3@itsm.com','Service Desk Analyst',4),(24,'Bilal Malik 4','user4@itsm.com','Network Engineer',3),(25,'Hassan Butt 5','user5@itsm.com','Database Administrator',2),(26,'Zain Aslam 6','user6@itsm.com','Cloud Engineer',1),(27,'Hamza Butt 7','user7@itsm.com','Administrator',5),(28,'Usman Nawaz 8','user8@itsm.com','Application Support',5),(29,'Kashif Butt 9','user9@itsm.com','Network Engineer',1),(30,'Hamza Farooq 10','user10@itsm.com','Security Analyst',4),(31,'Noor Butt 11','user11@itsm.com','Service Desk Analyst',2),(32,'Umar Sheikh 12','user12@itsm.com','Incident Manager',2),(33,'Hamza Sheikh 13','user13@itsm.com','Incident Manager',2),(34,'Ayesha Iqbal 14','user14@itsm.com','Incident Manager',4),(35,'Zain Malik 15','user15@itsm.com','Problem Manager',5),(36,'Bilal Qureshi 16','user16@itsm.com','Application Support',1),(37,'Sana Malik 17','user17@itsm.com','Incident Manager',3),(38,'Ayesha Nawaz 18','user18@itsm.com','Database Administrator',4),(39,'Sana Akram 19','user19@itsm.com','Administrator',1),(40,'Tariq Hussain 20','user20@itsm.com','Problem Manager',3),(41,'Fatima Nawaz 21','user21@itsm.com','Service Desk Analyst',5),(42,'Usman Farooq 22','user22@itsm.com','Incident Manager',1),(43,'Ahmed Khan 23','user23@itsm.com','Application Support',5),(44,'Ali Hussain 24','user24@itsm.com','Change Manager',1),(45,'Sana Javed 25','user25@itsm.com','Security Analyst',5),(46,'Sara Qureshi 26','user26@itsm.com','Administrator',4),(47,'Ayesha Khan 27','user27@itsm.com','Security Analyst',1),(48,'Hassan Javed 28','user28@itsm.com','Service Desk Analyst',3),(49,'Ayesha Butt 29','user29@itsm.com','Application Support',2),(50,'Bilal Javed 30','user30@itsm.com','Change Manager',4),(51,'Usman Ahmed 31','user31@itsm.com','Application Support',3),(52,'Noor Raza 32','user32@itsm.com','Change Manager',4),(53,'Fatima Nawaz 33','user33@itsm.com','Problem Manager',4),(54,'Usman Farooq 34','user34@itsm.com','Incident Manager',1),(55,'Ahmed Khan 35','user35@itsm.com','Administrator',5),(56,'Fatima Hussain 36','user36@itsm.com','Network Engineer',1),(57,'Kashif Khan 37','user37@itsm.com','Problem Manager',3),(58,'Kashif Qureshi 38','user38@itsm.com','Database Administrator',2),(59,'Ahmed Butt 39','user39@itsm.com','Cloud Engineer',3),(60,'Ayesha Farooq 40','user40@itsm.com','Security Analyst',2),(61,'Ali Malik 41','user41@itsm.com','Application Support',2),(62,'Sara Malik 42','user42@itsm.com','Network Engineer',2),(63,'Kashif Iqbal 43','user43@itsm.com','Security Analyst',4),(64,'Sana Hussain 44','user44@itsm.com','Change Manager',3),(65,'Tariq Iqbal 45','user45@itsm.com','Service Desk Analyst',1),(66,'Ayesha Hussain 46','user46@itsm.com','Administrator',2),(67,'Bilal Butt 47','user47@itsm.com','Cloud Engineer',2),(68,'Hassan Hussain 48','user48@itsm.com','Cloud Engineer',5),(69,'Sana Sheikh 49','user49@itsm.com','Network Engineer',2),(70,'Usman Qureshi 50','user50@itsm.com','Change Manager',4);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'itsm'
--
/*!50003 DROP PROCEDURE IF EXISTS `generate_incidents` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `generate_incidents`()
BEGIN

    DECLARE i INT DEFAULT 1;

    WHILE i <= 200 DO

        INSERT INTO incident
        (
            short_description,
            detailed_description,
            category_id,
            priority_id,
            status_id,
            reported_by,
            assigned_to,
            assignment_group_id,
            impact,
            urgency,
            sla_hours
        )
        VALUES
        (
            CONCAT('Generated Incident ', i),

            CONCAT(
                'Detailed description for generated incident ',
                i
            ),

            FLOOR(1 + RAND()*15),

            FLOOR(1 + RAND()*5),

            FLOOR(1 + RAND()*6),

            FLOOR(11 + RAND()*10),

            FLOOR(11 + RAND()*10),

            FLOOR(1 + RAND()*10),

            ELT(
                FLOOR(1 + RAND()*3),
                'Low',
                'Medium',
                'High'
            ),

            ELT(
                FLOOR(1 + RAND()*3),
                'Low',
                'Medium',
                'High'
            ),

            FLOOR(1 + RAND()*24)

        );

        SET i = i + 1;

    END WHILE;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `generate_realistic_incidents` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `generate_realistic_incidents`()
BEGIN

    DECLARE i INT DEFAULT 1;

    WHILE i <= 200 DO

        INSERT INTO incident
        (
            short_description,
            detailed_description,
            category_id,
            priority_id,
            status_id,
            reported_by,
            assigned_to,
            assignment_group_id,
            impact,
            urgency,
            sla_hours
        )
        VALUES
        (

            ELT(
                FLOOR(1 + RAND()*20),

                'Email Service Down',
                'VPN Connection Failed',
                'Database Performance Issue',
                'Application Crash',
                'Printer Not Responding',
                'Network Latency Detected',
                'Storage Capacity Alert',
                'Firewall Security Alert',
                'Backup Process Failed',
                'Server CPU Utilization High',
                'Active Directory Authentication Failed',
                'Teams Call Quality Issue',
                'Outlook Not Syncing',
                'Website Not Accessible',
                'WiFi Connectivity Problem',
                'Disk Space Threshold Exceeded',
                'Antivirus Detection Alert',
                'DNS Resolution Failure',
                'Cloud VM Unreachable',
                'SAP Login Failure'
            ),

            ELT(
                FLOOR(1 + RAND()*20),

                'Users unable to access email services across organization',
                'Remote employees unable to establish VPN connection',
                'Production database showing high latency and timeout',
                'Business application crashes during login process',
                'Office network printer not responding to print requests',
                'Users reporting slow network response time',
                'Storage utilization exceeded defined threshold',
                'Firewall detected suspicious inbound traffic',
                'Scheduled backup job failed during execution',
                'CPU utilization exceeded critical threshold on server',
                'Authentication service unavailable for domain users',
                'Teams meetings experiencing audio and video lag',
                'Outlook mailbox synchronization failed',
                'Corporate website inaccessible from external network',
                'Users unable to connect to enterprise WiFi',
                'Disk space critically low on production server',
                'Endpoint protection detected malware activity',
                'DNS server unable to resolve hostnames',
                'Virtual machine became unreachable in cloud environment',
                'SAP users unable to authenticate into ERP system'
            ),

            FLOOR(1 + RAND()*15),

            FLOOR(1 + RAND()*5),

            FLOOR(1 + RAND()*6),

            FLOOR(11 + RAND()*10),

            FLOOR(11 + RAND()*10),

            FLOOR(1 + RAND()*10),

            ELT(
                FLOOR(1 + RAND()*4),
                'Low',
                'Medium',
                'High',
                'Critical'
            ),

            ELT(
                FLOOR(1 + RAND()*4),
                'Low',
                'Medium',
                'High',
                'Critical'
            ),

            FLOOR(1 + RAND()*24)

        );

        SET i = i + 1;

    END WHILE;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `generate_users` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `generate_users`()
BEGIN

    DECLARE i INT DEFAULT 1;

    WHILE i <= 50 DO

        INSERT INTO user
        (
            full_name,
            email,
            role_name,
            department_id
        )
        VALUES
        (

            CONCAT(
                ELT(
                    FLOOR(1 + RAND()*15),

                    'Ali',
                    'Ahmed',
                    'Sara',
                    'Fatima',
                    'Usman',
                    'Hamza',
                    'Ayesha',
                    'Bilal',
                    'Hassan',
                    'Zain',
                    'Noor',
                    'Tariq',
                    'Umar',
                    'Kashif',
                    'Sana'
                ),

                ' ',

                ELT(
                    FLOOR(1 + RAND()*15),

                    'Khan',
                    'Raza',
                    'Ali',
                    'Malik',
                    'Sheikh',
                    'Ahmed',
                    'Butt',
                    'Iqbal',
                    'Aslam',
                    'Farooq',
                    'Hussain',
                    'Javed',
                    'Akram',
                    'Qureshi',
                    'Nawaz'
                ),

                ' ',

                i
            ),

            CONCAT(
                'user',
                i,
                '@itsm.com'
            ),

            ELT(
                FLOOR(1 + RAND()*10),

                'Administrator',
                'Service Desk Analyst',
                'Incident Manager',
                'Problem Manager',
                'Change Manager',
                'Database Administrator',
                'Network Engineer',
                'Cloud Engineer',
                'Security Analyst',
                'Application Support'
            ),

            FLOOR(1 + RAND()*5)

        );

        SET i = i + 1;

    END WHILE;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-05 17:19:37
