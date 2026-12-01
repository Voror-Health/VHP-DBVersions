CREATE DATABASE  IF NOT EXISTS `publisher_common` /*!40100 DEFAULT CHARACTER SET latin1 COLLATE latin1_bin */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `publisher_common`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 10.0.200.243    Database: publisher_common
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
-- Table structure for table `emis_admin_resource_cache_applied`
--

DROP TABLE IF EXISTS `emis_admin_resource_cache_applied`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emis_admin_resource_cache_applied` (
  `service_id` char(36) NOT NULL COMMENT 'links to admin.service',
  `data_sharing_agreement_guid` varchar(36) NOT NULL COMMENT 'so we know what data sharing GUID was applied',
  `date_applied` datetime NOT NULL COMMENT 'datetime the admin cache was applied',
  PRIMARY KEY (`service_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `emis_clinical_code`
--

DROP TABLE IF EXISTS `emis_clinical_code`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emis_clinical_code` (
  `code_id` bigint NOT NULL,
  `code_type` varchar(250) DEFAULT NULL,
  `read_term` varchar(500) DEFAULT NULL,
  `read_code` varchar(250) CHARACTER SET latin1 COLLATE latin1_bin DEFAULT NULL,
  `snomed_concept_id` bigint DEFAULT NULL,
  `snomed_description_id` bigint DEFAULT NULL,
  `snomed_term` varchar(500) DEFAULT NULL,
  `national_code` varchar(250) DEFAULT NULL,
  `national_code_category` varchar(500) DEFAULT NULL,
  `national_code_description` varchar(500) DEFAULT NULL,
  `adjusted_code` varchar(50) CHARACTER SET latin1 COLLATE latin1_bin DEFAULT NULL,
  `is_emis_code` tinyint(1) NOT NULL,
  `dt_last_updated` datetime DEFAULT NULL,
  PRIMARY KEY (`code_id`),
  KEY `ix_row_date` (`code_id`,`dt_last_updated`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `emis_clinical_code_hiearchy`
--

DROP TABLE IF EXISTS `emis_clinical_code_hiearchy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emis_clinical_code_hiearchy` (
  `code_id` bigint NOT NULL,
  `parent_code_id` bigint NOT NULL,
  `dt_last_updated` datetime DEFAULT NULL,
  PRIMARY KEY (`code_id`,`parent_code_id`),
  KEY `ix_code_date` (`code_id`,`dt_last_updated`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `emis_drug_code`
--

DROP TABLE IF EXISTS `emis_drug_code`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emis_drug_code` (
  `code_id` bigint NOT NULL,
  `dmd_concept_id` bigint DEFAULT NULL,
  `dmd_term` varchar(500) DEFAULT NULL,
  `dt_last_updated` datetime DEFAULT NULL,
  PRIMARY KEY (`code_id`),
  KEY `ix_row_date` (`code_id`,`dt_last_updated`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `emis_location`
--

DROP TABLE IF EXISTS `emis_location`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emis_location` (
  `location_guid` varchar(255) NOT NULL,
  `location_name` varchar(255) DEFAULT NULL,
  `location_type_description` varchar(255) DEFAULT NULL,
  `parent_location_guid` varchar(255) DEFAULT NULL,
  `open_date` date DEFAULT NULL,
  `close_date` date DEFAULT NULL,
  `main_contact_name` varchar(255) DEFAULT NULL,
  `fax_number` varchar(255) DEFAULT NULL,
  `email_address` varchar(255) DEFAULT NULL,
  `phone_number` varchar(255) DEFAULT NULL,
  `house_name_flat_number` varchar(255) DEFAULT NULL,
  `number_and_street` varchar(255) DEFAULT NULL,
  `village` varchar(255) DEFAULT NULL,
  `town` varchar(255) DEFAULT NULL,
  `county` varchar(255) DEFAULT NULL,
  `postcode` varchar(255) DEFAULT NULL,
  `deleted` tinyint(1) DEFAULT NULL,
  `published_file_id` int DEFAULT NULL,
  `published_file_record_number` int DEFAULT NULL,
  `dt_last_updated` datetime DEFAULT NULL,
  PRIMARY KEY (`location_guid`),
  KEY `ix_row_date` (`location_guid`,`dt_last_updated`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `emis_missing_code_error`
--

DROP TABLE IF EXISTS `emis_missing_code_error`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emis_missing_code_error` (
  `service_id` char(36) NOT NULL,
  `exchange_id` char(36) NOT NULL,
  `timestmp` datetime NOT NULL,
  `file_type` varchar(255) NOT NULL,
  `patient_guid` varchar(255) NOT NULL,
  `code_id` bigint NOT NULL,
  `record_guid` varchar(255) NOT NULL,
  `dt_fixed` datetime DEFAULT NULL,
  `code_type` char(1) NOT NULL,
  PRIMARY KEY (`service_id`,`exchange_id`,`file_type`,`patient_guid`,`code_id`,`record_guid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `emis_organisation`
--

DROP TABLE IF EXISTS `emis_organisation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emis_organisation` (
  `organisation_guid` varchar(255) NOT NULL,
  `cdb` varchar(255) DEFAULT NULL,
  `organisation_name` varchar(255) DEFAULT NULL,
  `ods_code` varchar(255) DEFAULT NULL,
  `parent_organisation_guid` varchar(255) DEFAULT NULL,
  `ccg_organisation_guid` varchar(255) DEFAULT NULL,
  `organisation_type` varchar(255) DEFAULT NULL,
  `open_date` date DEFAULT NULL,
  `close_date` date DEFAULT NULL,
  `main_location_guid` varchar(255) DEFAULT NULL,
  `published_file_id` int DEFAULT NULL,
  `published_file_record_number` int DEFAULT NULL,
  `dt_last_updated` datetime DEFAULT NULL,
  PRIMARY KEY (`organisation_guid`),
  KEY `ix_row_date` (`organisation_guid`,`dt_last_updated`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `emis_organisation_location`
--

DROP TABLE IF EXISTS `emis_organisation_location`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emis_organisation_location` (
  `organisation_guid` varchar(255) NOT NULL,
  `location_guid` varchar(255) NOT NULL,
  `is_main_location` tinyint(1) DEFAULT NULL,
  `deleted` tinyint(1) DEFAULT NULL,
  `published_file_id` int DEFAULT NULL,
  `published_file_record_number` int DEFAULT NULL,
  `dt_last_updated` datetime DEFAULT NULL,
  PRIMARY KEY (`location_guid`,`organisation_guid`),
  KEY `ix_row_date` (`location_guid`,`organisation_guid`,`dt_last_updated`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `emis_user_in_role`
--

DROP TABLE IF EXISTS `emis_user_in_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emis_user_in_role` (
  `user_in_role_guid` varchar(255) NOT NULL,
  `organisation_guid` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `given_name` varchar(255) DEFAULT NULL,
  `surname` varchar(255) DEFAULT NULL,
  `job_category_code` varchar(255) DEFAULT NULL,
  `job_category_name` varchar(255) DEFAULT NULL,
  `contract_start_date` date DEFAULT NULL,
  `contract_end_date` date DEFAULT NULL,
  `published_file_id` int DEFAULT NULL,
  `published_file_record_number` int DEFAULT NULL,
  `dt_last_updated` datetime DEFAULT NULL,
  PRIMARY KEY (`user_in_role_guid`),
  KEY `ix_row_date` (`user_in_role_guid`,`dt_last_updated`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tmp_cc_1782921191179`
--

DROP TABLE IF EXISTS `tmp_cc_1782921191179`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tmp_cc_1782921191179` (
  `CodeId` bigint DEFAULT NULL,
  `Term` varchar(500) COLLATE latin1_bin DEFAULT NULL,
  `ReadTermId` varchar(255) COLLATE latin1_bin DEFAULT NULL,
  `SnomedCTConceptId` varchar(255) COLLATE latin1_bin DEFAULT NULL,
  `SnomedCTDescriptionId` varchar(255) COLLATE latin1_bin DEFAULT NULL,
  `NationalCode` varchar(255) COLLATE latin1_bin DEFAULT NULL,
  `NationalCodeCategory` varchar(255) COLLATE latin1_bin DEFAULT NULL,
  `NationalDescription` varchar(255) COLLATE latin1_bin DEFAULT NULL,
  `EmisCodeCategoryDescription` varchar(255) COLLATE latin1_bin DEFAULT NULL,
  `ProcessingId` int DEFAULT NULL,
  `ParentCodeId` bigint DEFAULT NULL,
  `key_exists` tinyint(1) DEFAULT '0',
  KEY `ix_key_exists` (`key_exists`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tmp_cc_extra_1782921191179`
--

DROP TABLE IF EXISTS `tmp_cc_extra_1782921191179`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tmp_cc_extra_1782921191179` (
  `CodeId` bigint DEFAULT NULL,
  `AdjustedCode` varchar(255) COLLATE latin1_bin DEFAULT NULL,
  `IsEmisCode` tinyint(1) DEFAULT NULL,
  `SnomedTerm` varchar(500) COLLATE latin1_bin DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tpp_config_list_option_2`
--

DROP TABLE IF EXISTS `tpp_config_list_option_2`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tpp_config_list_option_2` (
  `row_id` int NOT NULL COMMENT 'The value of RowIdentifier',
  `config_list_id` int NOT NULL COMMENT 'Configuration list identifier',
  `list_option_name` varchar(1000) NOT NULL COMMENT 'The configuration list option name',
  `dt_last_updated` datetime NOT NULL,
  PRIMARY KEY (`row_id`),
  KEY `ix_row_date` (`row_id`,`dt_last_updated`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tpp_ctv3_hierarchy_ref_2`
--

DROP TABLE IF EXISTS `tpp_ctv3_hierarchy_ref_2`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tpp_ctv3_hierarchy_ref_2` (
  `parent_code` varchar(5) CHARACTER SET latin1 COLLATE latin1_bin NOT NULL,
  `child_code` varchar(5) CHARACTER SET latin1 COLLATE latin1_bin NOT NULL,
  `child_level` int NOT NULL,
  `dt_last_updated` datetime NOT NULL,
  PRIMARY KEY (`child_code`,`parent_code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tpp_ctv3_lookup_2`
--

DROP TABLE IF EXISTS `tpp_ctv3_lookup_2`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tpp_ctv3_lookup_2` (
  `ctv3_code` varchar(5) CHARACTER SET latin1 COLLATE latin1_bin NOT NULL COMMENT 'ctv3 code itself',
  `ctv3_term` varchar(255) DEFAULT NULL COMMENT 'term for ctv3 code',
  `dt_last_updated` datetime NOT NULL,
  PRIMARY KEY (`ctv3_code`),
  KEY `ix_code_updated` (`ctv3_code`,`dt_last_updated`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tpp_ctv3_to_snomed`
--

DROP TABLE IF EXISTS `tpp_ctv3_to_snomed`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tpp_ctv3_to_snomed` (
  `ctv3_code` varchar(5) CHARACTER SET latin1 COLLATE latin1_bin NOT NULL,
  `snomed_concept_id` bigint NOT NULL,
  `dt_last_updated` datetime NOT NULL,
  PRIMARY KEY (`ctv3_code`),
  KEY `ix_code_updated` (`ctv3_code`,`dt_last_updated`),
  KEY `ix_updated` (`dt_last_updated`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tpp_immunisation_content_2`
--

DROP TABLE IF EXISTS `tpp_immunisation_content_2`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tpp_immunisation_content_2` (
  `row_id` int NOT NULL COMMENT 'The value of RowIdentifier',
  `name` varchar(100) NOT NULL COMMENT 'The name of the immunisation',
  `content` varchar(255) NOT NULL COMMENT 'The contents of the immunisation',
  `dt_last_updated` datetime NOT NULL,
  PRIMARY KEY (`row_id`),
  KEY `ix_row_date` (`row_id`,`dt_last_updated`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tpp_mapping_ref_2`
--

DROP TABLE IF EXISTS `tpp_mapping_ref_2`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tpp_mapping_ref_2` (
  `row_id` int NOT NULL COMMENT 'The value of RowIdentifier',
  `group_id` int NOT NULL COMMENT 'Mapping group identifier',
  `mapped_term` varchar(1000) NOT NULL COMMENT 'The mapped term of the RowIdentifier',
  `dt_last_updated` datetime NOT NULL,
  PRIMARY KEY (`row_id`),
  KEY `ix_row_date` (`row_id`,`dt_last_updated`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tpp_multilex_action_group_lookup`
--

DROP TABLE IF EXISTS `tpp_multilex_action_group_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tpp_multilex_action_group_lookup` (
  `action_group_id` int NOT NULL,
  `action_group_name` varchar(255) NOT NULL,
  PRIMARY KEY (`action_group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tpp_multilex_to_ctv3_map_2`
--

DROP TABLE IF EXISTS `tpp_multilex_to_ctv3_map_2`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tpp_multilex_to_ctv3_map_2` (
  `multilex_product_id` int NOT NULL,
  `ctv3_code` varchar(5) CHARACTER SET latin1 COLLATE latin1_bin NOT NULL,
  `ctv3_term` text NOT NULL,
  `dt_last_updated` datetime NOT NULL,
  PRIMARY KEY (`multilex_product_id`),
  KEY `ix_row_date` (`multilex_product_id`,`dt_last_updated`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tpp_staff_member`
--

DROP TABLE IF EXISTS `tpp_staff_member`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tpp_staff_member` (
  `row_id` int NOT NULL COMMENT 'unique TPP identifier',
  `staff_name` varchar(255) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `national_id_type` varchar(50) DEFAULT NULL,
  `national_id` varchar(50) DEFAULT NULL,
  `smartcard_id` varchar(50) DEFAULT NULL,
  `published_file_id` int DEFAULT NULL COMMENT 'where this came from, relates to audit.published_file',
  `published_file_record_number` int DEFAULT NULL COMMENT 'record number in source file',
  `dt_last_updated` datetime DEFAULT NULL COMMENT 'data date time that this was last updated from',
  PRIMARY KEY (`row_id`),
  KEY `ix` (`row_id`,`dt_last_updated`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tpp_staff_member_profile`
--

DROP TABLE IF EXISTS `tpp_staff_member_profile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tpp_staff_member_profile` (
  `row_id` int NOT NULL COMMENT 'unique TPP identifier',
  `organisation_id` varchar(255) DEFAULT NULL COMMENT 'ODS code of owning org',
  `staff_member_row_id` int DEFAULT NULL COMMENT 'unique TPP ID of the staff member record this is for',
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `role_name` varchar(255) DEFAULT NULL COMMENT 'textual description of role type',
  `ppa_id` varchar(255) DEFAULT NULL,
  `gp_local_code` varchar(255) DEFAULT NULL,
  `gmp_id` varchar(255) DEFAULT NULL,
  `removed_data` tinyint(1) DEFAULT NULL,
  `published_file_id` int DEFAULT NULL COMMENT 'where this came from, relates to audit.published_file',
  `published_file_record_number` int DEFAULT NULL COMMENT 'record number in source file',
  `dt_last_updated` datetime DEFAULT NULL COMMENT 'data date time that this was last updated from',
  PRIMARY KEY (`row_id`),
  KEY `ix` (`row_id`,`dt_last_updated`),
  KEY `ix2` (`staff_member_row_id`,`organisation_id`,`row_id`),
  KEY `ix3` (`staff_member_row_id`,`row_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `vision_read2_code`
--

DROP TABLE IF EXISTS `vision_read2_code`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vision_read2_code` (
  `read_code` varchar(5) CHARACTER SET latin1 COLLATE latin1_bin NOT NULL COMMENT 'read2 code',
  `read_term` varchar(255) NOT NULL COMMENT 'term for read2 code',
  `is_vision_code` tinyint(1) NOT NULL COMMENT 'whether true Read2 or locally added',
  `approx_usage` int NOT NULL COMMENT 'approximate count of usage in DDS',
  `dt_last_updated` datetime NOT NULL COMMENT 'last time a record changed (not counting the usage count)',
  PRIMARY KEY (`read_code`,`read_term`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='Vision Read2 codes have multiple terms with no indicator which is preferred, so this table stores them all';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `vision_read2_to_snomed_map`
--

DROP TABLE IF EXISTS `vision_read2_to_snomed_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vision_read2_to_snomed_map` (
  `read_code` varchar(5) CHARACTER SET latin1 COLLATE latin1_bin NOT NULL COMMENT 'read2 code',
  `snomed_concept_id` bigint NOT NULL COMMENT 'mapped snomed concept ID',
  `d_last_used` date NOT NULL COMMENT 'tells us the date this mapping was last used to help calculate if a mapping has changed',
  `dt_last_updated` datetime NOT NULL COMMENT 'when this mapping last changed',
  PRIMARY KEY (`read_code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='Stores the Vision Read2/local code to Snomed mappings';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping events for database 'publisher_common'
--

--
-- Dumping routines for database 'publisher_common'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-30 14:18:47
