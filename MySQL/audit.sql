CREATE DATABASE  IF NOT EXISTS `audit` /*!40100 DEFAULT CHARACTER SET latin1 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `audit`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 10.0.200.243    Database: audit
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
-- Table structure for table `application_heartbeat`
--

DROP TABLE IF EXISTS `application_heartbeat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application_heartbeat` (
  `application_name` varchar(255) NOT NULL COMMENT 'top-level name of the app e.g. QueueReader',
  `application_instance_name` varchar(255) NOT NULL COMMENT 'identifies the instance of the app e.g. InboundA',
  `application_instance_number` int NOT NULL COMMENT 'further identifies multiple versions of the same instance',
  `timestmp` datetime NOT NULL COMMENT 'timestamp of last heartbeat',
  `host_name` varchar(255) NOT NULL COMMENT 'server name last heartbeat from',
  `is_busy` tinyint(1) DEFAULT NULL COMMENT 'whether the application is busy (depends on context what this means)',
  `max_heap_mb` int DEFAULT NULL COMMENT 'JVM max heap',
  `current_heap_mb` int DEFAULT NULL COMMENT 'JVM heap allocated',
  `server_memory_mb` int DEFAULT NULL COMMENT 'server physical memory',
  `server_cpu_usage_percent` int DEFAULT NULL COMMENT 'server total CPU load',
  `is_busy_detail` varchar(255) DEFAULT NULL COMMENT 'free-text desc of what it is busy doing',
  `dt_started` datetime DEFAULT NULL COMMENT 'when this app instance started',
  `dt_jar` datetime DEFAULT NULL COMMENT 'build date time of the jar on this server (may be later than start time)',
  PRIMARY KEY (`application_name`,`application_instance_name`,`application_instance_number`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `bulk_operation_audit`
--

DROP TABLE IF EXISTS `bulk_operation_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bulk_operation_audit` (
  `service_id` char(36) DEFAULT NULL,
  `operation_name` varchar(255) DEFAULT NULL,
  `status` int DEFAULT NULL,
  `started` datetime(3) DEFAULT NULL,
  `finished` datetime(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COMMENT='table to audit one-off bulk routines';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `exchange`
--

DROP TABLE IF EXISTS `exchange`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exchange` (
  `id` char(36) NOT NULL,
  `timestamp` datetime(3) DEFAULT NULL COMMENT 'precision 3 gives us ms-level, which is sufficient for accurate sorting',
  `headers` text,
  `service_id` char(36) DEFAULT NULL,
  `system_id` char(36) DEFAULT NULL,
  `body` mediumtext,
  PRIMARY KEY (`id`),
  KEY `ix_exchange_service_id` (`service_id`,`system_id`,`timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `exchange_batch`
--

DROP TABLE IF EXISTS `exchange_batch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exchange_batch` (
  `exchange_id` varchar(36) NOT NULL,
  `batch_id` varchar(36) NOT NULL,
  `inserted_at` datetime NOT NULL,
  `eds_patient_id` varchar(36) DEFAULT NULL,
  PRIMARY KEY (`exchange_id`,`batch_id`),
  KEY `ix_exchange_batch_batch_id` (`batch_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `exchange_event`
--

DROP TABLE IF EXISTS `exchange_event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exchange_event` (
  `id` varchar(36) NOT NULL,
  `exchange_id` varchar(36) NOT NULL,
  `timestamp` datetime(3) NOT NULL,
  `event_desc` mediumtext,
  PRIMARY KEY (`exchange_id`,`timestamp`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `exchange_general_error`
--

DROP TABLE IF EXISTS `exchange_general_error`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exchange_general_error` (
  `exchange_id` char(36) NOT NULL,
  `inserted_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `error_message` mediumtext,
  PRIMARY KEY (`exchange_id`,`inserted_at`),
  KEY `ix_exchange_general_error_inserted_at` (`inserted_at`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `exchange_protocol_error`
--

DROP TABLE IF EXISTS `exchange_protocol_error`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exchange_protocol_error` (
  `exchange_id` char(36) NOT NULL,
  `inserted_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`exchange_id`,`inserted_at`),
  KEY `ix_exchange_protocol_error_inserted_at` (`inserted_at`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `exchange_subscriber_send_audit`
--

DROP TABLE IF EXISTS `exchange_subscriber_send_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exchange_subscriber_send_audit` (
  `exchange_id` char(36) NOT NULL,
  `exchange_batch_id` char(36) NOT NULL,
  `subscriber_config_name` varchar(100) NOT NULL,
  `inserted_at` datetime(3) NOT NULL,
  `error_xml` mediumtext,
  `queued_message_id` char(36) DEFAULT NULL,
  PRIMARY KEY (`exchange_id`,`exchange_batch_id`,`subscriber_config_name`,`inserted_at`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `exchange_subscriber_transform_audit`
--

DROP TABLE IF EXISTS `exchange_subscriber_transform_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exchange_subscriber_transform_audit` (
  `exchange_id` varchar(36) NOT NULL,
  `exchange_batch_id` varchar(36) NOT NULL,
  `subscriber_config_name` varchar(100) NOT NULL,
  `started` datetime NOT NULL,
  `ended` datetime DEFAULT NULL,
  `error_xml` mediumtext,
  `number_resources_transformed` int DEFAULT NULL,
  `queued_message_id` varchar(36) DEFAULT NULL,
  PRIMARY KEY (`exchange_id`,`exchange_batch_id`,`subscriber_config_name`,`started`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `exchange_transform_audit`
--

DROP TABLE IF EXISTS `exchange_transform_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exchange_transform_audit` (
  `id` varchar(36) NOT NULL,
  `service_id` varchar(36) NOT NULL,
  `system_id` varchar(36) NOT NULL,
  `exchange_id` varchar(36) NOT NULL,
  `started` datetime DEFAULT NULL,
  `ended` datetime DEFAULT NULL,
  `error_xml` mediumtext,
  `resubmitted` tinyint(1) DEFAULT NULL,
  `deleted` datetime DEFAULT NULL,
  `number_batches_created` int DEFAULT NULL,
  PRIMARY KEY (`service_id`,`system_id`,`exchange_id`,`id`),
  KEY `ix_exchange_transform_audit_service_system_started` (`service_id`,`system_id`,`started`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `exchange_transform_error_state`
--

DROP TABLE IF EXISTS `exchange_transform_error_state`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exchange_transform_error_state` (
  `service_id` varchar(36) NOT NULL,
  `system_id` varchar(36) NOT NULL,
  `exchange_ids_in_error` text,
  PRIMARY KEY (`service_id`,`system_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `latest_data_in_subscriber`
--

DROP TABLE IF EXISTS `latest_data_in_subscriber`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `latest_data_in_subscriber` (
  `subscriber_config_name` varchar(255) NOT NULL COMMENT 'subscriber feed this relates to',
  `service_id` char(36) NOT NULL COMMENT 'service UUID this is for',
  `system_id` char(36) NOT NULL COMMENT 'system UUID this is for',
  `written_date` datetime DEFAULT NULL COMMENT 'timestamp the subscriber was written to',
  `exchange_id` char(36) DEFAULT NULL COMMENT 'exchange UUID of the last exchange sent',
  `extract_date` datetime NOT NULL COMMENT 'datetime the extract was generated by publisher',
  `extract_cutoff` datetime NOT NULL COMMENT 'datetime of the last data in the extract',
  PRIMARY KEY (`subscriber_config_name`,`service_id`,`system_id`),
  KEY `ix_service_id` (`service_id`,`system_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `latest_data_processed`
--

DROP TABLE IF EXISTS `latest_data_processed`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `latest_data_processed` (
  `service_id` char(36) NOT NULL COMMENT 'links to admin.service table',
  `system_id` char(36) NOT NULL COMMENT 'links to admin.item to give the publishing software',
  `processed_date` datetime NOT NULL COMMENT 'datetime the data was successfully transformed',
  `exchange_id` char(36) NOT NULL COMMENT 'links to audit.exchange table',
  `extract_date` datetime NOT NULL COMMENT 'datetime the extract was generated by publisher',
  `extract_cutoff` datetime NOT NULL COMMENT 'datetime of the last data in the extract',
  PRIMARY KEY (`service_id`,`system_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `latest_data_received`
--

DROP TABLE IF EXISTS `latest_data_received`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `latest_data_received` (
  `service_id` char(36) NOT NULL COMMENT 'links to admin.service table',
  `system_id` char(36) NOT NULL COMMENT 'links to admin.item to give the publishing software',
  `received_date` datetime NOT NULL COMMENT 'datetime the last data was received',
  `exchange_id` char(36) NOT NULL COMMENT 'links to audit.exchange table',
  `extract_date` datetime NOT NULL COMMENT 'datetime the extract was generated by publisher',
  `extract_cutoff` datetime NOT NULL COMMENT 'datetime of the last data in the extract',
  PRIMARY KEY (`service_id`,`system_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `latest_data_to_subscriber`
--

DROP TABLE IF EXISTS `latest_data_to_subscriber`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `latest_data_to_subscriber` (
  `subscriber_config_name` varchar(255) NOT NULL COMMENT 'subscriber feed this relates to',
  `service_id` char(36) NOT NULL COMMENT 'service UUID this is for',
  `system_id` char(36) NOT NULL COMMENT 'system UUID this is for',
  `sent_date` datetime DEFAULT NULL COMMENT 'timestamp the subscriber feed population was completed',
  `exchange_id` char(36) DEFAULT NULL COMMENT 'exchange UUID of the last exchange sent',
  `extract_date` datetime NOT NULL COMMENT 'datetime the extract was generated by publisher',
  `extract_cutoff` datetime NOT NULL COMMENT 'datetime of the last data in the extract',
  PRIMARY KEY (`subscriber_config_name`,`service_id`,`system_id`),
  KEY `ix_service_id` (`service_id`,`system_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `published_file`
--

DROP TABLE IF EXISTS `published_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `published_file` (
  `id` int NOT NULL AUTO_INCREMENT,
  `service_id` char(36) NOT NULL,
  `system_id` char(36) NOT NULL,
  `file_path` varchar(1000) DEFAULT NULL,
  `inserted_at` datetime NOT NULL,
  `published_file_type_id` int NOT NULL,
  `exchange_id` char(36) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ix_published_file_service_system_type_exchange_path` (`service_id`,`system_id`,`published_file_type_id`,`exchange_id`,`file_path`),
  KEY `ix_published_file_service_system_date` (`service_id`,`system_id`,`inserted_at`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `published_file_record`
--

DROP TABLE IF EXISTS `published_file_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `published_file_record` (
  `published_file_id` int NOT NULL,
  `record_number` int NOT NULL,
  `byte_start` bigint NOT NULL,
  `byte_length` int NOT NULL,
  PRIMARY KEY (`published_file_id`,`record_number`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `published_file_type`
--

DROP TABLE IF EXISTS `published_file_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `published_file_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `file_type` varchar(255) NOT NULL,
  `variable_column_delimiter` char(1) DEFAULT NULL,
  `variable_column_quote` char(1) DEFAULT NULL,
  `variable_column_escape` char(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ix_published_file_type_description` (`file_type`,`variable_column_delimiter`,`variable_column_quote`,`variable_column_escape`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `published_file_type_column`
--

DROP TABLE IF EXISTS `published_file_type_column`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `published_file_type_column` (
  `published_file_type_id` int NOT NULL,
  `column_index` smallint unsigned NOT NULL,
  `column_name` varchar(255) NOT NULL,
  `fixed_column_start` int DEFAULT NULL,
  `fixed_column_length` int DEFAULT NULL,
  PRIMARY KEY (`published_file_type_id`,`column_index`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `queued_message`
--

DROP TABLE IF EXISTS `queued_message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `queued_message` (
  `id` varchar(36) NOT NULL,
  `message_body` longtext NOT NULL,
  `timestamp` datetime NOT NULL,
  `queued_message_type_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ix_queued_message_timestamp` (`timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `queued_message_type`
--

DROP TABLE IF EXISTS `queued_message_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `queued_message_type` (
  `id` int NOT NULL,
  `description` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `scheduled_task_audit_history`
--

DROP TABLE IF EXISTS `scheduled_task_audit_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `scheduled_task_audit_history` (
  `application_name` varchar(255) NOT NULL COMMENT 'top-level name of the app e.g. QueryTool',
  `task_name` varchar(255) NOT NULL COMMENT 'identifies the instance of the app e.g. EmisMissingCodesReport',
  `timestmp` datetime NOT NULL COMMENT 'timestamp of last audit',
  `host_name` varchar(255) NOT NULL COMMENT 'server name last run on',
  `success` tinyint(1) NOT NULL COMMENT 'whether it ran OK or not',
  `error_message` text COMMENT 'if not successful, used to store error details',
  `task_parameters` text COMMENT 'additional paramters used to launch the scheduled task',
  PRIMARY KEY (`application_name`,`task_name`,`timestmp`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `scheduled_task_audit_latest`
--

DROP TABLE IF EXISTS `scheduled_task_audit_latest`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `scheduled_task_audit_latest` (
  `application_name` varchar(255) NOT NULL COMMENT 'top-level name of the app e.g. QueryTool',
  `task_name` varchar(255) NOT NULL COMMENT 'identifies the instance of the app e.g. EmisMissingCodesReport',
  `timestmp` datetime NOT NULL COMMENT 'timestamp of last audit',
  `host_name` varchar(255) NOT NULL COMMENT 'server name last run on',
  `success` tinyint(1) NOT NULL COMMENT 'whether it ran OK or not',
  `error_message` text COMMENT 'if not successful, used to store error details',
  `task_parameters` text COMMENT 'additional paramters used to launch the scheduled task',
  PRIMARY KEY (`application_name`,`task_name`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `service_publisher_audit`
--

DROP TABLE IF EXISTS `service_publisher_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_publisher_audit` (
  `service_id` char(36) NOT NULL COMMENT 'the service affected',
  `dt_changed` datetime(3) NOT NULL COMMENT 'when the change was detected',
  `has_dpa` tinyint(1) NOT NULL COMMENT 'whether DDS has a DPA for this service',
  PRIMARY KEY (`service_id`,`dt_changed`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='records a history of the DPA state changing and when it changed';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `service_subscriber_audit`
--

DROP TABLE IF EXISTS `service_subscriber_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_subscriber_audit` (
  `service_id` char(36) NOT NULL COMMENT 'the service affected',
  `dt_changed` datetime(3) NOT NULL COMMENT 'when the change was detected',
  `subscriber_config_names` varchar(4096) NOT NULL COMMENT 'list of subscriber config names, pipe delimited',
  PRIMARY KEY (`service_id`,`dt_changed`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='records a history of the subscribers of a service and when it changed';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `simple_property`
--

DROP TABLE IF EXISTS `simple_property`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `simple_property` (
  `application_name` varchar(255) NOT NULL COMMENT 'top-level name of the app e.g. QueueReader',
  `application_instance_name` varchar(255) NOT NULL COMMENT 'identifies the instance of the app e.g. InboundA',
  `property_name` varchar(255) NOT NULL COMMENT 'arbitrary name of the property being stored',
  `property_value` text NOT NULL COMMENT 'arbitrary value being stored',
  PRIMARY KEY (`application_name`,`application_instance_name`,`property_name`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `subscriber_api_audit`
--

DROP TABLE IF EXISTS `subscriber_api_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subscriber_api_audit` (
  `timestmp` datetime(3) NOT NULL,
  `user_uuid` char(36) DEFAULT NULL COMMENT 'keycloak user UUID of the requester',
  `remote_address` varchar(50) DEFAULT NULL COMMENT 'IP address of the requester',
  `request_path` varchar(1024) DEFAULT NULL COMMENT 'the URL of the requested service, including parameters',
  `request_headers` varchar(1024) DEFAULT NULL COMMENT 'any non-keycloak headers in the request',
  `response_code` int DEFAULT NULL COMMENT 'HTTP response code we sent back',
  `response_body` mediumtext COMMENT 'response sent back',
  `duration_ms` bigint DEFAULT NULL COMMENT 'how long the call took',
  KEY `ix` (`user_uuid`,`timestmp`),
  KEY `ix2` (`timestmp`),
  KEY `ix_timestmp_requestpath` (`timestmp`,`request_path`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `transform_warning`
--

DROP TABLE IF EXISTS `transform_warning`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transform_warning` (
  `id` int NOT NULL AUTO_INCREMENT,
  `service_id` char(36) DEFAULT NULL,
  `system_id` char(36) DEFAULT NULL,
  `exchange_id` char(36) DEFAULT NULL,
  `source_file_record_id` mediumtext COMMENT 'field no longer used',
  `inserted_at` datetime DEFAULT NULL,
  `transform_warning_type_id` int DEFAULT NULL,
  `param_1` mediumtext,
  `param_2` mediumtext,
  `param_3` mediumtext,
  `param_4` mediumtext,
  `published_file_id` int DEFAULT NULL,
  `record_number` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ix_transform_warning_type` (`transform_warning_type_id`),
  KEY `ix_transform_warning_exchange` (`exchange_id`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `transform_warning_type`
--

DROP TABLE IF EXISTS `transform_warning_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transform_warning_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `warning` varchar(255) DEFAULT NULL,
  `last_used_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uix_transform_warning_type` (`warning`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user_event`
--

DROP TABLE IF EXISTS `user_event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_event` (
  `id` varchar(36) NOT NULL,
  `user_id` varchar(36) NOT NULL,
  `organisation_id` varchar(36) NOT NULL,
  `module` varchar(50) NOT NULL,
  `sub_module` varchar(50) DEFAULT NULL,
  `action` varchar(250) DEFAULT NULL,
  `timestamp` datetime NOT NULL,
  `data` longtext,
  PRIMARY KEY (`user_id`,`module`,`timestamp` DESC,`organisation_id`,`id`),
  KEY `ix_user_event_module_user_timestamp` (`module`,`user_id`,`timestamp`),
  KEY `ix_user_event_module_user_organisation_timestamp` (`module`,`user_id`,`organisation_id`,`timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping events for database 'audit'
--

--
-- Dumping routines for database 'audit'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-30 14:13:10
