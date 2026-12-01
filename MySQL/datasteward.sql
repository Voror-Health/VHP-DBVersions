CREATE DATABASE  IF NOT EXISTS `datasteward` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `datasteward`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 10.0.200.243    Database: datasteward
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
  `item_id` char(36) NOT NULL,
  `audit_id` char(36) DEFAULT NULL,
  `item_type_id` int DEFAULT NULL,
  `is_deleted` tinyint(1) DEFAULT NULL,
  `organisation_id` char(36) DEFAULT NULL,
  PRIMARY KEY (`item_id`),
  KEY `active_item_org_type_deleted_idx` (`organisation_id`,`item_type_id`,`is_deleted`),
  KEY `active_item_type_deleted_org_idx` (`item_type_id`,`is_deleted`,`organisation_id`),
  KEY `active_item_org_deleted_type_idx` (`organisation_id`,`is_deleted`,`item_type_id`),
  KEY `active_item_item_org_type_idx` (`item_id`,`organisation_id`,`item_type_id`),
  KEY `active_item_audit_org_type_idx` (`audit_id`,`organisation_id`,`item_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `address`
--

DROP TABLE IF EXISTS `address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `address` (
  `uuid` char(36) NOT NULL,
  `organisation_uuid` char(36) NOT NULL,
  `building_name` varchar(100) DEFAULT NULL,
  `number_and_street` varchar(100) DEFAULT NULL,
  `locality` varchar(100) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `county` varchar(100) DEFAULT NULL,
  `postcode` varchar(100) DEFAULT NULL,
  `lat` decimal(10,6) DEFAULT NULL,
  `lng` decimal(10,6) DEFAULT NULL,
  `geolocation_reprocess` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`uuid`),
  KEY `address_organisation_uuid_fk` (`organisation_uuid`),
  CONSTRAINT `address_organisation_uuid_fk` FOREIGN KEY (`organisation_uuid`) REFERENCES `organisation` (`uuid`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Holds address information for organisations';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `application`
--

DROP TABLE IF EXISTS `application`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application` (
  `id` char(36) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(500) NOT NULL,
  `application_tree` text NOT NULL,
  `is_deleted` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Applications with their full module/options tree';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `application_access_profile`
--

DROP TABLE IF EXISTS `application_access_profile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application_access_profile` (
  `id` char(36) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(500) NOT NULL,
  `application_id` char(36) NOT NULL,
  `is_deleted` tinyint(1) DEFAULT NULL,
  `super_user` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `application_access_profile_application_id_fk` (`application_id`),
  CONSTRAINT `application_access_profile_application_id_fk` FOREIGN KEY (`application_id`) REFERENCES `application` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Access profiles for a particular application';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `application_policy`
--

DROP TABLE IF EXISTS `application_policy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application_policy` (
  `id` char(36) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(1000) NOT NULL,
  `job_category_id` char(36) NOT NULL,
  `is_deleted` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `application_policy_job_category_id_fk` (`job_category_id`),
  CONSTRAINT `application_policy_job_category_id_fk` FOREIGN KEY (`job_category_id`) REFERENCES `job_category` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Groupings of application access attributes';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `application_policy_attribute`
--

DROP TABLE IF EXISTS `application_policy_attribute`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application_policy_attribute` (
  `id` char(36) NOT NULL,
  `application_policy_id` char(36) NOT NULL,
  `application_access_profile_id` char(36) NOT NULL,
  `is_deleted` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `application_policy_attribute_policy_id_fk` (`application_policy_id`),
  KEY `application_policy_attribute_access_profile_id_fk` (`application_access_profile_id`),
  CONSTRAINT `application_policy_attribute_access_profile_id_fk` FOREIGN KEY (`application_access_profile_id`) REFERENCES `application_access_profile` (`id`),
  CONSTRAINT `application_policy_attribute_policy_id_fk` FOREIGN KEY (`application_policy_id`) REFERENCES `application_policy` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Mapping between application policy and attributes';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `audit`
--

DROP TABLE IF EXISTS `audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit` (
  `id` char(36) NOT NULL,
  `user_id` varchar(255) NOT NULL,
  `organisation_id` char(36) DEFAULT NULL,
  `project_id` char(36) DEFAULT NULL,
  `timestamp` datetime NOT NULL,
  `audit_type` smallint DEFAULT NULL,
  `item_before` varchar(255) DEFAULT NULL,
  `item_after` varchar(255) DEFAULT NULL,
  `item_type` smallint DEFAULT NULL,
  `audit_json` mediumtext,
  PRIMARY KEY (`id`,`user_id`,`timestamp`),
  KEY `audit_timestamp_idx` (`timestamp`),
  KEY `audit_item_idx` (`item_after`,`item_before`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `audit_action`
--

DROP TABLE IF EXISTS `audit_action`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_action` (
  `id` smallint NOT NULL,
  `action_type` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `business_case_status`
--

DROP TABLE IF EXISTS `business_case_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `business_case_status` (
  `id` smallint NOT NULL,
  `business_case_status` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cohort`
--

DROP TABLE IF EXISTS `cohort`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cohort` (
  `uuid` char(36) NOT NULL,
  `name` varchar(100) NOT NULL,
  `consent_model_id` smallint DEFAULT NULL,
  `description` varchar(10000) DEFAULT NULL,
  `technical_definition` mediumtext,
  PRIMARY KEY (`uuid`),
  KEY `cohort_consent_model_id_fk` (`consent_model_id`),
  KEY `cohort_name_idx` (`name`),
  CONSTRAINT `cohort_consent_model_id_fk` FOREIGN KEY (`consent_model_id`) REFERENCES `consent_model` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Holds details of the Cohorts that have been defined';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `consent_model`
--

DROP TABLE IF EXISTS `consent_model`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `consent_model` (
  `id` smallint NOT NULL,
  `consent_model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `data_exchange`
--

DROP TABLE IF EXISTS `data_exchange`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `data_exchange` (
  `uuid` char(36) NOT NULL,
  `name` varchar(100) NOT NULL,
  `publisher` tinyint(1) NOT NULL,
  `direction_id` smallint DEFAULT NULL,
  `system_name` varchar(100) DEFAULT NULL,
  `flow_schedule_id` smallint NOT NULL,
  `approximate_volume` int NOT NULL,
  `data_exchange_method_id` smallint NOT NULL,
  `flow_status_id` smallint NOT NULL,
  `security_infrastructure_id` smallint NOT NULL,
  `security_architecture_id` smallint NOT NULL,
  `endpoint` varchar(100) NOT NULL,
  PRIMARY KEY (`uuid`),
  KEY `data_exchange_flow_schedule_id_fk` (`flow_schedule_id`),
  KEY `data_exchange_data_exchange_method_id_fk` (`data_exchange_method_id`),
  KEY `data_exchange_flow_status_id_fk` (`flow_status_id`),
  KEY `data_exchange_direction_id_fk` (`direction_id`),
  KEY `data_exchange_name_idx` (`name`),
  CONSTRAINT `data_exchange_data_exchange_method_id_fk` FOREIGN KEY (`data_exchange_method_id`) REFERENCES `data_exchange_method` (`id`),
  CONSTRAINT `data_exchange_direction_id_fk` FOREIGN KEY (`direction_id`) REFERENCES `flow_direction` (`id`),
  CONSTRAINT `data_exchange_flow_schedule_id_fk` FOREIGN KEY (`flow_schedule_id`) REFERENCES `flow_schedule` (`id`),
  CONSTRAINT `data_exchange_flow_status_id_fk` FOREIGN KEY (`flow_status_id`) REFERENCES `flow_status` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Holds details of the data exchange configurations';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `data_exchange_method`
--

DROP TABLE IF EXISTS `data_exchange_method`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `data_exchange_method` (
  `id` smallint NOT NULL,
  `data_exchange_method` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `data_flow`
--

DROP TABLE IF EXISTS `data_flow`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `data_flow` (
  `uuid` char(36) NOT NULL,
  `purpose` varchar(500) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `storage_protocol_id` smallint NOT NULL,
  `consent_model_id` smallint DEFAULT NULL,
  `deidentification_level` smallint DEFAULT NULL,
  PRIMARY KEY (`uuid`),
  KEY `data_flow_storage_protocol_id_fk` (`storage_protocol_id`),
  KEY `data_flow_consent_model_id_fk` (`consent_model_id`),
  KEY `data_flow_deidentification_level_fk` (`deidentification_level`),
  KEY `data_flow_name_idx` (`name`),
  CONSTRAINT `data_flow_consent_model_id_fk` FOREIGN KEY (`consent_model_id`) REFERENCES `consent_model` (`id`),
  CONSTRAINT `data_flow_deidentification_level_fk` FOREIGN KEY (`deidentification_level`) REFERENCES `deidentification_level` (`id`),
  CONSTRAINT `data_flow_storage_protocol_id_fk` FOREIGN KEY (`storage_protocol_id`) REFERENCES `storage_protocol` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Holds details of the data flow configurations';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `data_processing_agreement`
--

DROP TABLE IF EXISTS `data_processing_agreement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `data_processing_agreement` (
  `uuid` char(36) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(10000) DEFAULT NULL,
  `derivation` varchar(100) DEFAULT NULL,
  `publisher_information` varchar(100) DEFAULT NULL,
  `publisher_contract_information` varchar(100) DEFAULT NULL,
  `publisher_dataset` char(36) DEFAULT NULL,
  `dsa_status_id` smallint NOT NULL,
  `return_to_sender_policy` varchar(100) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  PRIMARY KEY (`uuid`),
  KEY `data_processing_agreement_dsa_status_id_fk` (`dsa_status_id`),
  KEY `data_processing_agreement_name_idx` (`name`),
  CONSTRAINT `data_processing_agreement_dsa_status_id_fk` FOREIGN KEY (`dsa_status_id`) REFERENCES `dsa_status` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Holds details of the data processing agreements';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `data_sharing_agreement`
--

DROP TABLE IF EXISTS `data_sharing_agreement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `data_sharing_agreement` (
  `uuid` char(36) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `derivation` varchar(100) DEFAULT NULL,
  `dsa_status_id` smallint NOT NULL,
  `consent_model_id` smallint NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  PRIMARY KEY (`uuid`),
  KEY `data_sharing_agreement_dsa_status_id_fk` (`dsa_status_id`),
  KEY `data_sharing_agreement_consent_model_id_fk` (`consent_model_id`),
  KEY `data_sharing_agreement_name_idx` (`name`),
  CONSTRAINT `data_sharing_agreement_consent_model_id_fk` FOREIGN KEY (`consent_model_id`) REFERENCES `consent_model` (`id`),
  CONSTRAINT `data_sharing_agreement_dsa_status_id_fk` FOREIGN KEY (`dsa_status_id`) REFERENCES `dsa_status` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Holds details of the data sharing agreements';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `data_sharing_summary`
--

DROP TABLE IF EXISTS `data_sharing_summary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `data_sharing_summary` (
  `uuid` char(36) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `purpose` varchar(500) DEFAULT NULL,
  `nature_of_information_id` smallint NOT NULL,
  `schedule2_condition` varchar(100) DEFAULT NULL,
  `benefit_to_sharing` varchar(200) DEFAULT NULL,
  `overview_of_data_items` varchar(100) DEFAULT NULL,
  `format_type_id` smallint NOT NULL,
  `data_subject_type_id` smallint NOT NULL,
  `nature_of_persons_accessing_data` varchar(100) DEFAULT NULL,
  `review_cycle_id` smallint NOT NULL,
  `review_date` date DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `evidence_of_agreement` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`uuid`),
  KEY `data_sharing_summary_format_type_id_fk` (`format_type_id`),
  KEY `data_sharing_summary_nature_of_info_id_fk` (`nature_of_information_id`),
  KEY `data_sharing_summary_subject_type_id_fk` (`data_subject_type_id`),
  KEY `data_sharing_summary_review_cycle_id_fk` (`review_cycle_id`),
  KEY `data_sharing_summary_name_idx` (`name`),
  CONSTRAINT `data_sharing_summary_format_type_id_fk` FOREIGN KEY (`format_type_id`) REFERENCES `format_type` (`id`),
  CONSTRAINT `data_sharing_summary_nature_of_info_id_fk` FOREIGN KEY (`nature_of_information_id`) REFERENCES `nature_of_information` (`id`),
  CONSTRAINT `data_sharing_summary_review_cycle_id_fk` FOREIGN KEY (`review_cycle_id`) REFERENCES `review_cycle` (`id`),
  CONSTRAINT `data_sharing_summary_subject_type_id_fk` FOREIGN KEY (`data_subject_type_id`) REFERENCES `data_subject_type` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Holds details of the data sharing summaries';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `data_subject_type`
--

DROP TABLE IF EXISTS `data_subject_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `data_subject_type` (
  `id` smallint NOT NULL,
  `data_subject_type` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dataset`
--

DROP TABLE IF EXISTS `dataset`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dataset` (
  `uuid` char(36) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(10000) DEFAULT NULL,
  `technical_definition` mediumtext,
  PRIMARY KEY (`uuid`),
  KEY `dataset_name_idx` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Holds details of the datasets that have been defined';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `deidentification_level`
--

DROP TABLE IF EXISTS `deidentification_level`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `deidentification_level` (
  `id` smallint NOT NULL,
  `deidentification_level` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `delegation`
--

DROP TABLE IF EXISTS `delegation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `delegation` (
  `uuid` char(36) NOT NULL,
  `name` varchar(100) NOT NULL,
  `root_organisation` char(36) DEFAULT NULL,
  `is_deleted` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`uuid`),
  KEY `delegation_name_idx` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Delegation of user creation between organisations';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `delegation_relationship`
--

DROP TABLE IF EXISTS `delegation_relationship`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `delegation_relationship` (
  `uuid` char(36) NOT NULL,
  `delegation` char(36) NOT NULL,
  `parent_uuid` char(36) NOT NULL,
  `parent_type` smallint NOT NULL,
  `child_uuid` char(36) NOT NULL,
  `child_type` smallint NOT NULL,
  `include_all_children` tinyint(1) NOT NULL,
  `create_super_users` tinyint(1) NOT NULL,
  `create_users` tinyint(1) NOT NULL,
  `is_deleted` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`uuid`),
  KEY `delegation_relationship_delegation_child_parent_idx` (`delegation`,`child_uuid`,`child_type`,`parent_uuid`,`parent_type`),
  CONSTRAINT `delegation_relationship_delegation_fk` FOREIGN KEY (`delegation`) REFERENCES `delegation` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Parent/child relationships within a delegation';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `documentation`
--

DROP TABLE IF EXISTS `documentation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documentation` (
  `uuid` char(36) NOT NULL,
  `title` varchar(200) NOT NULL,
  `filename` varchar(200) NOT NULL,
  `filedata` mediumtext NOT NULL,
  PRIMARY KEY (`uuid`),
  KEY `documentation_title_idx` (`title`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Hold documentation associated with sharing agreements';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dsa_status`
--

DROP TABLE IF EXISTS `dsa_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dsa_status` (
  `id` smallint NOT NULL,
  `dsa_status` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `extract_technical_details`
--

DROP TABLE IF EXISTS `extract_technical_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `extract_technical_details` (
  `uuid` char(36) NOT NULL,
  `name` varchar(200) DEFAULT NULL,
  `sftp_host_name` varchar(100) DEFAULT NULL,
  `sftp_host_directory` varchar(100) DEFAULT NULL,
  `sftp_host_port` varchar(10) DEFAULT NULL,
  `sftp_client_username` varchar(100) DEFAULT NULL,
  `sftp_client_private_key_password` varchar(100) DEFAULT NULL,
  `sftp_host_public_key_filename` varchar(100) DEFAULT NULL,
  `sftp_host_public_key_filedata` mediumtext,
  `sftp_client_private_key_filename` varchar(100) DEFAULT NULL,
  `sftp_client_private_key_filedata` mediumtext,
  `pgp_customer_public_key_filename` varchar(100) DEFAULT NULL,
  `pgp_customer_public_key_filedata` mediumtext,
  `pgp_internal_public_key_filename` varchar(100) DEFAULT NULL,
  `pgp_internal_public_key_filedata` mediumtext,
  PRIMARY KEY (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Hold extract technical details';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `flow_direction`
--

DROP TABLE IF EXISTS `flow_direction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flow_direction` (
  `id` smallint NOT NULL,
  `direction` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `flow_schedule`
--

DROP TABLE IF EXISTS `flow_schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flow_schedule` (
  `id` smallint NOT NULL,
  `flow_schedule` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `flow_status`
--

DROP TABLE IF EXISTS `flow_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flow_status` (
  `id` smallint NOT NULL,
  `flow_status` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `format_type`
--

DROP TABLE IF EXISTS `format_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `format_type` (
  `id` smallint NOT NULL,
  `format_type` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `item_type`
--

DROP TABLE IF EXISTS `item_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_type` (
  `id` smallint NOT NULL,
  `item_type` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `job_category`
--

DROP TABLE IF EXISTS `job_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_category` (
  `id` char(36) NOT NULL,
  `code` varchar(5) NOT NULL,
  `name` varchar(100) NOT NULL,
  `is_deleted` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='NHS national job-category list';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `map_type`
--

DROP TABLE IF EXISTS `map_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `map_type` (
  `id` smallint NOT NULL,
  `map_type` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `master_mapping`
--

DROP TABLE IF EXISTS `master_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `master_mapping` (
  `child_uuid` char(36) NOT NULL,
  `child_map_type_id` smallint NOT NULL,
  `parent_uuid` char(36) NOT NULL,
  `parent_map_type_id` smallint NOT NULL,
  `is_default` tinyint(1) NOT NULL,
  `inserted_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`child_uuid`,`child_map_type_id`,`parent_uuid`,`parent_map_type_id`),
  KEY `master_mapping_child_map_type_id_fk` (`child_map_type_id`),
  KEY `master_mapping_parent_map_type_id_fk` (`parent_map_type_id`),
  CONSTRAINT `master_mapping_child_map_type_id_fk` FOREIGN KEY (`child_map_type_id`) REFERENCES `map_type` (`id`),
  CONSTRAINT `master_mapping_parent_map_type_id_fk` FOREIGN KEY (`parent_map_type_id`) REFERENCES `map_type` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='How each item is linked to other items';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `nature_of_information`
--

DROP TABLE IF EXISTS `nature_of_information`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nature_of_information` (
  `id` smallint NOT NULL,
  `nature_of_information` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `organisation`
--

DROP TABLE IF EXISTS `organisation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `organisation` (
  `uuid` char(36) NOT NULL,
  `name` varchar(100) NOT NULL,
  `alternative_name` varchar(100) DEFAULT NULL,
  `ods_code` varchar(10) DEFAULT NULL,
  `ico_code` varchar(10) DEFAULT NULL,
  `ig_toolkit_status` varchar(10) DEFAULT NULL,
  `date_of_registration` date DEFAULT NULL,
  `registration_person` char(36) DEFAULT NULL,
  `evidence_of_registration` varchar(500) DEFAULT NULL,
  `is_service` tinyint(1) NOT NULL,
  `type` smallint NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `bulk_imported` tinyint(1) NOT NULL,
  `bulk_item_updated` tinyint(1) NOT NULL,
  `bulk_conflicted_with` char(36) DEFAULT NULL,
  `system_supplier_system_id` smallint DEFAULT NULL,
  `system_supplier_reference` varchar(50) DEFAULT NULL,
  `system_supplier_sharing_activated` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`uuid`),
  KEY `organisation_system_supplier_system_id_fk` (`system_supplier_system_id`),
  KEY `organisation_name_idx` (`name`),
  KEY `organisation_ods_code_idx` (`ods_code`),
  KEY `organisation_name_ods_code_idx` (`name`,`ods_code`),
  KEY `organisation_type_idx` (`type`),
  CONSTRAINT `organisation_system_supplier_system_id_fk` FOREIGN KEY (`system_supplier_system_id`) REFERENCES `system_supplier_system` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Holds all the details of the organisations';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `organisation_type`
--

DROP TABLE IF EXISTS `organisation_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `organisation_type` (
  `id` smallint NOT NULL,
  `organisation_type` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `project`
--

DROP TABLE IF EXISTS `project`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `project` (
  `uuid` char(36) NOT NULL,
  `name` varchar(100) NOT NULL,
  `lead_user` varchar(255) DEFAULT NULL,
  `technical_lead_user` varchar(255) DEFAULT NULL,
  `consent_model_id` smallint DEFAULT NULL,
  `deidentification_level` smallint DEFAULT NULL,
  `project_type_id` smallint DEFAULT NULL,
  `security_infrastructure_id` smallint DEFAULT NULL,
  `ip_address` varchar(50) DEFAULT NULL,
  `summary` varchar(500) DEFAULT NULL,
  `business_case` varchar(500) DEFAULT NULL,
  `business_case_status` smallint DEFAULT NULL,
  `objectives` varchar(500) DEFAULT NULL,
  `security_architecture_id` smallint NOT NULL,
  `storage_protocol_id` smallint NOT NULL,
  `flow_schedule_id` smallint DEFAULT NULL,
  `project_status_id` smallint NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `config_name` varchar(200) DEFAULT NULL COMMENT 'Subscriber config record this (distribution) project feeds',
  `authorised_by` varchar(100) DEFAULT NULL COMMENT 'Casdoor user name of whoever authorised the project (legacy rows: Keycloak user UUID)',
  `authorised_date` datetime DEFAULT NULL COMMENT 'When the project was authorised',
  PRIMARY KEY (`uuid`),
  KEY `project_storage_protocol_id_fk` (`storage_protocol_id`),
  KEY `project_consent_model_id_fk` (`consent_model_id`),
  KEY `project_deidentification_level_fk` (`deidentification_level`),
  KEY `project_type_fk` (`project_type_id`),
  KEY `project_security_infrastructure_fk` (`security_infrastructure_id`),
  KEY `project_security_architecture_fk` (`security_architecture_id`),
  KEY `project_business_case_status_fk` (`business_case_status`),
  KEY `project_flow_schedule_fk` (`flow_schedule_id`),
  KEY `project_status_id_fk` (`project_status_id`),
  KEY `project_name_idx` (`name`),
  CONSTRAINT `project_business_case_status_fk` FOREIGN KEY (`business_case_status`) REFERENCES `business_case_status` (`id`),
  CONSTRAINT `project_consent_model_id_fk` FOREIGN KEY (`consent_model_id`) REFERENCES `consent_model` (`id`),
  CONSTRAINT `project_deidentification_level_fk` FOREIGN KEY (`deidentification_level`) REFERENCES `deidentification_level` (`id`),
  CONSTRAINT `project_flow_schedule_fk` FOREIGN KEY (`flow_schedule_id`) REFERENCES `flow_schedule` (`id`),
  CONSTRAINT `project_security_architecture_fk` FOREIGN KEY (`security_architecture_id`) REFERENCES `security_architecture` (`id`),
  CONSTRAINT `project_security_infrastructure_fk` FOREIGN KEY (`security_infrastructure_id`) REFERENCES `security_infrastructure` (`id`),
  CONSTRAINT `project_status_id_fk` FOREIGN KEY (`project_status_id`) REFERENCES `dsa_status` (`id`),
  CONSTRAINT `project_storage_protocol_id_fk` FOREIGN KEY (`storage_protocol_id`) REFERENCES `storage_protocol` (`id`),
  CONSTRAINT `project_type_fk` FOREIGN KEY (`project_type_id`) REFERENCES `project_type` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Holds details of the (data-sharing) projects';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `project_application_policy`
--

DROP TABLE IF EXISTS `project_application_policy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `project_application_policy` (
  `project_uuid` char(36) NOT NULL,
  `application_policy_id` char(36) NOT NULL,
  PRIMARY KEY (`project_uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='An application policy assigned to a project to determine access to applications';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `project_schedule`
--

DROP TABLE IF EXISTS `project_schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `project_schedule` (
  `uuid` char(36) NOT NULL,
  `cron_expression` varchar(200) DEFAULT NULL,
  `cron_description` varchar(250) DEFAULT NULL,
  `cron_settings` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Information regarding project schedule';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `project_type`
--

DROP TABLE IF EXISTS `project_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `project_type` (
  `id` smallint NOT NULL,
  `project_type` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `purpose`
--

DROP TABLE IF EXISTS `purpose`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purpose` (
  `uuid` char(36) NOT NULL,
  `title` varchar(50) NOT NULL,
  `detail` varchar(500) NOT NULL,
  PRIMARY KEY (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Hold purposes/benefits associated with sharing agreements';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `region`
--

DROP TABLE IF EXISTS `region`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `region` (
  `uuid` char(36) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(10000) DEFAULT NULL,
  PRIMARY KEY (`uuid`),
  KEY `region_name_idx` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Holds all the details of the regions';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `review_cycle`
--

DROP TABLE IF EXISTS `review_cycle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `review_cycle` (
  `id` smallint NOT NULL,
  `review_cycle` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `security_architecture`
--

DROP TABLE IF EXISTS `security_architecture`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `security_architecture` (
  `id` smallint NOT NULL,
  `security_architecture` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `security_infrastructure`
--

DROP TABLE IF EXISTS `security_infrastructure`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `security_infrastructure` (
  `id` smallint NOT NULL,
  `security_infrastructure` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `storage_protocol`
--

DROP TABLE IF EXISTS `storage_protocol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `storage_protocol` (
  `id` smallint NOT NULL,
  `storage_protocol` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `system_supplier_system`
--

DROP TABLE IF EXISTS `system_supplier_system`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_supplier_system` (
  `id` smallint NOT NULL,
  `system_supplier_system` varchar(100) NOT NULL,
  `system_supplier` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Hold system supplier systems';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `um_project`
--

DROP TABLE IF EXISTS `um_project`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_project` (
  `id` char(36) NOT NULL,
  `name` varchar(100) NOT NULL,
  `organisation_id` char(36) NOT NULL,
  `available_to_parents` tinyint(1) NOT NULL,
  `definition` text NOT NULL,
  `is_deleted` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `um_project_organisation_id_idx` (`organisation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='UM access-scoping project definitions (legacy user_manager.project; distinct from DSM project)';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user_access_profile`
--

DROP TABLE IF EXISTS `user_access_profile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_access_profile` (
  `id` char(36) NOT NULL,
  `application_access_profile_id` char(36) NOT NULL,
  `profile_tree` text NOT NULL,
  `is_deleted` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_access_profile_access_profile_id_fk` (`application_access_profile_id`),
  CONSTRAINT `user_access_profile_access_profile_id_fk` FOREIGN KEY (`application_access_profile_id`) REFERENCES `application_access_profile` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='A user access profile derived from an application_access_profile';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user_application_policy`
--

DROP TABLE IF EXISTS `user_application_policy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_application_policy` (
  `user_id` varchar(255) NOT NULL,
  `application_policy_id` char(36) NOT NULL,
  PRIMARY KEY (`user_id`),
  KEY `user_application_policy_policy_id_fk` (`application_policy_id`),
  CONSTRAINT `user_application_policy_policy_id_fk` FOREIGN KEY (`application_policy_id`) REFERENCES `application_policy` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='An application policy assigned to a user';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user_project`
--

DROP TABLE IF EXISTS `user_project`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_project` (
  `id` char(36) NOT NULL,
  `user_id` varchar(255) NOT NULL,
  `organisation_id` char(36) NOT NULL,
  `project_id` char(36) DEFAULT NULL,
  `is_default` tinyint(1) DEFAULT '0',
  `is_deleted` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_project_user_id_idx` (`user_id`),
  KEY `user_project_organisation_id_idx` (`organisation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='A project assigned to a user, linked to an organisation';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user_region`
--

DROP TABLE IF EXISTS `user_region`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_region` (
  `user_id` varchar(255) NOT NULL,
  `region_id` char(36) NOT NULL,
  PRIMARY KEY (`user_id`),
  KEY `user_region_region_id_idx` (`region_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='A region assigned to a user';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user_role`
--

DROP TABLE IF EXISTS `user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_role` (
  `id` char(36) NOT NULL,
  `user_id` varchar(255) NOT NULL,
  `role_type_id` char(36) DEFAULT NULL,
  `organisation_id` char(36) NOT NULL,
  `user_access_profile_id` char(36) DEFAULT NULL,
  `is_default` tinyint(1) DEFAULT '0',
  `is_deleted` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_role_user_access_profile_id_fk` (`user_access_profile_id`),
  KEY `user_role_user_id_idx` (`user_id`),
  KEY `user_role_organisation_id_idx` (`organisation_id`),
  CONSTRAINT `user_role_user_access_profile_id_fk` FOREIGN KEY (`user_access_profile_id`) REFERENCES `user_access_profile` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='A role assigned to a user';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user_role_project`
--

DROP TABLE IF EXISTS `user_role_project`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_role_project` (
  `user_role_id` char(36) NOT NULL,
  `project_id` char(36) NOT NULL,
  `is_deleted` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`user_role_id`,`project_id`),
  CONSTRAINT `user_role_project_user_role_id_fk` FOREIGN KEY (`user_role_id`) REFERENCES `user_role` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Projects enabled for a user role';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping events for database 'datasteward'
--

--
-- Dumping routines for database 'datasteward'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-30 14:13:37
