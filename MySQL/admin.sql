CREATE DATABASE  IF NOT EXISTS `admin` /*!40100 DEFAULT CHARACTER SET latin1 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `admin`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 10.0.200.243    Database: admin
-- ------------------------------------------------------
-- Server version	8.4.9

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
-- Table structure for table `active_item`
--

DROP TABLE IF EXISTS `active_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `active_item` (
  `item_id` varchar(36) NOT NULL,
  `audit_id` varchar(36) DEFAULT NULL,
  `item_type_id` int DEFAULT NULL,
  `is_deleted` tinyint(1) DEFAULT NULL,
  `organisation_id` varchar(36) DEFAULT NULL,
  PRIMARY KEY (`item_id`),
  KEY `ix_active_item_organisation_type_deleted` (`organisation_id`,`item_type_id`,`is_deleted`),
  KEY `ix_active_item_type_deleted_organisation` (`item_type_id`,`is_deleted`,`organisation_id`),
  KEY `ix_active_item_organisation_deleted_type` (`organisation_id`,`is_deleted`,`item_type_id`),
  KEY `ix_active_item_item_organisation_type` (`item_id`,`organisation_id`,`item_type_id`),
  KEY `ix_active_item_audit_organisation_type` (`audit_id`,`organisation_id`,`item_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `audit`
--

DROP TABLE IF EXISTS `audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit` (
  `id` varchar(36) NOT NULL,
  `organisation_id` varchar(36) NOT NULL,
  `timestamp` datetime NOT NULL,
  `end_user_id` varchar(36) DEFAULT NULL,
  PRIMARY KEY (`id`,`organisation_id`,`timestamp`),
  KEY `ix_audit_organisation_timestamp_id` (`organisation_id`,`timestamp`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dependency_type`
--

DROP TABLE IF EXISTS `dependency_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dependency_type` (
  `id` int NOT NULL,
  `description` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `encounter_fix`
--

DROP TABLE IF EXISTS `encounter_fix`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `encounter_fix` (
  `service_id` char(36) DEFAULT NULL,
  `system_id` char(36) DEFAULT NULL,
  `done` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `item`
--

DROP TABLE IF EXISTS `item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item` (
  `id` varchar(36) NOT NULL,
  `audit_id` varchar(36) NOT NULL,
  `xml_content` text,
  `title` varchar(250) DEFAULT NULL,
  `description` varchar(500) DEFAULT NULL,
  `is_deleted` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`,`audit_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `item_dependency`
--

DROP TABLE IF EXISTS `item_dependency`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_dependency` (
  `item_id` varchar(36) NOT NULL,
  `audit_id` varchar(36) NOT NULL,
  `dependent_item_id` varchar(36) NOT NULL,
  `dependency_type_id` int NOT NULL,
  PRIMARY KEY (`item_id`,`audit_id`,`dependent_item_id`,`dependency_type_id`),
  KEY `ix_item_dependency_item_audit_type_dependent` (`item_id`,`audit_id`,`dependency_type_id`,`dependent_item_id`),
  KEY `ix_item_dependency_dependent_type_item_audit` (`dependent_item_id`,`dependency_type_id`,`item_id`,`audit_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `item_type`
--

DROP TABLE IF EXISTS `item_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_type` (
  `id` int NOT NULL,
  `description` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `link_distributor_populator`
--

DROP TABLE IF EXISTS `link_distributor_populator`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `link_distributor_populator` (
  `patient_id` varchar(36) NOT NULL,
  `nhs_number` varchar(10) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `done` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `organisation`
--

DROP TABLE IF EXISTS `organisation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `organisation` (
  `id` varchar(36) NOT NULL,
  `name` varchar(250) DEFAULT NULL,
  `national_id` varchar(50) DEFAULT NULL,
  `services` text,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ix_organisation_national_identifier` (`national_id`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `patient_cohort`
--

DROP TABLE IF EXISTS `patient_cohort`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_cohort` (
  `protocol_id` varchar(36) NOT NULL,
  `service_id` varchar(36) NOT NULL,
  `nhs_number` varchar(10) NOT NULL,
  `inserted` datetime NOT NULL,
  `in_cohort` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`protocol_id`,`service_id`,`nhs_number`,`inserted`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `service`
--

DROP TABLE IF EXISTS `service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service` (
  `id` varchar(36) NOT NULL,
  `name` varchar(250) DEFAULT NULL,
  `local_id` varchar(50) DEFAULT NULL,
  `endpoints` text,
  `organisations` text,
  `publisher_config_name` text,
  `ehr_storage_version` varchar(10) DEFAULT 'v2',
  `notes` text,
  `postcode` varchar(50) DEFAULT NULL,
  `ccg_code` varchar(50) DEFAULT NULL,
  `organisation_type` varchar(50) DEFAULT NULL,
  `alias` varchar(250) DEFAULT NULL,
  `tags` json DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ix_service_local_id` (`local_id`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `service_history`
--

DROP TABLE IF EXISTS `service_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_history` (
  `id` varchar(36) DEFAULT NULL,
  `name` varchar(250) DEFAULT NULL,
  `local_id` varchar(50) DEFAULT NULL,
  `endpoints` text,
  `organisations` text,
  `publisher_config_name` text,
  `notes` text,
  `postcode` varchar(50) DEFAULT NULL,
  `ccg_code` varchar(50) DEFAULT NULL,
  `organisation_type` varchar(50) DEFAULT NULL,
  `alias` varchar(250) DEFAULT NULL COMMENT 'secondary name',
  `tags` json DEFAULT NULL COMMENT 'custom tags for filtering and info',
  `transaction_type` varchar(100) NOT NULL,
  `dt_changed` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COMMENT='stores history of updates to the service table';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping events for database 'admin'
--

--
-- Dumping routines for database 'admin'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-30 14:12:38
