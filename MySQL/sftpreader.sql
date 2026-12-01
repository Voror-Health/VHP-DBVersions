CREATE DATABASE  IF NOT EXISTS `sftpreader` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_as_cs */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `sftpreader`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 10.0.200.243    Database: sftpreader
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
-- Table structure for table `adastra_organisation_map`
--

DROP TABLE IF EXISTS `adastra_organisation_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adastra_organisation_map` (
  `ods_code` varchar(255) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `file_name_org_code` varchar(255) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `configuration_id` varchar(100) COLLATE utf8mb4_0900_as_cs NOT NULL,
  PRIMARY KEY (`ods_code`),
  KEY `ix_adastra_org_config` (`configuration_id`,`file_name_org_code`),
  CONSTRAINT `fk_adastra_org_configuration` FOREIGN KEY (`configuration_id`) REFERENCES `configuration` (`configuration_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_cs;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `batch`
--

DROP TABLE IF EXISTS `batch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `batch` (
  `batch_id` int NOT NULL AUTO_INCREMENT,
  `configuration_id` varchar(100) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `interface_type_id` int NOT NULL,
  `batch_identifier` varchar(500) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `local_relative_path` varchar(500) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `insert_date` datetime DEFAULT NULL,
  `sequence_number` int DEFAULT NULL,
  `is_complete` tinyint(1) NOT NULL DEFAULT '0',
  `complete_date` datetime DEFAULT NULL,
  `extract_date` datetime DEFAULT NULL,
  `extract_cutoff` datetime DEFAULT NULL,
  PRIMARY KEY (`batch_id`),
  UNIQUE KEY `uq_batch_config_batch_id` (`configuration_id`,`batch_id`),
  UNIQUE KEY `uq_batch_config_id_seq` (`configuration_id`,`sequence_number`),
  KEY `ix_batch_incomplete` (`configuration_id`,`is_complete`,`sequence_number`),
  KEY `ix_batch_config_identifier` (`configuration_id`,`batch_identifier`),
  KEY `fk_batch_configuration` (`configuration_id`,`interface_type_id`),
  CONSTRAINT `fk_batch_configuration` FOREIGN KEY (`configuration_id`, `interface_type_id`) REFERENCES `configuration` (`configuration_id`, `interface_type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_cs ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `batch_file`
--

DROP TABLE IF EXISTS `batch_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `batch_file` (
  `batch_file_id` int NOT NULL AUTO_INCREMENT,
  `batch_id` int NOT NULL,
  `interface_type_id` int NOT NULL,
  `file_type_identifier` varchar(250) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `insert_date` datetime DEFAULT NULL,
  `filename` varchar(500) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `remote_created_date` datetime DEFAULT NULL,
  `remote_size_bytes` bigint NOT NULL,
  `is_downloaded` tinyint(1) NOT NULL DEFAULT '0',
  `download_date` datetime DEFAULT NULL,
  `is_deleted` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`batch_file_id`),
  UNIQUE KEY `uq_batch_file_batch_filename` (`batch_id`,`filename`),
  CONSTRAINT `fk_batch_file_batch` FOREIGN KEY (`batch_id`) REFERENCES `batch` (`batch_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_cs ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `batch_split`
--

DROP TABLE IF EXISTS `batch_split`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `batch_split` (
  `batch_split_id` int NOT NULL AUTO_INCREMENT,
  `batch_id` int NOT NULL,
  `configuration_id` varchar(100) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `local_relative_path` varchar(500) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `organisation_id` varchar(100) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `have_notified` tinyint(1) NOT NULL DEFAULT '0',
  `notification_date` datetime DEFAULT NULL,
  `is_bulk` tinyint(1) DEFAULT NULL COMMENT 'Whether this extract is a bulk extract',
  `has_patient_data` tinyint(1) DEFAULT NULL COMMENT 'Whether this extract contains clinical data',
  PRIMARY KEY (`batch_split_id`),
  UNIQUE KEY `uq_batch_split_config_batch_split_id` (`configuration_id`,`batch_id`,`batch_split_id`),
  KEY `ix_batch_split_unnotified` (`configuration_id`,`have_notified`,`batch_split_id`),
  KEY `ix_batch_split_path` (`configuration_id`,`local_relative_path`),
  KEY `ix_batch_split_batch_id` (`batch_id`),
  CONSTRAINT `fk_batch_split_batch` FOREIGN KEY (`configuration_id`, `batch_id`) REFERENCES `batch` (`configuration_id`, `batch_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_cs ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `configuration`
--

DROP TABLE IF EXISTS `configuration`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `configuration` (
  `configuration_id` varchar(255) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `interface_type_id` int NOT NULL,
  `poll_frequency_seconds` int NOT NULL,
  `local_root_path` varchar(1000) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `configuration_friendly_name` varchar(100) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `software_content_type` varchar(100) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `software_version` varchar(100) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `temp_directory` varchar(1000) COLLATE utf8mb4_0900_as_cs DEFAULT NULL,
  `shared_storage_path` varchar(1000) COLLATE utf8mb4_0900_as_cs DEFAULT NULL,
  PRIMARY KEY (`configuration_id`),
  UNIQUE KEY `uq_configuration_friendly_name` (`configuration_friendly_name`),
  UNIQUE KEY `uq_configuration_interface_type` (`configuration_id`,`interface_type_id`),
  KEY `fk_configuration_interface_type` (`interface_type_id`),
  CONSTRAINT `fk_configuration_interface_type` FOREIGN KEY (`interface_type_id`) REFERENCES `interface_type` (`interface_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_cs;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `configuration_kvp`
--

DROP TABLE IF EXISTS `configuration_kvp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `configuration_kvp` (
  `configuration_id` varchar(100) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `key` varchar(100) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `value` varchar(1000) COLLATE utf8mb4_0900_as_cs NOT NULL,
  PRIMARY KEY (`configuration_id`,`key`),
  CONSTRAINT `fk_config_kvp_configuration` FOREIGN KEY (`configuration_id`) REFERENCES `configuration` (`configuration_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_cs;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `configuration_paused_notifying`
--

DROP TABLE IF EXISTS `configuration_paused_notifying`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `configuration_paused_notifying` (
  `configuration_id` varchar(255) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `dt_paused` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`configuration_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_cs;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `configuration_pgp`
--

DROP TABLE IF EXISTS `configuration_pgp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `configuration_pgp` (
  `configuration_id` varchar(100) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `file_extension_filter` varchar(100) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `sender_public_key` mediumtext COLLATE utf8mb4_0900_as_cs NOT NULL,
  `recipient_public_key` mediumtext COLLATE utf8mb4_0900_as_cs NOT NULL,
  `recipient_private_key` mediumtext COLLATE utf8mb4_0900_as_cs NOT NULL,
  `recipient_private_key_password` varchar(1000) COLLATE utf8mb4_0900_as_cs NOT NULL,
  PRIMARY KEY (`configuration_id`),
  CONSTRAINT `fk_config_pgp_configuration` FOREIGN KEY (`configuration_id`) REFERENCES `configuration` (`configuration_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_cs;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `configuration_polling_attempt`
--

DROP TABLE IF EXISTS `configuration_polling_attempt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `configuration_polling_attempt` (
  `configuration_id` varchar(100) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `attempt_started` datetime NOT NULL,
  `attempt_finished` datetime NOT NULL,
  `exception_text` mediumtext COLLATE utf8mb4_0900_as_cs,
  `files_downloaded` int DEFAULT NULL,
  `batches_completed` int DEFAULT NULL,
  `batch_splits_notified_ok` int DEFAULT NULL,
  `batch_splits_notified_failure` int DEFAULT NULL,
  PRIMARY KEY (`configuration_id`,`attempt_started`),
  CONSTRAINT `fk_polling_attempt_configuration` FOREIGN KEY (`configuration_id`) REFERENCES `configuration` (`configuration_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_cs;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `configuration_sftp`
--

DROP TABLE IF EXISTS `configuration_sftp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `configuration_sftp` (
  `configuration_id` varchar(100) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `hostname` varchar(100) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `port` int NOT NULL,
  `remote_path` varchar(1000) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `username` varchar(100) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `client_public_key` mediumtext COLLATE utf8mb4_0900_as_cs NOT NULL,
  `client_private_key` mediumtext COLLATE utf8mb4_0900_as_cs NOT NULL,
  `client_private_key_password` varchar(1000) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `host_public_key` mediumtext COLLATE utf8mb4_0900_as_cs NOT NULL,
  PRIMARY KEY (`configuration_id`),
  CONSTRAINT `fk_config_sftp_configuration` FOREIGN KEY (`configuration_id`) REFERENCES `configuration` (`configuration_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_cs;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `configuration_target_api`
--

DROP TABLE IF EXISTS `configuration_target_api`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `configuration_target_api` (
  `single_row_lock` tinyint(1) NOT NULL,
  `target_api_url` varchar(1000) COLLATE utf8mb4_0900_as_cs NOT NULL COMMENT 'URL for POSTing messages (must be https://)',
  `use_voror_security` tinyint(1) NOT NULL DEFAULT '1' COMMENT 'Whether to use Voror Security gateway',
  `security_gateway_url` varchar(500) COLLATE utf8mb4_0900_as_cs DEFAULT NULL COMMENT 'Optional: gateway URL (overrides YAML config)',
  `security_application` varchar(100) COLLATE utf8mb4_0900_as_cs DEFAULT NULL COMMENT 'Optional: app name for gateway (overrides YAML)',
  `temp_directory` varchar(255) COLLATE utf8mb4_0900_as_cs DEFAULT NULL,
  `shared_storage_path` varchar(255) COLLATE utf8mb4_0900_as_cs DEFAULT NULL,
  PRIMARY KEY (`single_row_lock`),
  CONSTRAINT `ck_single_row_lock` CHECK ((`single_row_lock` = true))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_cs;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `emis_organisation_map`
--

DROP TABLE IF EXISTS `emis_organisation_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emis_organisation_map` (
  `guid` varchar(255) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `ods_code` varchar(255) COLLATE utf8mb4_0900_as_cs NOT NULL,
  PRIMARY KEY (`guid`),
  KEY `ix_emis_org_guid` (`guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_cs;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `instance`
--

DROP TABLE IF EXISTS `instance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `instance` (
  `instance_name` varchar(100) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `hostname` varchar(500) COLLATE utf8mb4_0900_as_cs DEFAULT NULL,
  `http_management_port` int DEFAULT NULL,
  `last_config_get_date` datetime DEFAULT NULL,
  PRIMARY KEY (`instance_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_cs;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `instance_configuration`
--

DROP TABLE IF EXISTS `instance_configuration`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `instance_configuration` (
  `instance_name` varchar(100) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `configuration_id` varchar(100) COLLATE utf8mb4_0900_as_cs NOT NULL,
  PRIMARY KEY (`instance_name`,`configuration_id`),
  UNIQUE KEY `uq_instance_config_configuration_id` (`configuration_id`),
  CONSTRAINT `fk_instance_config_configuration` FOREIGN KEY (`configuration_id`) REFERENCES `configuration` (`configuration_id`),
  CONSTRAINT `fk_instance_config_instance` FOREIGN KEY (`instance_name`) REFERENCES `instance` (`instance_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_cs;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `interface_file_type`
--

DROP TABLE IF EXISTS `interface_file_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `interface_file_type` (
  `interface_type_id` int NOT NULL,
  `file_type_identifier` varchar(250) COLLATE utf8mb4_0900_as_cs NOT NULL,
  PRIMARY KEY (`interface_type_id`,`file_type_identifier`),
  CONSTRAINT `fk_ifiletype_interface_type` FOREIGN KEY (`interface_type_id`) REFERENCES `interface_type` (`interface_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_cs;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `interface_type`
--

DROP TABLE IF EXISTS `interface_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `interface_type` (
  `interface_type_id` int NOT NULL,
  `interface_type_name` varchar(250) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `data_frequency_days` int NOT NULL COMMENT 'How often we expect data in days',
  PRIMARY KEY (`interface_type_id`),
  UNIQUE KEY `uq_interface_type_name` (`interface_type_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_cs;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `notification_message`
--

DROP TABLE IF EXISTS `notification_message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_message` (
  `notification_message_id` int NOT NULL AUTO_INCREMENT,
  `batch_id` int NOT NULL,
  `batch_split_id` int NOT NULL,
  `configuration_id` varchar(100) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `message_uuid` char(36) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `timestamp` datetime DEFAULT NULL,
  `outbound` longtext COLLATE utf8mb4_0900_as_cs,
  `inbound` mediumtext COLLATE utf8mb4_0900_as_cs,
  `was_success` tinyint(1) NOT NULL,
  `error_text` mediumtext COLLATE utf8mb4_0900_as_cs,
  PRIMARY KEY (`notification_message_id`),
  UNIQUE KEY `uq_notification_message_uuid` (`message_uuid`),
  KEY `ix_notification_recent` (`configuration_id`,`timestamp` DESC),
  KEY `ix_notification_batch_split` (`batch_id`,`batch_split_id`,`timestamp`),
  KEY `fk_notification_batch_split` (`configuration_id`,`batch_id`,`batch_split_id`),
  CONSTRAINT `fk_notification_batch_split` FOREIGN KEY (`configuration_id`, `batch_id`, `batch_split_id`) REFERENCES `batch_split` (`configuration_id`, `batch_id`, `batch_split_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_cs ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tpp_organisation_gms_registration_map`
--

DROP TABLE IF EXISTS `tpp_organisation_gms_registration_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tpp_organisation_gms_registration_map` (
  `organisation_id` varchar(20) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `patient_id` bigint NOT NULL,
  `gms_organisation_id` varchar(20) COLLATE utf8mb4_0900_as_cs NOT NULL,
  PRIMARY KEY (`organisation_id`,`patient_id`,`gms_organisation_id`),
  KEY `ix_tpp_org_gms_org_id` (`organisation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_cs;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tpp_organisation_map`
--

DROP TABLE IF EXISTS `tpp_organisation_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tpp_organisation_map` (
  `ods_code` varchar(255) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_0900_as_cs NOT NULL,
  PRIMARY KEY (`ods_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_cs;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `unknown_file`
--

DROP TABLE IF EXISTS `unknown_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `unknown_file` (
  `unknown_file_id` int NOT NULL AUTO_INCREMENT,
  `configuration_id` varchar(100) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `insert_date` datetime DEFAULT NULL,
  `filename` varchar(500) COLLATE utf8mb4_0900_as_cs NOT NULL,
  `remote_created_date` datetime DEFAULT NULL,
  `remote_size_bytes` bigint NOT NULL,
  PRIMARY KEY (`unknown_file_id`),
  KEY `ix_unknown_file_config` (`configuration_id`),
  CONSTRAINT `fk_unknown_file_configuration` FOREIGN KEY (`configuration_id`) REFERENCES `configuration` (`configuration_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_cs;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping events for database 'sftpreader'
--

--
-- Dumping routines for database 'sftpreader'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-30 14:14:03
