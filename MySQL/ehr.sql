CREATE DATABASE  IF NOT EXISTS `ehr` /*!40100 DEFAULT CHARACTER SET latin1 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `ehr`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 10.0.200.243    Database: ehr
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
-- Table structure for table `resource_current`
--

DROP TABLE IF EXISTS `resource_current`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resource_current` (
  `service_id` char(36) NOT NULL,
  `system_id` char(36) DEFAULT NULL,
  `resource_type` varchar(50) NOT NULL,
  `resource_id` char(36) NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  `patient_id` varchar(36) NOT NULL,
  `resource_data` mediumtext,
  `resource_checksum` bigint DEFAULT NULL,
  `resource_metadata` varchar(1000) DEFAULT NULL,
  PRIMARY KEY (`service_id`,`patient_id`,`resource_type`,`resource_id`),
  UNIQUE KEY `uix_resource_current_id_type` (`resource_id`,`resource_type`),
  KEY `ix_resource_current_id_type_checksum` (`resource_id`,`resource_type`,`resource_checksum`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_resource_current_insert` AFTER INSERT ON `resource_current` FOR EACH ROW BEGIN
    INSERT INTO resource_history (
		service_id,
        system_id,
        resource_type,
        resource_id,
        created_at,
        patient_id,
        resource_data,
        resource_checksum,
        is_deleted,
        exchange_batch_id,
        version
    ) VALUES (
		NEW.service_id,
        NEW.system_id,
        NEW.resource_type,
        NEW.resource_id,
        NEW.updated_at,
        NEW.patient_id,
        null, 
        null,
        IF (NEW.resource_data is null, true, false),
        SUBSTRING(NEW.resource_metadata, 1, 36), 
        SUBSTRING(NEW.resource_metadata, 38, 36) 
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_resource_current_update` AFTER UPDATE ON `resource_current` FOR EACH ROW BEGIN
    INSERT INTO resource_history (
		service_id,
        system_id,
        resource_type,
        resource_id,
        created_at,
        patient_id,
        resource_data,
        resource_checksum,
        is_deleted,
        exchange_batch_id,
        version
    ) VALUES (
		NEW.service_id,
        NEW.system_id,
        NEW.resource_type,
        NEW.resource_id,
        NEW.updated_at,
        NEW.patient_id,
        OLD.resource_data,
        OLD.resource_checksum,
        IF (NEW.resource_data is null, true, false),
        SUBSTRING(NEW.resource_metadata, 1, 36), 
        SUBSTRING(NEW.resource_metadata, 38, 36) 
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_resource_current_delete` AFTER DELETE ON `resource_current` FOR EACH ROW BEGIN
	DELETE FROM resource_history
    WHERE resource_id = OLD.resource_id
    AND resource_type = OLD.resource_type;
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `resource_history`
--

DROP TABLE IF EXISTS `resource_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resource_history` (
  `service_id` char(36) DEFAULT NULL,
  `system_id` char(36) DEFAULT NULL,
  `resource_type` varchar(50) NOT NULL,
  `resource_id` char(36) NOT NULL,
  `created_at` timestamp NOT NULL,
  `patient_id` varchar(36) DEFAULT NULL,
  `resource_data` mediumtext,
  `resource_checksum` bigint DEFAULT NULL,
  `is_deleted` tinyint(1) DEFAULT NULL,
  `exchange_batch_id` char(36) DEFAULT NULL,
  `version` char(36) NOT NULL,
  PRIMARY KEY (`resource_id`,`resource_type`,`created_at` DESC,`version`),
  KEY `ix_resource_history_batch_id` (`exchange_batch_id`,`resource_type`,`resource_id`,`created_at`),
  KEY `ix_service_id_patient_id` (`service_id`,`patient_id`,`exchange_batch_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping events for database 'ehr'
--

--
-- Dumping routines for database 'ehr'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-30 14:17:54
