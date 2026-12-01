CREATE DATABASE  IF NOT EXISTS `publisher_transform` /*!40100 DEFAULT CHARACTER SET latin1 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `publisher_transform`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 10.0.200.243    Database: publisher_transform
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
-- Table structure for table `cerner_clinical_event_mapping_state`
--

DROP TABLE IF EXISTS `cerner_clinical_event_mapping_state`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cerner_clinical_event_mapping_state` (
  `service_id` char(36) NOT NULL,
  `event_id` bigint NOT NULL,
  `event_cd` varchar(10) DEFAULT NULL COMMENT 'Almost all are numeric but there are a small number of non-numeric ones',
  `event_cd_term` varchar(50) DEFAULT NULL,
  `event_class_cd` varchar(10) DEFAULT NULL,
  `event_class_cd_term` varchar(50) DEFAULT NULL,
  `event_results_units_cd` varchar(10) DEFAULT NULL,
  `event_results_units_cd_term` varchar(50) DEFAULT NULL,
  `event_result_text` varchar(255) DEFAULT NULL,
  `event_title_text` varchar(255) DEFAULT NULL,
  `event_tag_text` varchar(255) DEFAULT NULL,
  `mapped_snomed_concept_id` varchar(50) DEFAULT NULL,
  `dt_mapping_updated` datetime DEFAULT NULL,
  PRIMARY KEY (`service_id`,`event_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cerner_code_value_ref`
--

DROP TABLE IF EXISTS `cerner_code_value_ref`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cerner_code_value_ref` (
  `code_value_cd` varchar(100) NOT NULL COMMENT 'The value of the code',
  `date` date NOT NULL COMMENT 'Date of the reference',
  `active_ind` tinyint(1) NOT NULL COMMENT 'Whether the reference is active or not',
  `code_desc_txt` varchar(1000) NOT NULL COMMENT 'Description of the code',
  `code_disp_txt` varchar(1000) NOT NULL COMMENT 'Display term of the code',
  `code_meaning_txt` varchar(1000) NOT NULL COMMENT 'The meaning of the code',
  `code_set_nbr` bigint NOT NULL COMMENT 'Code set number',
  `code_set_desc_txt` varchar(1000) NOT NULL COMMENT 'Description of the code set',
  `alias_nhs_cd_alias` varchar(1000) NOT NULL COMMENT 'NHS alias',
  `service_id` varchar(36) NOT NULL COMMENT 'The service the code value ref corresponds to',
  `audit_json` mediumtext COMMENT 'Used for Audit Purposes',
  PRIMARY KEY (`service_id`,`code_set_nbr`,`code_value_cd`),
  KEY `ix_cerner_code_value_ref` (`code_value_cd`),
  KEY `ix_cerner_code_value_ref_set` (`service_id`,`code_set_nbr`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cerner_nomenclature_ref`
--

DROP TABLE IF EXISTS `cerner_nomenclature_ref`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cerner_nomenclature_ref` (
  `service_id` char(36) NOT NULL,
  `nomenclature_id` bigint NOT NULL,
  `active` tinyint(1) DEFAULT NULL,
  `mneomonic_text` text,
  `value_text` text COMMENT 'for SNOMED this the description ID',
  `display_text` text,
  `description_text` text COMMENT 'for SNOMED this is the term',
  `nomenclature_type_code` bigint DEFAULT NULL,
  `vocabulary_code` bigint DEFAULT NULL COMMENT 'links to cerner_code_value_ref and gives the code type, but this is also in the below field',
  `concept_identifier` text COMMENT 'contains the SNOMED concept ID',
  `audit_json` mediumtext,
  PRIMARY KEY (`service_id`,`nomenclature_id`),
  KEY `ix_cerner_nomenclature_ref` (`nomenclature_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fhir_mapping_audit`
--

DROP TABLE IF EXISTS `fhir_mapping_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fhir_mapping_audit` (
  `service_id` char(36) NOT NULL COMMENT 'service the FHIR resource belongs to',
  `resource_id` char(36) NOT NULL COMMENT 'FHIR resource ID',
  `resource_type` varchar(50) NOT NULL COMMENT 'FHIR resource type',
  `version` char(36) NOT NULL COMMENT 'corresponds to version UUID on resource_history table',
  `created_at` datetime NOT NULL COMMENT 'corresponds to created_at field on resource_history table',
  `mappings_json` mediumtext COMMENT 'JSON document of mappings from raw data to FHIR',
  PRIMARY KEY (`service_id`,`created_at`,`version`),
  KEY `ix_resource_created_version` (`resource_id`,`resource_type`,`created_at`,`version`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='staging table for raw data to FHIR resource audit mappings, before moving to archive';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `internal_id_map`
--

DROP TABLE IF EXISTS `internal_id_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `internal_id_map` (
  `service_id` char(36) NOT NULL,
  `id_type` varchar(255) NOT NULL,
  `source_id` varchar(255) NOT NULL,
  `destination_id` varchar(512) NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`service_id`,`id_type`,`source_id`),
  KEY `ix_internal_id_map_destination_id` (`service_id`,`id_type`,`destination_id`,`source_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `resource_field_mappings`
--

DROP TABLE IF EXISTS `resource_field_mappings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resource_field_mappings` (
  `resource_id` char(36) NOT NULL,
  `resource_type` varchar(50) NOT NULL,
  `created_at` datetime NOT NULL,
  `version` char(36) NOT NULL,
  `mappings_json` mediumtext,
  PRIMARY KEY (`resource_id`,`resource_type`,`created_at`,`version`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `resource_id_map`
--

DROP TABLE IF EXISTS `resource_id_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resource_id_map` (
  `service_id` char(36) NOT NULL,
  `resource_type` varchar(50) NOT NULL,
  `source_id` varchar(500) NOT NULL,
  `eds_id` char(36) DEFAULT NULL,
  PRIMARY KEY (`service_id`,`resource_type`,`source_id`),
  KEY `ix_resource_id_map_resource_type_eds_id` (`resource_type`,`eds_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `resource_merge_map`
--

DROP TABLE IF EXISTS `resource_merge_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resource_merge_map` (
  `service_id` char(36) NOT NULL,
  `resource_type` varchar(50) DEFAULT NULL,
  `source_resource_id` char(36) NOT NULL,
  `destination_resource_id` char(36) DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`service_id`,`source_resource_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `source_file_record_audit`
--

DROP TABLE IF EXISTS `source_file_record_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `source_file_record_audit` (
  `id` int NOT NULL,
  `record_number` int DEFAULT NULL,
  `published_file_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COMMENT='table to replace the other four source_file... tables, joining the old audit data to the new audit.published_file... tables';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sus_resource_map`
--

DROP TABLE IF EXISTS `sus_resource_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sus_resource_map` (
  `service_id` char(36) NOT NULL,
  `source_row_id` varchar(200) NOT NULL,
  `destination_resource_type` varchar(100) NOT NULL,
  `destination_resource_id` char(36) NOT NULL,
  PRIMARY KEY (`service_id`,`source_row_id`,`destination_resource_type`,`destination_resource_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping events for database 'publisher_transform'
--

--
-- Dumping routines for database 'publisher_transform'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-30 14:19:01
