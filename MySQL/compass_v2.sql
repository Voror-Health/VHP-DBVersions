CREATE DATABASE  IF NOT EXISTS `demo_compass` /*!40100 DEFAULT CHARACTER SET latin1 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `demo_compass`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 10.0.200.243    Database: demo_compass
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
-- Table structure for table `allergy_intolerance`
--

DROP TABLE IF EXISTS `allergy_intolerance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `allergy_intolerance` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the allergy',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `patient_id` bigint NOT NULL COMMENT 'The organisations record for this personâ€™s registration. Patients may have multiple records across clinical systems and may have registered at an organisation multiple times',
  `person_id` bigint NOT NULL COMMENT 'Unique individual across all organisations',
  `encounter_id` bigint DEFAULT NULL COMMENT 'Reference to the encounter this allergy was record in',
  `practitioner_id` bigint DEFAULT NULL COMMENT 'The clinician the activity is recorded against',
  `clinical_effective_date` date DEFAULT NULL COMMENT 'The date the clinical code is recorded for',
  `date_precision_concept_id` int DEFAULT NULL COMMENT 'Identifies the precision of the clinical effectiveness date to either year (1) month (2) day (5) minute (12) second (13) millisecond (14)',
  `is_review` tinyint(1) NOT NULL COMMENT 'Is this instance of the code a review of a previous encounter',
  `core_concept_id` int DEFAULT NULL COMMENT 'Reference to the clinical coding of the allergy',
  `non_core_concept_id` int DEFAULT NULL COMMENT 'Reference to the clinical coding of the allergy',
  `age_at_event` decimal(5,2) DEFAULT NULL COMMENT 'The age the patient was at the time of this event',
  `date_recorded` datetime DEFAULT NULL COMMENT 'The date the allergy was recorded',
  PRIMARY KEY (`organization_id`,`person_id`,`id`),
  UNIQUE KEY `allergy_intolerance_id` (`id`),
  KEY `allergy_intolerance_patient_id` (`patient_id`),
  KEY `allergy_intolerance_core_concept_id` (`core_concept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_allergy_intolerance_insert` AFTER INSERT ON `allergy_intolerance` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        4, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_allergy_intolerance_update` AFTER UPDATE ON `allergy_intolerance` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        4, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_allergy_intolerance_delete` AFTER DELETE ON `allergy_intolerance` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        4, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `appointment`
--

DROP TABLE IF EXISTS `appointment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointment` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the appointment',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `patient_id` bigint NOT NULL COMMENT 'The organisations record for this personâ€™s registration. Patients may have multiple records across clinical systems and may have registered at an organisation multiple times',
  `person_id` bigint NOT NULL COMMENT 'Unique individual across all organisations',
  `practitioner_id` bigint DEFAULT NULL COMMENT 'The clinician the activity is recorded against',
  `schedule_id` bigint DEFAULT NULL COMMENT 'The schedule the patient was put on to book multiple appointments. ID unique to the applied schedule',
  `start_date` datetime DEFAULT NULL COMMENT 'The start date of the appointment',
  `planned_duration` int DEFAULT NULL COMMENT 'The time allocated for the appointment, not necessarily the actual duration always in minutes',
  `actual_duration` int DEFAULT NULL COMMENT 'Time between sent in and left always in minutes',
  `appointment_status_concept_id` int DEFAULT NULL COMMENT 'The status of the appointment e.g. arrived/sent in/left/DNA',
  `patient_wait` int DEFAULT NULL COMMENT 'How long the patient waited from being marked as arrived to being sent in',
  `patient_delay` int DEFAULT NULL COMMENT 'How long the patient was delayed for',
  `date_time_sent_in` datetime DEFAULT NULL COMMENT 'Date and time the patient was sent into the practitioner',
  `date_time_left` datetime DEFAULT NULL COMMENT 'Date and time the patient left the practitioner',
  `source_id` varchar(36) DEFAULT NULL COMMENT 'Unique reference to the source of the appointment',
  `cancelled_date` datetime DEFAULT NULL COMMENT 'The date the appointment was cancelled',
  PRIMARY KEY (`organization_id`,`person_id`,`id`),
  UNIQUE KEY `appointment_id` (`id`),
  KEY `appointment_patient_id` (`patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_appointment_insert` AFTER INSERT ON `appointment` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        18, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_appointment_update` AFTER UPDATE ON `appointment` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        18, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_appointment_delete` AFTER DELETE ON `appointment` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        18, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `appointment_additional`
--

DROP TABLE IF EXISTS `appointment_additional`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointment_additional` (
  `id` bigint NOT NULL COMMENT 'same as the id column on the patient table ',
  `property_id` int NOT NULL COMMENT 'IM reference (e.g. appointment type)',
  `value_id` int DEFAULT NULL COMMENT 'IM reference (e.g. Appointment Type)',
  `json_value` json DEFAULT NULL COMMENT 'where there is no mapped value_id, just raw JSON',
  `text_value` varchar(255) DEFAULT NULL COMMENT 'where there is no mapped value_id or raw JSON, just a basic text value (i.e. GP Practitioner number)',
  PRIMARY KEY (`id`,`property_id`),
  KEY `appointment_additional_value_id` (`value_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_appointment_additional_insert` AFTER INSERT ON `appointment_additional` FOR EACH ROW BEGIN
        INSERT INTO event_log (dt_change,
                               change_type,
                               table_id,
                               record_id)
        VALUES (now(3), 
                0, 
                39, 
                NEW.id);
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_appointment_additional_update` AFTER UPDATE ON `appointment_additional` FOR EACH ROW BEGIN
            INSERT INTO event_log (dt_change,
                                   change_type,
                                   table_id,
                                   record_id)
            VALUES (now(3), 
                    1, 
                    39, 
                    NEW.id);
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_appointment_additional_delete` AFTER DELETE ON `appointment_additional` FOR EACH ROW BEGIN
                INSERT INTO event_log (dt_change,
                                       change_type,
                                       table_id,
                                       record_id)
                VALUES (now(3), 
                        2, 
                        39, 
                        OLD.id);
                END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `code_category`
--

DROP TABLE IF EXISTS `code_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `code_category` (
  `id` int NOT NULL COMMENT 'unique Id for the category',
  `description` varchar(255) DEFAULT NULL COMMENT 'description of the category',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `code_category_values`
--

DROP TABLE IF EXISTS `code_category_values`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `code_category_values` (
  `code_category_id` int NOT NULL COMMENT 'unique Id for the category',
  `concept_dbid` bigint NOT NULL COMMENT 'Concept DBID that belongs in this category',
  PRIMARY KEY (`code_category_id`,`concept_dbid`),
  KEY `ix_code_category_value_concept_dbid` (`concept_dbid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `code_category_values_removed_imms`
--

DROP TABLE IF EXISTS `code_category_values_removed_imms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `code_category_values_removed_imms` (
  `code_category_id` int NOT NULL COMMENT 'unique Id for the category',
  `concept_dbid` bigint NOT NULL COMMENT 'Concept DBID that belongs in this category'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `concept`
--

DROP TABLE IF EXISTS `concept`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `concept` (
  `dbid` int NOT NULL AUTO_INCREMENT COMMENT 'Unique concept int DB identifier',
  `document` int NOT NULL COMMENT 'Document this concept originated from',
  `id` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT 'Unique human-readable concept id',
  `draft` tinyint(1) NOT NULL DEFAULT '0',
  `name` varchar(255) DEFAULT NULL,
  `description` varchar(400) DEFAULT NULL,
  `scheme` bigint DEFAULT NULL,
  `code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
  `use_count` bigint NOT NULL DEFAULT '0',
  `updated` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`dbid`),
  UNIQUE KEY `concept_id_uq` (`id`),
  UNIQUE KEY `concept_scheme_code_idx` (`scheme`,`code`),
  KEY `concept_draft` (`draft`)
) ENGINE=InnoDB AUTO_INCREMENT=3446012 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `concept_map`
--

DROP TABLE IF EXISTS `concept_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `concept_map` (
  `legacy` int NOT NULL,
  `core` int NOT NULL,
  `updated` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `id` int NOT NULL AUTO_INCREMENT,
  `deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `concept_map_uq` (`legacy`,`deleted`,`updated`)
) ENGINE=InnoDB AUTO_INCREMENT=1532421 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `consultation_types`
--

DROP TABLE IF EXISTS `consultation_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `consultation_types` (
  `original_code` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `original_term` varchar(500) DEFAULT NULL,
  `encounter_type` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`original_code`),
  KEY `original_code` (`original_code`),
  KEY `encounter_type` (`encounter_type`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `database_version`
--

DROP TABLE IF EXISTS `database_version`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `database_version` (
  `version` varchar(255) NOT NULL COMMENT 'version of the database',
  `valid_from` date NOT NULL COMMENT 'date that the version was updated',
  `valid_to` date DEFAULT NULL COMMENT 'date that the version was made outdated',
  `wiki_page` varchar(255) DEFAULT NULL COMMENT 'the wiki page where this database structure is found',
  PRIMARY KEY (`valid_from`),
  UNIQUE KEY `valid_to_uq` (`valid_to`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `diagnostic_order`
--

DROP TABLE IF EXISTS `diagnostic_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `diagnostic_order` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the diagnostic order',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `patient_id` bigint NOT NULL COMMENT 'The organisations record for this personâ€™s registration. Patients may have multiple records across clinical systems and may have registered at an organisation multiple times',
  `person_id` bigint NOT NULL COMMENT 'Unique individual across all organisations',
  `encounter_id` bigint DEFAULT NULL COMMENT 'Reference to the encounter the observation was recorded at',
  `practitioner_id` bigint DEFAULT NULL COMMENT 'The clinician the activity is recorded against',
  `clinical_effective_date` datetime DEFAULT NULL COMMENT 'The date the diagnostic order was identified by a clinician',
  `date_precision_concept_id` int DEFAULT NULL COMMENT 'Identifies the precision of the clinical effectiveness date to either year (1) month (2) day (5) minute (12) second (13) millisecond (14)',
  `result_value` double DEFAULT NULL COMMENT 'The value of the result of the observation',
  `result_value_units` varchar(50) DEFAULT NULL COMMENT 'The units of the result of the observation',
  `result_date` date DEFAULT NULL COMMENT 'The date of the result',
  `result_text` text COMMENT 'Any text associated with the result',
  `result_concept_id` int DEFAULT NULL COMMENT 'Reference to the clinical coding of the result',
  `is_problem` tinyint(1) NOT NULL COMMENT 'Whether the observation is marked as a problem',
  `is_review` tinyint(1) NOT NULL COMMENT 'Whether the observation is a review of an existing problem',
  `problem_end_date` date DEFAULT NULL COMMENT 'The end date of the problem',
  `parent_observation_id` bigint DEFAULT NULL COMMENT 'Reference to the parent observation in a complex observation eg systolic and diastolic blood pressures will have a parent observation of Blood pressure',
  `core_concept_id` int DEFAULT NULL COMMENT 'Reference to the clinical coding of the observation',
  `non_core_concept_id` int DEFAULT NULL COMMENT 'Reference to the clinical coding of the observation',
  `age_at_event` decimal(5,2) DEFAULT NULL COMMENT 'The age of the patient at the time of the observation',
  `episodicity_concept_id` int DEFAULT NULL COMMENT 'Reference to the episodicity of the problem eg First, review, flare',
  `is_primary` tinyint(1) DEFAULT NULL COMMENT 'Whether the diagnostic order is a primary order',
  `date_recorded` datetime DEFAULT NULL,
  PRIMARY KEY (`organization_id`,`person_id`,`id`),
  UNIQUE KEY `diagnostic_order_id` (`id`),
  KEY `diagnostic_order_patient_id` (`patient_id`),
  KEY `diagnostic_order_core_concept_id` (`core_concept_id`),
  KEY `diagnostic_order_core_concept_id_is_problem` (`core_concept_id`,`is_problem`),
  KEY `diagnostic_order_core_concept_id_result_value` (`core_concept_id`,`result_value`),
  KEY `diagnostic_order_non_core_concept_id` (`non_core_concept_id`),
  KEY `ix_diagnostic_order_organization_id` (`organization_id`),
  KEY `ix_diagnostic_order_clinical_effective_date` (`clinical_effective_date`),
  KEY `ix_diagnostic_order_person_id` (`person_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_diagnostic_order_insert` AFTER INSERT ON `diagnostic_order` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        21, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_diagnostic_order_update` AFTER UPDATE ON `diagnostic_order` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        21, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_diagnostic_order_delete` AFTER DELETE ON `diagnostic_order` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        21, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `encounter`
--

DROP TABLE IF EXISTS `encounter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `encounter` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the encounter',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `patient_id` bigint NOT NULL COMMENT 'The organisations record for this personâ€™s registration. Patients may have multiple records across clinical systems and may have registered at an organisation multiple times',
  `person_id` bigint NOT NULL COMMENT 'Unique individual across all organisations',
  `practitioner_id` bigint DEFAULT NULL COMMENT 'The clinician the activity is recorded against',
  `appointment_id` bigint DEFAULT NULL COMMENT 'Reference to the appointment this encounter took part on',
  `clinical_effective_date` datetime DEFAULT NULL COMMENT 'The date the clinical code is recorded for',
  `date_precision_concept_id` int DEFAULT NULL COMMENT 'Reference to the precision of the date of the encounter',
  `episode_of_care_id` bigint DEFAULT NULL COMMENT 'Is this instance of the code a review of a previous encounter',
  `service_provider_organization_id` bigint DEFAULT NULL COMMENT 'Reference to the service provider organisation',
  `core_concept_id` int DEFAULT NULL COMMENT 'Reference to the type of encounter',
  `non_core_concept_id` int DEFAULT NULL COMMENT 'Reference to the type of encounter',
  `age_at_event` decimal(5,2) DEFAULT NULL COMMENT 'The age the patient was when this encounter took place',
  `type` text COMMENT 'Unused',
  `sub_type` text COMMENT 'Unused',
  `admission_method` varchar(40) DEFAULT NULL COMMENT 'The admission method of the encounter',
  `end_date` datetime DEFAULT NULL COMMENT 'The end date of the encounter',
  `institution_location_id` text COMMENT 'Reference to the institution the encounter took place at',
  `date_recorded` datetime DEFAULT NULL COMMENT 'The date the encounter was recorded',
  PRIMARY KEY (`organization_id`,`person_id`,`id`),
  UNIQUE KEY `encounter_id` (`id`),
  KEY `encounter_patient_id` (`patient_id`),
  KEY `fki_encounter_appointment_id` (`appointment_id`),
  KEY `fki_encounter_patient_id_organization_id` (`patient_id`,`organization_id`),
  KEY `encounter_core_concept_id_clinical_effective_date` (`core_concept_id`,`clinical_effective_date`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_encounter_insert` AFTER INSERT ON `encounter` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        5, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_encounter_update` AFTER UPDATE ON `encounter` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        5, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_encounter_delete` AFTER DELETE ON `encounter` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        5, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `encounter_additional`
--

DROP TABLE IF EXISTS `encounter_additional`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `encounter_additional` (
  `id` bigint NOT NULL COMMENT 'same as the id column on the encounter table',
  `property_id` int NOT NULL COMMENT 'IM concept id reference (i.e. Admission method)',
  `value_id` int DEFAULT NULL COMMENT 'IM concept id reference (i.e. Emergency admission)',
  `json_value` json DEFAULT NULL COMMENT 'where there is no mapped value_id, just raw JSON (i.e. birth delivery details)',
  `text_value` varchar(255) DEFAULT NULL COMMENT 'where there is no mapped value_id, or raw JSON, just a basic text value (i.e. FIN number)',
  PRIMARY KEY (`id`,`property_id`),
  KEY `encounter_additional_value_id` (`value_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_encounter_additional_insert` AFTER INSERT ON `encounter_additional` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        26, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_encounter_additional_update` AFTER UPDATE ON `encounter_additional` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        26, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_encounter_additional_delete` AFTER DELETE ON `encounter_additional` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        26, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `encounter_event`
--

DROP TABLE IF EXISTS `encounter_event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `encounter_event` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the encounter event',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `patient_id` bigint NOT NULL COMMENT 'The patient this event belongs to',
  `person_id` bigint NOT NULL COMMENT 'The person this event belongs to',
  `encounter_id` bigint NOT NULL COMMENT 'Reference to the parent encounter record',
  `practitioner_id` bigint DEFAULT NULL COMMENT 'The clinician the activity is recorded against',
  `appointment_id` bigint DEFAULT NULL COMMENT 'Reference to the appointment this encounter took part on',
  `clinical_effective_date` datetime DEFAULT NULL COMMENT 'The date the encounter took place',
  `date_precision_concept_id` int DEFAULT NULL COMMENT 'Reference to the precision of the date of the encounter',
  `episode_of_care_id` bigint DEFAULT NULL COMMENT 'Reference to the episode of care this encounter belongs to',
  `service_provider_organization_id` bigint DEFAULT NULL COMMENT 'Reference to the service provider organisation',
  `core_concept_id` int DEFAULT NULL COMMENT 'Reference to the type of encounter',
  `non_core_concept_id` int DEFAULT NULL COMMENT 'Reference to the type of encounter',
  `age_at_event` decimal(5,2) DEFAULT NULL COMMENT 'The age of the patient at the time of the encounter',
  `type` text COMMENT 'Unused',
  `sub_type` text COMMENT 'Unused',
  `admission_method` varchar(40) DEFAULT NULL COMMENT 'The admission method of the encounter',
  `end_date` datetime DEFAULT NULL COMMENT 'The end date of the encounter',
  `institution_location_id` bigint DEFAULT NULL COMMENT 'Reference to the institution the encounter took place at',
  `date_recorded` datetime DEFAULT NULL COMMENT 'The date the encounter was recorded',
  `finished` tinyint(1) DEFAULT NULL COMMENT 'Whether the encounter is finished',
  PRIMARY KEY (`organization_id`,`person_id`,`id`),
  UNIQUE KEY `encounter_event_id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_encounter_event_insert` AFTER INSERT ON `encounter_event` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        25, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_encounter_event_update` AFTER UPDATE ON `encounter_event` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        25, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_encounter_event_delete` AFTER DELETE ON `encounter_event` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        25, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `episode_of_care`
--

DROP TABLE IF EXISTS `episode_of_care`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `episode_of_care` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the episode of care',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `patient_id` bigint NOT NULL COMMENT 'The organisations record for this personâ€™s registration. Patients may have multiple records across clinical systems and may have registered at an organisation multiple times',
  `person_id` bigint NOT NULL COMMENT 'Unique individual across all organisations',
  `registration_type_concept_id` int DEFAULT NULL COMMENT 'Reference to the registration type of the patient',
  `registration_status_concept_id` int DEFAULT NULL COMMENT 'Reference to the registration status of the patient',
  `date_registered` date DEFAULT NULL COMMENT 'The date the registration was startedÂ  for this episode of care',
  `date_registered_end` date DEFAULT NULL COMMENT 'The date the registration was endedÂ  for this episode of care',
  `usual_gp_practitioner_id` bigint DEFAULT NULL COMMENT 'Reference to the usual GP for this episode of care',
  PRIMARY KEY (`organization_id`,`person_id`,`id`),
  UNIQUE KEY `episode_of_care_id` (`id`),
  KEY `episode_of_care_patient_id` (`patient_id`),
  KEY `episode_of_care_registration_type_concept_id` (`registration_type_concept_id`),
  KEY `episode_of_care_date_registered` (`date_registered`),
  KEY `episode_of_care_date_registered_end` (`date_registered_end`),
  KEY `episode_of_care_person_id` (`person_id`),
  KEY `episode_of_care_organization_id` (`organization_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_episode_of_care_insert` AFTER INSERT ON `episode_of_care` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        6, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_episode_of_care_update` AFTER UPDATE ON `episode_of_care` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        6, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_episode_of_care_delete` AFTER DELETE ON `episode_of_care` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        6, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `event_log`
--

DROP TABLE IF EXISTS `event_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_log` (
  `dt_change` datetime(3) NOT NULL COMMENT 'date time the change was made to this DB',
  `change_type` tinyint NOT NULL COMMENT 'type of transaction 0=insert, 1=update, 2=delete',
  `table_id` tinyint NOT NULL COMMENT 'identifier of the table changed',
  `record_id` bigint NOT NULL COMMENT 'id of the record changed'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `flag`
--

DROP TABLE IF EXISTS `flag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flag` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the flag',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `patient_id` bigint NOT NULL COMMENT 'The organisations record for this personâ€™s registration. Patients may have multiple records across clinical systems and may have registered at an organisation multiple times',
  `person_id` bigint NOT NULL COMMENT 'Unique individual across all organisations',
  `effective_date` datetime DEFAULT NULL COMMENT 'The date the flag was entered onto the patients record',
  `date_precision_concept_id` int DEFAULT NULL COMMENT 'Identifies the precision of the clinical effectiveness date to either year (1) month (2) day (5) minute (12) second (13) millisecond (14)',
  `is_active` tinyint(1) NOT NULL COMMENT 'Whether the flag is active or not',
  `flag_text` text COMMENT 'This is a warning set by the publisher regarding he patient',
  PRIMARY KEY (`organization_id`,`person_id`,`id`),
  UNIQUE KEY `flag_id` (`id`),
  KEY `flag_patient_id` (`patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_flag_insert` AFTER INSERT ON `flag` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        7, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_flag_update` AFTER UPDATE ON `flag` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        7, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_flag_delete` AFTER DELETE ON `flag` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        7, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `frailty_codes`
--

DROP TABLE IF EXISTS `frailty_codes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `frailty_codes` (
  `concept_id` int NOT NULL DEFAULT '0' COMMENT 'Unique concept int DB identifier',
  `snomed_code` varchar(40) CHARACTER SET latin1 COLLATE latin1_bin DEFAULT NULL,
  `min_value` double DEFAULT NULL,
  `max_value` double DEFAULT NULL,
  `frailty_result` varchar(10) CHARACTER SET latin1 COLLATE latin1_bin DEFAULT NULL,
  KEY `ix` (`concept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `location`
--

DROP TABLE IF EXISTS `location`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `location` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the location',
  `name` varchar(255) DEFAULT NULL COMMENT 'The name of a location set by the publisher. E.g. ward, clinic, domiciliary',
  `type_code` varchar(50) DEFAULT NULL COMMENT 'The type of location',
  `type_desc` varchar(255) DEFAULT NULL COMMENT 'Textual description of the type of location eg GP Practice',
  `postcode` varchar(10) DEFAULT NULL COMMENT 'The postcode of the location',
  `managing_organization_id` bigint DEFAULT NULL COMMENT 'Reference to the managing organisation of the location',
  PRIMARY KEY (`id`),
  UNIQUE KEY `location_id` (`id`),
  KEY `fk_location_managing_organisation_id` (`managing_organization_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_location_insert` AFTER INSERT ON `location` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        8, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_location_update` AFTER UPDATE ON `location` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        8, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_location_delete` AFTER DELETE ON `location` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        8, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `medication_order`
--

DROP TABLE IF EXISTS `medication_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medication_order` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the medication order',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `patient_id` bigint NOT NULL COMMENT 'The organisations record for this personâ€™s registration. Patients may have multiple records across clinical systems and may have registered at an organisation multiple times',
  `person_id` bigint NOT NULL COMMENT 'Unique individual across all organisations',
  `encounter_id` bigint DEFAULT NULL COMMENT 'Reference to the encounter the medication order was issued in',
  `practitioner_id` bigint DEFAULT NULL COMMENT 'The clinician the activity is recorded against',
  `clinical_effective_date` datetime DEFAULT NULL COMMENT 'The date the medication order was issued',
  `date_precision_concept_id` int DEFAULT NULL COMMENT 'Identifies the precision of the clinical effectiveness date to either year (1) month (2) day (5) minute (12) second (13) millisecond (14)',
  `dose` varchar(1000) DEFAULT NULL COMMENT 'Textual description of the dose',
  `quantity_value` double DEFAULT NULL COMMENT 'The value of the medication that was prescribed eg 50',
  `quantity_unit` varchar(255) DEFAULT NULL COMMENT 'The unit of the medication that was prescribed eg tablets',
  `duration_days` int DEFAULT NULL COMMENT 'How many days the medication is prescribed for',
  `estimated_cost` double DEFAULT NULL COMMENT 'The estimated cost of the medication',
  `medication_statement_id` bigint DEFAULT NULL COMMENT 'Reference to the medication statement.Â  A medication statement can have many medication orders',
  `core_concept_id` int DEFAULT NULL COMMENT 'Reference to the clinical coding of the medication',
  `non_core_concept_id` int DEFAULT NULL COMMENT 'Reference to the clinical coding of the medication',
  `bnf_reference` varchar(6) DEFAULT NULL COMMENT 'A reference to the drug in the BNF dictionary',
  `age_at_event` decimal(5,2) DEFAULT NULL COMMENT 'The age the patient was at the time of this event',
  `issue_method` text COMMENT 'The issue method of the medication eg hand written',
  `date_recorded` datetime DEFAULT NULL,
  PRIMARY KEY (`organization_id`,`person_id`,`id`),
  UNIQUE KEY `medication_order_id` (`id`),
  KEY `medication_order_patient_id` (`patient_id`),
  KEY `medication_order_core_concept_id` (`core_concept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_medication_order_insert` AFTER INSERT ON `medication_order` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        9, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_medication_order_update` AFTER UPDATE ON `medication_order` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        9, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_medication_order_delete` AFTER DELETE ON `medication_order` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        9, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `medication_statement`
--

DROP TABLE IF EXISTS `medication_statement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medication_statement` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the medication',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `patient_id` bigint NOT NULL COMMENT 'The organisations record for this personâ€™s registration. Patients may have multiple records across clinical systems and may have registered at an organisation multiple times',
  `person_id` bigint NOT NULL COMMENT 'Unique individual across all organisations',
  `encounter_id` bigint DEFAULT NULL COMMENT 'Reference to the encounter this medication was recorded in',
  `practitioner_id` bigint DEFAULT NULL COMMENT 'The clinician the activity is recorded against',
  `clinical_effective_date` datetime DEFAULT NULL COMMENT 'The date the medication was clinical relevant',
  `date_precision_concept_id` int DEFAULT NULL COMMENT 'Identifies the precision of the clinical effectiveness date to either year (1) month (2) day (5) minute (12) second (13) millisecond (14)',
  `cancellation_date` date DEFAULT NULL COMMENT 'The date the medication was cancelled',
  `dose` varchar(1000) DEFAULT NULL COMMENT 'Texual description of the dose of the medication',
  `quantity_value` double DEFAULT NULL COMMENT 'The value of the medication that was prescribed eg 50',
  `quantity_unit` varchar(255) DEFAULT NULL COMMENT 'The unit of the medication that was prescribed eg tablets',
  `authorisation_type_concept_id` int DEFAULT NULL COMMENT 'Reference to the authorisation type',
  `core_concept_id` int DEFAULT NULL COMMENT 'Reference to the clinical coding of the medication',
  `non_core_concept_id` int DEFAULT NULL COMMENT 'Reference to the clinical coding of the medication',
  `bnf_reference` varchar(6) DEFAULT NULL COMMENT 'A reference to the drug in the BNF dictionary',
  `age_at_event` decimal(5,2) DEFAULT NULL COMMENT 'The age the patient was at the time of this event',
  `issue_method` text COMMENT 'The issue method of the medication eg hand written',
  `date_recorded` datetime DEFAULT NULL,
  PRIMARY KEY (`organization_id`,`person_id`,`id`),
  UNIQUE KEY `medication_statement_id` (`id`),
  KEY `medication_statement_patient_id` (`patient_id`),
  KEY `medication_statement_dmd_id` (`core_concept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_medication_statement_insert` AFTER INSERT ON `medication_statement` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        10, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_medication_statement_update` AFTER UPDATE ON `medication_statement` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        10, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_medication_statement_delete` AFTER DELETE ON `medication_statement` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        10, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `observation`
--

DROP TABLE IF EXISTS `observation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `observation` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the observation',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `patient_id` bigint NOT NULL COMMENT 'The organisations record for this personâ€™s registration. Patients may have multiple records across clinical systems and may have registered at an organisation multiple times',
  `person_id` bigint NOT NULL COMMENT 'Unique individual across all organisations',
  `encounter_id` bigint DEFAULT NULL COMMENT 'Reference to the encounter the observation was recorded at',
  `practitioner_id` bigint DEFAULT NULL COMMENT 'The clinician the activity is recorded against',
  `clinical_effective_date` datetime DEFAULT NULL COMMENT 'The date the observation was identified by a clinician',
  `date_precision_concept_id` int DEFAULT NULL COMMENT 'Identifies the precision of the clinical effectiveness date to either year (1) month (2) day (5) minute (12) second (13) millisecond (14)',
  `result_value` double DEFAULT NULL COMMENT 'The value of the result of the observation',
  `result_value_units` varchar(50) DEFAULT NULL COMMENT 'The units of the result of the observation',
  `result_date` date DEFAULT NULL COMMENT 'The date of the result',
  `result_text` text COMMENT 'Any text associated with the result',
  `result_concept_id` int DEFAULT NULL COMMENT 'Reference to the clinical coding of the result',
  `is_problem` tinyint(1) NOT NULL COMMENT 'Whether the observation is marked as a problem',
  `is_review` tinyint(1) NOT NULL COMMENT 'Whether the observation is a review of an existing problem',
  `problem_end_date` date DEFAULT NULL COMMENT 'The end date of the problem',
  `parent_observation_id` bigint DEFAULT NULL COMMENT 'Reference to the parent observation in a complex observation eg systolic and diastolic blood pressures will have a parent observation of Blood pressure',
  `core_concept_id` int DEFAULT NULL COMMENT 'Reference to the clinical coding of the observation',
  `non_core_concept_id` int DEFAULT NULL COMMENT 'Reference to the clinical coding of the observation',
  `age_at_event` decimal(5,2) DEFAULT NULL COMMENT 'The age of the patient at the time of the observation',
  `episodicity_concept_id` int DEFAULT NULL COMMENT 'Reference to the episodicity of the problem eg First, review, flare',
  `is_primary` tinyint(1) DEFAULT NULL COMMENT 'Whether the observation is a primary observation',
  `date_recorded` datetime DEFAULT NULL COMMENT 'The date the observation was recorded in the system',
  PRIMARY KEY (`organization_id`,`person_id`,`id`),
  UNIQUE KEY `observation_id` (`id`),
  KEY `observation_patient_id` (`patient_id`),
  KEY `observation_core_concept_id` (`core_concept_id`),
  KEY `observation_core_concept_id_is_problem` (`core_concept_id`,`is_problem`),
  KEY `observation_core_concept_id_result_value` (`core_concept_id`,`result_value`),
  KEY `observation_non_core_concept_id` (`non_core_concept_id`),
  KEY `ix_observation_organization_id` (`organization_id`),
  KEY `ix_observation_clinical_effective_date` (`clinical_effective_date`),
  KEY `ix_observation_person_id` (`person_id`),
  KEY `ix_observation_index_2` (`patient_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_observation_insert` AFTER INSERT ON `observation` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        11, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_observation_update` AFTER UPDATE ON `observation` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        11, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_observation_delete` AFTER DELETE ON `observation` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        11, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `observation_additional`
--

DROP TABLE IF EXISTS `observation_additional`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `observation_additional` (
  `id` bigint NOT NULL COMMENT 'same as the id column on the observation table',
  `property_id` int NOT NULL COMMENT 'IM reference (i.e. significance)',
  `value_id` int DEFAULT NULL COMMENT 'IM reference (i.e. minor, significant)',
  `json_value` json DEFAULT NULL COMMENT 'the JSON data itself ',
  `text_value` varchar(255) DEFAULT NULL COMMENT 'where there is no mapped value_id or raw JSON, just a basic text value',
  PRIMARY KEY (`id`,`property_id`),
  KEY `observation_additional_value_id` (`value_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_observation_additional_insert` AFTER INSERT ON `observation_additional` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        28, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_observation_additional_update` AFTER UPDATE ON `observation_additional` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        28, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_observation_additional_delete` AFTER DELETE ON `observation_additional` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        28, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `organization`
--

DROP TABLE IF EXISTS `organization`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `organization` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the organisation',
  `ods_code` varchar(50) DEFAULT NULL COMMENT 'ODS Code of the organisation',
  `name` varchar(255) DEFAULT NULL COMMENT 'Name of the organisation',
  `type_code` varchar(50) DEFAULT NULL COMMENT 'The type of organisation',
  `type_desc` varchar(255) DEFAULT NULL COMMENT 'Textual description of the type of organisation eg GP Practice',
  `postcode` varchar(10) DEFAULT NULL COMMENT 'The postcode of the organisation',
  `parent_organization_id` bigint DEFAULT NULL COMMENT 'The id of the parent organisation',
  PRIMARY KEY (`id`),
  UNIQUE KEY `organization_id` (`id`),
  KEY `fki_organization_parent_organization_id` (`parent_organization_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_organization_insert` AFTER INSERT ON `organization` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        12, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_organization_update` AFTER UPDATE ON `organization` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        12, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_organization_delete` AFTER DELETE ON `organization` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        12, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `organization_metadata`
--

DROP TABLE IF EXISTS `organization_metadata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `organization_metadata` (
  `id` bigint NOT NULL COMMENT 'organisation ID, corresponds to same ID in the organizaton table',
  `publishing_software` varchar(50) NOT NULL COMMENT 'software name of publishing system, i.e. SystmOne',
  `last_data_to_dds` datetime DEFAULT NULL COMMENT 'date time data was last sent to DDS',
  `last_data_cutoff` datetime DEFAULT NULL COMMENT 'cutoff date time of the last extract from the publishing system',
  PRIMARY KEY (`id`,`publishing_software`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_organization_metadata_insert` AFTER INSERT ON `organization_metadata` FOR EACH ROW BEGIN
    INSERT INTO event_log (
        dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
                 now(3), 
                 0, 
                 24, 
                 NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_organization_metadata_update` AFTER UPDATE ON `organization_metadata` FOR EACH ROW BEGIN
    INSERT INTO event_log (
        dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
                 now(3), 
                 1, 
                 24, 
                 NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_organization_metadata_delete` AFTER DELETE ON `organization_metadata` FOR EACH ROW BEGIN
    INSERT INTO event_log (
        dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
                 now(3), 
                 2, 
                 24, 
                 OLD.id
             );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `patient`
--

DROP TABLE IF EXISTS `patient`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the patient',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `person_id` bigint NOT NULL COMMENT 'Unique individual across all organisations',
  `title` varchar(255) DEFAULT NULL COMMENT 'The title of the patient',
  `first_names` varchar(255) DEFAULT NULL COMMENT 'The first names of the patient',
  `last_name` varchar(255) DEFAULT NULL COMMENT 'The last name of the patient',
  `gender_concept_id` int DEFAULT NULL COMMENT 'Reference to the gender of the patient',
  `nhs_number` varchar(255) DEFAULT NULL COMMENT 'The NHS number of the patient',
  `date_of_birth` date DEFAULT NULL COMMENT 'The date of birth of the patient',
  `date_of_death` date DEFAULT NULL COMMENT 'The date of death of the patient',
  `current_address_id` bigint DEFAULT NULL COMMENT 'Reference to the current address of the patient',
  `ethnic_code_concept_id` int DEFAULT NULL COMMENT 'Reference to the ethnicity of the patient',
  `registered_practice_organization_id` bigint DEFAULT NULL COMMENT 'Reference to the organisation the patient is registered at',
  `birth_year` smallint DEFAULT NULL,
  `birth_month` tinyint DEFAULT NULL,
  `birth_week` tinyint DEFAULT NULL,
  PRIMARY KEY (`organization_id`,`person_id`,`id`),
  UNIQUE KEY `patient_id` (`id`),
  KEY `patient_person_id` (`person_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_insert` AFTER INSERT ON `patient` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        2, 
        NEW.id
    );

    
    CALL update_person_record(NEW.person_id, null);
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_update` AFTER UPDATE ON `patient` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        2, 
        NEW.id
    );

    
    CALL update_person_record(NEW.person_id, OLD.person_id);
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_delete` AFTER DELETE ON `patient` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        2, 
        OLD.id
    );

    
    CALL update_person_record(null, OLD.person_id);
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `patient_additional`
--

DROP TABLE IF EXISTS `patient_additional`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_additional` (
  `id` bigint NOT NULL COMMENT 'same as the id column on the patient table ',
  `property_id` int NOT NULL COMMENT 'IM reference (e.g. Cause of death)',
  `value_id` int DEFAULT NULL COMMENT 'IM reference (e.g. COVID)',
  `json_value` json DEFAULT NULL COMMENT 'where there is no mapped value_id, just raw JSON',
  `text_value` varchar(255) DEFAULT NULL COMMENT 'where there is no mapped value_id or raw JSON, just a basic text value (i.e. GP Practitioner number)',
  PRIMARY KEY (`id`,`property_id`),
  KEY `ix_patient_additional_id` (`value_id`),
  KEY `ix_patient_additional_text_value` (`text_value`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_additional_insert` AFTER INSERT ON `patient_additional` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        29, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_additional_update` AFTER UPDATE ON `patient_additional` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        29, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_additional_delete` AFTER DELETE ON `patient_additional` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        29, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `patient_address`
--

DROP TABLE IF EXISTS `patient_address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_address` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the address',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `patient_id` bigint NOT NULL COMMENT 'The organisations record for this personâ€™s registration. Patients may have multiple records across clinical systems and may have registered at an organisation multiple times',
  `person_id` bigint NOT NULL COMMENT 'Unique individual across all organisations',
  `address_line_1` varchar(255) DEFAULT NULL COMMENT 'The first line of the address',
  `address_line_2` varchar(255) DEFAULT NULL COMMENT 'The second line of the address',
  `address_line_3` varchar(255) DEFAULT NULL COMMENT 'The third line of the address',
  `address_line_4` varchar(255) DEFAULT NULL COMMENT 'The fourth line of the address',
  `city` varchar(255) DEFAULT NULL COMMENT 'The city',
  `postcode` varchar(255) DEFAULT NULL COMMENT 'The postcode',
  `use_concept_id` int NOT NULL COMMENT 'use of address (e.g. home, temporary)',
  `start_date` date DEFAULT NULL COMMENT 'The start date of this address being relevant',
  `end_date` date DEFAULT NULL COMMENT 'The end date of this address being relevant',
  `lsoa_2001_code` varchar(9) DEFAULT NULL COMMENT 'A reference to the LSOA_2001 code',
  `lsoa_2011_code` varchar(9) DEFAULT NULL COMMENT 'A reference to the LSOA_2011 code',
  `msoa_2001_code` varchar(9) DEFAULT NULL COMMENT 'A reference to the MSOA_2001 code',
  `msoa_2011_code` varchar(9) DEFAULT NULL COMMENT 'A reference to the MSOA_2011 code',
  `ward_code` varchar(9) DEFAULT NULL COMMENT 'The ward the address belongs to',
  `local_authority_code` varchar(9) DEFAULT NULL COMMENT 'The local authority the address belongs to',
  `townsend_deprivation_index` double DEFAULT NULL,
  PRIMARY KEY (`organization_id`,`id`,`patient_id`,`person_id`),
  UNIQUE KEY `ux_patient_address_id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COMMENT='stores address details for patients';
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_address_insert` AFTER INSERT ON `patient_address` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        20, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_address_update` AFTER UPDATE ON `patient_address` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        20, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_address_delete` AFTER DELETE ON `patient_address` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        20, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `patient_address_match`
--

DROP TABLE IF EXISTS `patient_address_match`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_address_match` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `patient_address_id` bigint NOT NULL,
  `uprn` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
  `uprn_ralf00` varchar(255) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `uprn_property_classification` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `latitude` double DEFAULT NULL,
  `longitude` double DEFAULT NULL,
  `uprn_xcoordinate` double DEFAULT NULL,
  `uprn_ycoordinate` double DEFAULT NULL,
  `qualifier` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `match_rule` varchar(4096) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `match_date` datetime DEFAULT NULL,
  `abp_address_number` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `abp_address_street` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `abp_address_locality` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `abp_address_town` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `abp_address_postcode` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `abp_address_organization` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `match_pattern_postcode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `match_pattern_street` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `match_pattern_number` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `match_pattern_building` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `match_pattern_flat` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `algorithm_version` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `epoch` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `patient_address_uprn_index` (`uprn`),
  KEY `patient_address_patient_address_id` (`id`,`uprn`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_address_match_insert` AFTER INSERT ON `patient_address_match` FOR EACH ROW BEGIN
    INSERT INTO event_log (
        dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
                 now(3), 
                 0, 
                 22, 
                 NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_address_match_update` AFTER UPDATE ON `patient_address_match` FOR EACH ROW BEGIN
    INSERT INTO event_log (
        dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
                 now(3), 
                 1, 
                 22, 
                 NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_address_match_delete` AFTER DELETE ON `patient_address_match` FOR EACH ROW BEGIN
    INSERT INTO event_log (
        dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
                 now(3), 
                 2, 
                 22, 
                 OLD.id
             );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `patient_address_ralf`
--

DROP TABLE IF EXISTS `patient_address_ralf`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_address_ralf` (
  `id` bigint NOT NULL,
  `organization_id` bigint NOT NULL,
  `patient_id` bigint NOT NULL,
  `person_id` bigint NOT NULL,
  `patient_address_id` bigint NOT NULL,
  `patient_address_match_uprn_ralf00` varchar(255) NOT NULL,
  `salt_name` varchar(50) NOT NULL,
  `ralf` varchar(255) NOT NULL,
  PRIMARY KEY (`id`,`patient_address_id`,`patient_address_match_uprn_ralf00`),
  KEY `ux_patient_address_ralf_id` (`id`),
  KEY `patient_address_ralf_patient_id` (`patient_id`),
  KEY `patient_address_ralf_patient_address_id` (`patient_address_id`),
  KEY `patient_address_ralf_patient_address_match_uprn_ralf_00` (`patient_address_match_uprn_ralf00`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_address_ralf_insert` AFTER INSERT ON `patient_address_ralf` FOR EACH ROW BEGIN
    INSERT INTO event_log (
        dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
                 now(3), 
                 0, 
                 30, 
                 NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_address_ralf_update` AFTER UPDATE ON `patient_address_ralf` FOR EACH ROW BEGIN
    INSERT INTO event_log (
        dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
                 now(3), 
                 1, 
                 30, 
                 NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_address_ralf_delete` AFTER DELETE ON `patient_address_ralf` FOR EACH ROW BEGIN
    INSERT INTO event_log (
        dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
                 now(3), 
                 2, 
                 30, 
                 OLD.id
             );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `patient_contact`
--

DROP TABLE IF EXISTS `patient_contact`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_contact` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the patient contact',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `patient_id` bigint NOT NULL COMMENT 'The organisations record for this personâ€™s registration. Patients may have multiple records across clinical systems and may have registered at an organisation multiple times',
  `person_id` bigint NOT NULL COMMENT 'Unique individual across all organisations',
  `use_concept_id` int DEFAULT NULL COMMENT 'use of contact (e.g. mobile, home,work',
  `type_concept_id` int DEFAULT NULL COMMENT 'type of contact (e.g. phone, email)',
  `start_date` date DEFAULT NULL COMMENT 'The start date of the contact being valid',
  `end_date` date DEFAULT NULL COMMENT 'The end date of the contact being valid',
  `value` varchar(255) DEFAULT NULL COMMENT 'The value of the contact information eg phone number, email address',
  PRIMARY KEY (`organization_id`,`id`,`patient_id`,`person_id`),
  UNIQUE KEY `ux_patient_contact_id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COMMENT='stores contact details (e.g. phone) for patients';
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_contact_insert` AFTER INSERT ON `patient_contact` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        19, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_contact_update` AFTER UPDATE ON `patient_contact` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        19, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_contact_delete` AFTER DELETE ON `patient_contact` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        19, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `patient_pseudo_id`
--

DROP TABLE IF EXISTS `patient_pseudo_id`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_pseudo_id` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the patient pseudo id',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `patient_id` bigint NOT NULL COMMENT 'Reference to the patient this registration status history belongs to',
  `person_id` bigint NOT NULL COMMENT 'Reference to the person this registration status history belongs to',
  `salt_name` varchar(50) NOT NULL COMMENT 'The name of the salt used to create the pseudo id',
  `skid` varchar(255) NOT NULL COMMENT '"Secure Key IDentifier" - the pseudonymised ID generated for this patient using the salt specified in the salt_name column. Typically generated from patient NHS number, but is configurable on a case by case basis (e.g. may include date of birth)',
  `is_nhs_number_valid` tinyint(1) NOT NULL COMMENT 'Whether the nhs number is valid',
  `is_nhs_number_verified_by_publisher` tinyint(1) NOT NULL COMMENT 'Whether the nhs number has been verified by the publisher',
  PRIMARY KEY (`organization_id`,`person_id`,`id`),
  UNIQUE KEY `ux_patient_pseudo_id` (`id`),
  KEY `patient_pseudo_id_patient` (`patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_pseudo_id_insert` AFTER INSERT ON `patient_pseudo_id` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        27, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_pseudo_id_update` AFTER UPDATE ON `patient_pseudo_id` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        27, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_patient_pseudo_id_delete` AFTER DELETE ON `patient_pseudo_id` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        27, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `patient_uprn`
--

DROP TABLE IF EXISTS `patient_uprn`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_uprn` (
  `patient_id` bigint NOT NULL COMMENT 'The organisations record for this personâ€™s registration. Patients may have multiple records across clinical systems and may have registered at an organisation multiple times',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `person_id` bigint NOT NULL COMMENT 'Unique individual across all organisations',
  `uprn` bigint DEFAULT NULL,
  `qualifier` varchar(50) DEFAULT NULL,
  `algorithm` varchar(255) DEFAULT NULL,
  `match` varchar(255) DEFAULT NULL,
  `no_address` tinyint(1) DEFAULT NULL,
  `invalid_address` tinyint(1) DEFAULT NULL,
  `missing_postcode` tinyint(1) DEFAULT NULL,
  `invalid_postcode` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`organization_id`,`person_id`,`patient_id`),
  UNIQUE KEY `patient_uprn_id` (`patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `person`
--

DROP TABLE IF EXISTS `person`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `person` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the person',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `title` varchar(255) DEFAULT NULL COMMENT 'The title of the person',
  `first_names` varchar(255) DEFAULT NULL COMMENT 'The first names of the person',
  `last_name` varchar(255) DEFAULT NULL COMMENT 'The last name of the person',
  `gender_concept_id` int DEFAULT NULL COMMENT 'Reference to the gender of the person',
  `nhs_number` varchar(255) DEFAULT NULL COMMENT 'The NHS number of the person',
  `date_of_birth` date DEFAULT NULL COMMENT 'The date of birth of the person',
  `date_of_death` date DEFAULT NULL COMMENT 'The date of death of the person',
  `current_address_id` bigint DEFAULT NULL COMMENT 'Reference to the current address of the person',
  `ethnic_code_concept_id` int DEFAULT NULL COMMENT 'Reference to the ethnicity of the person',
  `registered_practice_organization_id` bigint DEFAULT NULL COMMENT 'Reference to the organisation the person is registered at',
  `birth_year` smallint DEFAULT NULL,
  `birth_month` tinyint DEFAULT NULL,
  `birth_week` tinyint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `person_id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_person_insert` AFTER INSERT ON `person` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        3, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_person_update` AFTER UPDATE ON `person` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        3, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_person_delete` AFTER DELETE ON `person` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        3, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `practitioner`
--

DROP TABLE IF EXISTS `practitioner`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `practitioner` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the practitioner',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `name` varchar(1024) DEFAULT NULL COMMENT 'Name of the practitioner',
  `role_code` varchar(50) DEFAULT NULL COMMENT 'The code representing the role of the practitioner',
  `role_desc` varchar(255) DEFAULT NULL COMMENT 'Textual description of the role of the practitioner eg General Medical Practitioner',
  `gmc_code` varchar(50) DEFAULT NULL COMMENT 'The GMC code of the practitioner',
  PRIMARY KEY (`id`),
  UNIQUE KEY `practitioner_id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_practitioner_insert` AFTER INSERT ON `practitioner` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        13, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_practitioner_update` AFTER UPDATE ON `practitioner` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        13, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_practitioner_delete` AFTER DELETE ON `practitioner` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        13, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `procedure_request`
--

DROP TABLE IF EXISTS `procedure_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `procedure_request` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the procedure',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `patient_id` bigint NOT NULL COMMENT 'The organisations record for this personâ€™s registration. Patients may have multiple records across clinical systems and may have registered at an organisation multiple times',
  `person_id` bigint NOT NULL COMMENT 'Unique individual across all organisations',
  `encounter_id` bigint DEFAULT NULL COMMENT 'Reference to the encounter the procedure was administered at',
  `practitioner_id` bigint DEFAULT NULL COMMENT 'The clinician the activity is recorded against',
  `clinical_effective_date` datetime DEFAULT NULL COMMENT 'The date the procedure was administered by a clinician',
  `date_precision_concept_id` int DEFAULT NULL COMMENT 'Identifies the precision of the clinical effectiveness date to either year (1) month (2) day (5) minute (12) second (13) millisecond (14)',
  `status_concept_id` int DEFAULT NULL COMMENT 'Reference to the status of the procedure',
  `core_concept_id` int DEFAULT NULL COMMENT 'Reference to the clinical coding of the procedure',
  `non_core_concept_id` int DEFAULT NULL COMMENT 'Reference to the clinical coding of the procedure',
  `age_at_event` decimal(5,2) DEFAULT NULL COMMENT 'The age of the patient at the time of the procedure',
  `date_recorded` datetime DEFAULT NULL COMMENT 'The date the procedure was recorded in the source system',
  PRIMARY KEY (`organization_id`,`person_id`,`id`),
  UNIQUE KEY `procedure_request_id` (`id`),
  KEY `procedure_request_patient_id` (`patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_procedure_request_insert` AFTER INSERT ON `procedure_request` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        14, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_procedure_request_update` AFTER UPDATE ON `procedure_request` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        14, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_procedure_request_delete` AFTER DELETE ON `procedure_request` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        14, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `referral_request`
--

DROP TABLE IF EXISTS `referral_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `referral_request` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the referral',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `patient_id` bigint NOT NULL COMMENT 'The organisations record for this personâ€™s registration. Patients may have multiple records across clinical systems and may have registered at an organisation multiple times',
  `person_id` bigint NOT NULL COMMENT 'Unique individual across all organisations',
  `encounter_id` bigint DEFAULT NULL COMMENT 'Reference to the encounter the referral was made in',
  `practitioner_id` bigint DEFAULT NULL COMMENT 'The clinician the activity is recorded against',
  `clinical_effective_date` datetime DEFAULT NULL COMMENT 'The date the referral was made',
  `date_precision_concept_id` int DEFAULT NULL COMMENT 'Identifies the precision of the clinical effectiveness date to either year (1) month (2) day (5) minute (12) second (13) millisecond (14)',
  `requester_organization_id` bigint DEFAULT NULL COMMENT 'Reference to the organisation that made the refereral request',
  `recipient_organization_id` bigint DEFAULT NULL COMMENT 'Reference to the organization receiving the referral',
  `referral_request_priority_concept_id` int DEFAULT NULL COMMENT 'Reference to the priority of the referral',
  `referral_request_type_concept_id` int DEFAULT NULL COMMENT 'Reference to the type of referral request',
  `mode` varchar(50) DEFAULT NULL COMMENT 'The mode of the referral',
  `outgoing_referral` tinyint(1) DEFAULT NULL COMMENT 'Whether this is an outgoing referral',
  `is_review` tinyint(1) DEFAULT NULL COMMENT 'Whether this referral is a review',
  `core_concept_id` int DEFAULT NULL COMMENT 'Reference to the clinical coding of the referral',
  `non_core_concept_id` int DEFAULT NULL COMMENT 'Reference to the clinical coding of the referral',
  `age_at_event` decimal(5,2) DEFAULT NULL COMMENT 'The age of the patient at the time of the referral',
  `date_recorded` datetime DEFAULT NULL COMMENT 'The date the referral request was added to the source system',
  PRIMARY KEY (`organization_id`,`person_id`,`id`),
  UNIQUE KEY `referral_request_id` (`id`),
  KEY `referral_request_patient_id` (`patient_id`),
  KEY `referral_request_core_concept_id` (`core_concept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_referral_request_insert` AFTER INSERT ON `referral_request` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        16, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_referral_request_update` AFTER UPDATE ON `referral_request` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        16, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_referral_request_delete` AFTER DELETE ON `referral_request` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        16, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `referral_request_additional`
--

DROP TABLE IF EXISTS `referral_request_additional`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `referral_request_additional` (
  `id` bigint NOT NULL COMMENT 'the id of the referral ',
  `property_id` int NOT NULL COMMENT 'concept id for the e.g. referral service offered ',
  `value_id` int DEFAULT NULL COMMENT 'currently unused ',
  `json_value` json DEFAULT NULL COMMENT 'currently unused ',
  `text_value` varchar(255) DEFAULT NULL COMMENT 'text name of the referral service offered, e.g. Ealing North MINT ',
  PRIMARY KEY (`id`,`property_id`),
  KEY `ix_referral_request_additional_id` (`value_id`),
  KEY `ix_referral_request_additional_text_value` (`text_value`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_referral_request_additional_insert` AFTER INSERT ON `referral_request_additional` FOR EACH ROW BEGIN
    INSERT INTO event_log (
        dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
                 now(3), 
                 0, 
                 41, 
                 NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_referral_request_additional_update` AFTER UPDATE ON `referral_request_additional` FOR EACH ROW BEGIN
    INSERT INTO event_log (
        dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
                 now(3), 
                 1, 
                 41, 
                 NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_referral_request_additional_delete` AFTER DELETE ON `referral_request_additional` FOR EACH ROW BEGIN
    INSERT INTO event_log (
        dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
                 now(3), 
                 2, 
                 41, 
                 OLD.id
             );
    END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `registration_status_history`
--

DROP TABLE IF EXISTS `registration_status_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `registration_status_history` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the registration status history',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `patient_id` bigint NOT NULL COMMENT 'Reference to the patient this registration status history belongs to',
  `person_id` bigint NOT NULL COMMENT 'Reference to the person this registration status history belongs to',
  `episode_of_care_id` bigint DEFAULT NULL COMMENT 'Reference to the episode of care this status history belongs to',
  `registration_status_concept_id` int DEFAULT NULL COMMENT 'Reference to the registration status',
  `start_date` datetime DEFAULT NULL COMMENT 'The start date for the period this registration status history was valid',
  `end_date` datetime DEFAULT NULL COMMENT 'The end date for the period this registration status history was valid',
  PRIMARY KEY (`organization_id`,`id`,`patient_id`,`person_id`),
  UNIQUE KEY `ux_registration_status_history_id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_registration_status_history_insert` AFTER INSERT ON `registration_status_history` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        23, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_registration_status_history_update` AFTER UPDATE ON `registration_status_history` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        23, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_registration_status_history_delete` AFTER DELETE ON `registration_status_history` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        23, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `remote_monitoring_codes`
--

DROP TABLE IF EXISTS `remote_monitoring_codes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `remote_monitoring_codes` (
  `concept_id` int NOT NULL DEFAULT '0' COMMENT 'Unique concept int DB identifier',
  `snomed_code` varchar(50) CHARACTER SET latin1 COLLATE latin1_bin DEFAULT NULL,
  `ends_monitoring` tinyint(1) DEFAULT NULL,
  `type` tinyint DEFAULT NULL,
  `snomed_term` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  KEY `ix` (`concept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `schedule`
--

DROP TABLE IF EXISTS `schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `schedule` (
  `id` bigint NOT NULL COMMENT 'Unique Id of the schedule',
  `organization_id` bigint NOT NULL COMMENT 'Owning organisation (i.e. publisher)',
  `practitioner_id` bigint DEFAULT NULL COMMENT 'Reference to the practitioner who owns the schedule',
  `start_date` datetime DEFAULT NULL COMMENT 'The start date of the schedule',
  `type` varchar(255) DEFAULT NULL COMMENT 'The type of schedule eg Timed Appointments',
  `location` varchar(255) DEFAULT NULL COMMENT 'Textual description of the location the schedule was held at',
  `name` varchar(150) DEFAULT NULL COMMENT 'The name of the schedule',
  PRIMARY KEY (`organization_id`,`id`),
  UNIQUE KEY `schedule_id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_schedule_insert` AFTER INSERT ON `schedule` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        0, 
        17, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_schedule_update` AFTER UPDATE ON `schedule` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        1, 
        17, 
        NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_schedule_delete` AFTER DELETE ON `schedule` FOR EACH ROW BEGIN
    INSERT INTO event_log (
		dt_change,
        change_type,
        table_id,
        record_id
    ) VALUES (
		now(3), 
        2, 
        17, 
        OLD.id
    );
  END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `schedule_additional`
--

DROP TABLE IF EXISTS `schedule_additional`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `schedule_additional` (
  `id` bigint NOT NULL COMMENT 'the location id of the appointment ',
  `property_id` int NOT NULL COMMENT 'concept id for the locationType',
  `value_id` int DEFAULT NULL COMMENT 'unused',
  `json_value` json DEFAULT NULL COMMENT 'unused',
  `text_value` varchar(255) DEFAULT NULL COMMENT 'text representation of the schedule location type ',
  PRIMARY KEY (`id`,`property_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_schedule_additional_insert` AFTER INSERT ON `schedule_additional` FOR EACH ROW BEGIN
            INSERT INTO event_log (
                dt_change,
                change_type,
                table_id,
                record_id
            ) VALUES (
                         now(3), 
                         0, 
                         40, 
                         NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_schedule_additional_update` AFTER UPDATE ON `schedule_additional` FOR EACH ROW BEGIN
                INSERT INTO event_log (
                    dt_change,
                    change_type,
                    table_id,
                    record_id
                ) VALUES (
                             now(3), 
                             1, 
                             40, 
                             NEW.id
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_schedule_additional_delete` AFTER DELETE ON `schedule_additional` FOR EACH ROW BEGIN
        INSERT INTO event_log (
            dt_change,
            change_type,
            table_id,
            record_id
        ) VALUES (
                     now(3), 
                     2, 
                     40, 
                     OLD.id
                 );
        END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `secondary_care_encounter_observation_codes`
--

DROP TABLE IF EXISTS `secondary_care_encounter_observation_codes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secondary_care_encounter_observation_codes` (
  `id` varchar(45) CHARACTER SET latin1 COLLATE latin1_general_cs NOT NULL,
  `term` varchar(500) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `value_set`
--

DROP TABLE IF EXISTS `value_set`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `value_set` (
  `dbid` int NOT NULL AUTO_INCREMENT,
  `id` varchar(140) NOT NULL,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`dbid`),
  UNIQUE KEY `value_set_uq` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `value_set_member`
--

DROP TABLE IF EXISTS `value_set_member`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `value_set_member` (
  `dbid` int NOT NULL AUTO_INCREMENT,
  `value_set` int NOT NULL,
  `concept` int NOT NULL,
  PRIMARY KEY (`dbid`),
  UNIQUE KEY `value_set_member_value_set_uq` (`value_set`,`concept`),
  CONSTRAINT `value_set_member_ibfk_1` FOREIGN KEY (`value_set`) REFERENCES `concept` (`dbid`)
) ENGINE=InnoDB AUTO_INCREMENT=2484328 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping events for database 'demo_compass'
--

--
-- Dumping routines for database 'demo_compass'
--
/*!50003 DROP PROCEDURE IF EXISTS `get_frailty_flag` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`endeavour`@`%` PROCEDURE `get_frailty_flag`(
	_person_id bigint
)
BEGIN

	DROP TEMPORARY TABLE IF EXISTS tmp.frailty_patients;

	CREATE TEMPORARY TABLE tmp.frailty_patients AS
	SELECT id as `patient_id`
	FROM patient
	WHERE person_id = _person_id;

	CREATE INDEX ix ON tmp.frailty_patients (patient_id);

	DROP TEMPORARY TABLE IF EXISTS tmp.frailty_obs;

	CREATE TEMPORARY TABLE tmp.frailty_obs AS
	SELECT ob.*
	FROM tmp.frailty_patients p
	INNER JOIN observation ob
	ON ob.patient_id = p.patient_id;

	CREATE INDEX ix ON tmp.frailty_obs (non_core_concept_id);

	SELECT c.frailty_result
	FROM tmp.frailty_obs o
	INNER JOIN frailty_codes c
	ON c.concept_id = o.non_core_concept_id
	WHERE
		(c.min_value IS NULL
			OR (o.result_value IS NOT NULL AND o.result_value > c.min_value))
		AND (c.max_value IS NULL
			OR (o.result_value IS NOT NULL AND o.result_value <= c.max_value))
	ORDER BY frailty_result DESC -- frailty result has 1, 2, 3 so this will return the most severe
	LIMIT 1;


END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_remote_monitoring_flag` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`endeavour`@`%` PROCEDURE `get_remote_monitoring_flag`(
	_person_id bigint
)
BEGIN

	DROP TEMPORARY TABLE IF EXISTS tmp.remote_monitoring_patients;

	CREATE TEMPORARY TABLE tmp.remote_monitoring_patients AS
    SELECT id as `patient_id`
    FROM patient
    WHERE person_id = _person_id;
    CREATE INDEX ix ON tmp.remote_monitoring_patients (patient_id);

	DROP TEMPORARY TABLE IF EXISTS tmp.remote_monitoring_obs_1;

    -- get all observations for the patient
    CREATE TEMPORARY TABLE tmp.remote_monitoring_obs_1 AS
    SELECT
		ob.*
	FROM observation ob
    INNER JOIN tmp.remote_monitoring_patients p
		ON p.patient_id = ob.patient_id;

	CREATE INDEX ix ON tmp.remote_monitoring_obs_1 (non_core_concept_id);

    DROP TEMPORARY TABLE IF EXISTS tmp.remote_monitoring_obs_2;

    -- filter down on the remote monitoring codes
    CREATE TEMPORARY TABLE tmp.remote_monitoring_obs_2 AS
    SELECT
		c.*, ob.clinical_effective_date
    FROM tmp.remote_monitoring_obs_1 ob
    INNER JOIN remote_monitoring_codes c
		ON c.concept_id = ob.non_core_concept_id;


	DROP TEMPORARY TABLE IF EXISTS tmp.remote_monitoring_obs_3;

	-- MySQL doesn't allow joining a temporary table to itself so we need to copy it
    CREATE TEMPORARY TABLE tmp.remote_monitoring_obs_3 AS
    SELECT *
    FROM tmp.remote_monitoring_obs_2;

    CREATE INDEX ix ON tmp.remote_monitoring_obs_2 (ends_monitoring, clinical_effective_date, type);
    CREATE INDEX ix ON tmp.remote_monitoring_obs_3 (ends_monitoring, clinical_effective_date, type);

   -- select most recent starting monitoring code without a subsequent ending monitoring code for the same patient_id
    SELECT
		o1.snomed_code, -- these column names selected need to match the flag configuration JSON
		o1.snomed_term -- but also aliases cannot be used (see https://bugs.mysql.com/bug.php?id=88949) so the actual column names have to be selected
	FROM tmp.remote_monitoring_obs_2 o1
	WHERE
		o1.ends_monitoring = false
		AND NOT EXISTS (
			SELECT 1
			FROM tmp.remote_monitoring_obs_3 o2
			WHERE o2.ends_monitoring = true
			AND o2.clinical_effective_date >= o1.clinical_effective_date
			AND o2.type = o1.type -- this means we match the right start and end codes together
		)
	ORDER BY o1.clinical_effective_date DESC
	LIMIT 1;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `refresh_frailty_codes` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`endeavour`@`%` PROCEDURE `refresh_frailty_codes`()
BEGIN

	DROP TEMPORARY TABLE IF EXISTS tmp.frailty_snomed_codes;

	-- build a table of the Snomed codes (and ranges, if relevant) that the flag is defined as
	CREATE TEMPORARY TABLE tmp.frailty_snomed_codes (
		snomed_code varchar(40) BINARY,
		min_value double,
		max_value double,
		frailty_result varchar(10)
	);

	INSERT INTO tmp.frailty_snomed_codes VALUES ('713634000', 0.36, null, '3_SEVERE'); -- fiFrailtyIndex
	INSERT INTO tmp.frailty_snomed_codes VALUES ('713636003', 0.36, null, '3_SEVERE'); -- fiFrailtyIndex2
	INSERT INTO tmp.frailty_snomed_codes VALUES ('445414007', 6, null, '3_SEVERE'); -- cshaFrailtyScale
	INSERT INTO tmp.frailty_snomed_codes VALUES ('925861000000102', null, null, '3_SEVERE'); -- severeFrailty
	-- SD-449 Emis-authored Snomed codes are not in the IM so must be added using the Read2 equivalent which is
	-- INSERT INTO tmp.frailty_snomed_codes VALUES ('2010301000006105', null, null, '3_SEVERE'); -- qFrailtySevereFrailty
	-- INSERT INTO tmp.frailty_snomed_codes VALUES ('2010341000006107', null, null, '3_SEVERE'); -- qFrailtySevereFrailtyEstimate
	INSERT INTO tmp.frailty_snomed_codes VALUES ('EMISNQQF7', null, null, '3_SEVERE'); -- QFrailty category - severe frailty
	INSERT INTO tmp.frailty_snomed_codes VALUES ('EMISNQQF11', null, null, '3_SEVERE'); -- QFrailty category - severe frailty (estimate)

	INSERT INTO tmp.frailty_snomed_codes VALUES ('713634000', 0.24, 0.36, '2_MODERATE'); -- fiFrailtyIndex
	INSERT INTO tmp.frailty_snomed_codes VALUES ('713636003', 0.24, 0.36, '2_MODERATE'); -- fiFrailtyIndex2
	INSERT INTO tmp.frailty_snomed_codes VALUES ('445414007', 5, 6, '2_MODERATE'); -- cshaFrailtyScale
	INSERT INTO tmp.frailty_snomed_codes VALUES ('925831000000107', null, null, '2_MODERATE'); -- moderateFrailty
	INSERT INTO tmp.frailty_snomed_codes VALUES ('248279007', null, null, '2_MODERATE'); -- frailty
	-- SD-449 Emis-authored Snomed codes are not in the IM so must be added using the Read2 equivalent which is
	-- INSERT INTO tmp.frailty_snomed_codes VALUES ('1839051000006106', null, null, '2_MODERATE'); -- onFrailtyRegister
	-- INSERT INTO tmp.frailty_snomed_codes VALUES ('910301000006104', null, null, '2_MODERATE');, -- frailPerson
	-- INSERT INTO tmp.frailty_snomed_codes VALUES ('908431000006104', null, null, '2_MODERATE'); -- frailElderlyPeople1
	-- INSERT INTO tmp.frailty_snomed_codes VALUES ('909011000006109', null, null, '2_MODERATE'); -- frailElderlyPeople2
	-- INSERT INTO tmp.frailty_snomed_codes VALUES ('2010291000006109', null, null, '2_MODERATE'); -- qFrailtyModerateFrailty
	-- INSERT INTO tmp.frailty_snomed_codes VALUES ('2010331000006102', null, null, '2_MODERATE'); -- qFrailtyModerateFrailtyEstimate
	INSERT INTO tmp.frailty_snomed_codes VALUES ('EMISNQON5', null, null, '2_MODERATE'); -- On frailty register
	INSERT INTO tmp.frailty_snomed_codes VALUES ('HNGNQRF75', null, null, '2_MODERATE'); -- [RFC] Frail person
	INSERT INTO tmp.frailty_snomed_codes VALUES ('HNG0500', null, null, '2_MODERATE'); -- [RFC] Frail elderly people
	INSERT INTO tmp.frailty_snomed_codes VALUES ('HNG0632', null, null, '2_MODERATE'); -- [RFC] Frail elderly people
	INSERT INTO tmp.frailty_snomed_codes VALUES ('EMISNQQF6', null, null, '2_MODERATE'); -- QFrailty category - moderate frailty
	INSERT INTO tmp.frailty_snomed_codes VALUES ('EMISNQQF10', null, null, '2_MODERATE'); -- QFrailty category - moderate frailty (estimate)

	INSERT INTO tmp.frailty_snomed_codes VALUES ('713634000', 0.13, 0.24, '1_MILD'); -- fiFrailtyIndex
	INSERT INTO tmp.frailty_snomed_codes VALUES ('713636003', 0.13, 0.24, '1_MILD'); -- fiFrailtyIndex2
	INSERT INTO tmp.frailty_snomed_codes VALUES ('445414007', 4, 5, '1_MILD'); -- cshaFrailtyScale
	INSERT INTO tmp.frailty_snomed_codes VALUES ('925791000000100', null, null, '1_MILD'); -- mildFrailty
	-- SD-449 Emis-authored Snomed codes are not in the IM so must be added using the Read2 equivalent which is
	-- INSERT INTO tmp.frailty_snomed_codes VALUES ('2010281000006106', null, null, '1_MILD'); -- qFrailtyMildFrailty
	-- INSERT INTO tmp.frailty_snomed_codes VALUES ('2010321000006100', null, null, '1_MILD'); -- qFrailtyMildFrailtyEstimate
	INSERT INTO tmp.frailty_snomed_codes VALUES ('EMISNQQF5', null, null, '1_MILD'); -- QFrailty category - mild frailty
	INSERT INTO tmp.frailty_snomed_codes VALUES ('EMISNQQF9', null, null, '1_MILD'); -- QFrailty category - mild frailty (estimate)


	DROP TEMPORARY TABLE IF EXISTS tmp.frailty_codes;

	-- find the concept ID for all the Snomed codes
	CREATE TEMPORARY TABLE tmp.frailty_codes AS
	SELECT
		c.dbid as `concept_id`,
		s.*
	FROM tmp.frailty_snomed_codes s
	INNER JOIN concept c
	ON c.code = s.snomed_code;

	-- get the original codes that are all mapped to the snomed codes
	INSERT INTO tmp.frailty_codes
	SELECT
		m.legacy as `concept_id`,
		s.*
	FROM tmp.frailty_snomed_codes s
	INNER JOIN concept c
	ON c.code = s.snomed_code
	INNER JOIN concept_map m
	ON m.core = c.dbid;

	-- copy into the database proper
	DROP TABLE IF EXISTS frailty_codes_tmp;

	CREATE TABLE frailty_codes_tmp AS
	SELECT *
	from tmp.frailty_codes;

	CREATE INDEX ix ON frailty_codes_tmp (concept_id);

	-- swap new table in
	DROP TABLE IF EXISTS frailty_codes;
	RENAME TABLE frailty_codes_tmp to frailty_codes;


END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `refresh_remote_monitoring_codes` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`endeavour`@`%` PROCEDURE `refresh_remote_monitoring_codes`()
BEGIN

	DROP TEMPORARY TABLE IF EXISTS tmp.remote_monitoring_snomed_codes;

	CREATE TEMPORARY TABLE tmp.remote_monitoring_snomed_codes (
		snomed_code varchar(50),
		ends_monitoring boolean,
		type tinyint
	);

	INSERT INTO tmp.remote_monitoring_snomed_codes (snomed_code, ends_monitoring, type) VALUES
		('784431000000109', false, 1),
		-- Admission to virtual ward (procedure)
		('708252004', true, 1),
		-- Discharge from virtual ward (procedure)
		('726861000000100', false, 2),
		-- Starting of telehealth monitoring (regime/therapy)
		('726871000000107', true, 2),
		-- Ending of telehealth monitoring (regime/therapy)
		('1325191000000108', false, 3),
		-- Telehealth pulse oximetry monitoring started (situation)
		('1325201000000105', true, 3),
		-- Telehealth pulse oximetry monitoring ended (situation)
		('897931000000108', false, 4),
		-- Remote care monitoring commenced (situation)
		('897951000000101', true, 4);
		-- Remote care monitoring ended (situation)

	DROP TEMPORARY TABLE IF EXISTS tmp.remote_monitoring_codes;

	-- find the concept ID for all the Snomed codes
	CREATE TEMPORARY TABLE tmp.remote_monitoring_codes AS
	SELECT
		c.dbid as `concept_id`,
		s.*,
        c.description as `snomed_term`
	FROM tmp.remote_monitoring_snomed_codes s
	INNER JOIN concept c
	ON c.code = s.snomed_code;

	-- get the original codes that are all mapped to the snomed codes
	INSERT INTO tmp.remote_monitoring_codes
	SELECT
		m.legacy as `concept_id`,
		s.*,
        c.description as `snomed_term`
	FROM tmp.remote_monitoring_snomed_codes s
	INNER JOIN concept c
	ON c.code = s.snomed_code
	INNER JOIN concept_map m
	ON m.core = c.dbid;

	-- copy into the database proper
	DROP TABLE IF EXISTS remote_monitoring_codes_tmp;

	CREATE TABLE remote_monitoring_codes_tmp AS
	SELECT *
	from tmp.remote_monitoring_codes;

	CREATE INDEX ix ON remote_monitoring_codes_tmp (concept_id);

	-- swap new table in
	DROP TABLE IF EXISTS remote_monitoring_codes;
	RENAME TABLE remote_monitoring_codes_tmp to remote_monitoring_codes;


END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `update_database_version` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `update_database_version`(IN ver varchar(255))
BEGIN
    DELETE FROM database_version where valid_from = current_date();
    UPDATE database_version
    SET valid_to = CURRENT_DATE()
    WHERE valid_to is null;

    INSERT INTO database_version (version, valid_from, valid_to, wiki_page)
    VALUES (ver, current_date(), NULL, CONCAT('https://wiki.discoverydataservice.org/Compass_',UPPER(ver),'_Schema_Documentation'));
    END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `update_person_record` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `update_person_record`(
	IN _new_person_id bigint,
    IN _old_person_id bigint
)
BEGIN

    DECLARE _patients_remaning INT DEFAULT 1;

	IF (_new_person_id IS NOT NULL) THEN
		CALL update_person_record_2(_new_person_id);
	END IF;

    IF (_old_person_id IS NOT NULL) THEN

		SET _patients_remaning = (select count(1) from patient where person_id = _old_person_id);

        IF (_patients_remaning = 0) THEN
			DELETE FROM person
            WHERE id = _old_person_id;
        ELSE
			CALL update_person_record_2(_old_person_id);
        END IF;

    END IF;


END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `update_person_record_2` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `update_person_record_2`(
	IN _new_person_id bigint
)
BEGIN

	DECLARE _best_patient_id bigint DEFAULT -1;

	SET _best_patient_id = (
		SELECT id
		FROM
		(SELECT
			p.id,
			IF (e.registration_type_concept_id = 1335267, 1, 0) as `registration_type_rank`, 
			IF (e.registration_status_concept_id is null or e.registration_status_concept_id not in (1335283, 1335284, 1335285), 1, 0) as `registration_status_rank`, 
			IF (p.date_of_death is not null, 1, 0) as `death_rank`, 
			IF (e.date_registered_end is null, '9999-12-31', e.date_registered_end) as `date_registered_end_sortable` 
		FROM patient p
		LEFT OUTER JOIN episode_of_care e
			ON e.organization_id = p.organization_id
			AND e.patient_id = p.id
		WHERE
			p.person_id = _new_person_id
		ORDER BY
			registration_status_rank desc, 
			death_rank desc, 
			registration_type_rank desc, 
			date_registered desc, 
			date_registered_end_sortable desc
		LIMIT 1) AS `tmp`
	);

	REPLACE INTO person
	SELECT person_id, organization_id, title, first_names, last_name, gender_concept_id, nhs_number, date_of_birth, date_of_death,
	       current_address_id, ethnic_code_concept_id, registered_practice_organization_id, birth_year, birth_month, birth_week
	FROM patient
	WHERE id = _best_patient_id;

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

-- Dump completed on 2026-11-30 14:18:25
