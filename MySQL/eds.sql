CREATE DATABASE  IF NOT EXISTS `eds` /*!40100 DEFAULT CHARACTER SET latin1 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `eds`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 10.0.200.243    Database: eds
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
-- Table structure for table `patient_address_uprn`
--

DROP TABLE IF EXISTS `patient_address_uprn`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_address_uprn` (
  `service_id` char(36) NOT NULL,
  `patient_id` char(36) NOT NULL,
  `uprn` bigint DEFAULT NULL,
  `qualifier` varchar(50) DEFAULT NULL,
  `abp_address` varchar(1024) DEFAULT NULL,
  `algorithm` varchar(255) DEFAULT NULL,
  `match` varchar(255) DEFAULT NULL,
  `no_address` tinyint(1) DEFAULT NULL,
  `invalid_address` tinyint(1) DEFAULT NULL,
  `missing_postcode` tinyint(1) DEFAULT NULL,
  `invalid_postcode` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`service_id`,`patient_id`),
  KEY `ix` (`uprn`),
  KEY `ix2` (`patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `patient_link`
--

DROP TABLE IF EXISTS `patient_link`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_link` (
  `patient_id` char(36) NOT NULL,
  `service_id` char(36) NOT NULL,
  `person_id` char(36) NOT NULL,
  PRIMARY KEY (`patient_id`),
  KEY `ix_person_id` (`person_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `patient_link_history`
--

DROP TABLE IF EXISTS `patient_link_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_link_history` (
  `patient_id` char(36) NOT NULL,
  `service_id` char(36) NOT NULL,
  `updated` timestamp NOT NULL,
  `new_person_id` char(36) NOT NULL,
  `previous_person_id` char(36) DEFAULT NULL,
  PRIMARY KEY (`patient_id`,`updated`),
  KEY `ix_updated` (`updated`),
  KEY `ix_new_person_id` (`new_person_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `patient_link_person`
--

DROP TABLE IF EXISTS `patient_link_person`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_link_person` (
  `person_id` char(36) NOT NULL,
  `nhs_number` char(10) NOT NULL,
  PRIMARY KEY (`person_id`),
  UNIQUE KEY `ix_nhs_number` (`nhs_number`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `patient_search`
--

DROP TABLE IF EXISTS `patient_search`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_search` (
  `service_id` char(36) NOT NULL,
  `nhs_number` varchar(10) DEFAULT NULL,
  `forenames` varchar(500) DEFAULT NULL,
  `surname` varchar(500) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `date_of_death` date DEFAULT NULL,
  `address_line_1` varchar(255) DEFAULT NULL,
  `address_line_2` varchar(255) DEFAULT NULL,
  `address_line_3` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `district` varchar(255) DEFAULT NULL,
  `postcode` varchar(8) DEFAULT NULL,
  `gender` varchar(7) DEFAULT NULL,
  `patient_id` char(36) NOT NULL,
  `last_updated` timestamp NOT NULL,
  `registered_practice_ods_code` varchar(50) DEFAULT NULL,
  `dt_deleted` datetime DEFAULT NULL,
  `ods_code` varchar(50) DEFAULT NULL,
  `organisation_name` varchar(255) DEFAULT NULL,
  `organisation_type_code` varchar(10) DEFAULT NULL,
  `nhs_number_verification_status` char(2) DEFAULT NULL,
  `dt_created` datetime DEFAULT NULL,
  `test_patient` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`service_id`,`patient_id`),
  KEY `ix_patient` (`patient_id`),
  KEY `ix_service_date_of_birth` (`service_id`,`date_of_birth`,`dt_deleted`),
  KEY `ix_service_nhs_number_2` (`nhs_number`,`service_id`,`dt_deleted`),
  KEY `ix_service_surname_forenames` (`service_id`,`surname`,`forenames`,`dt_deleted`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `patient_search_episode`
--

DROP TABLE IF EXISTS `patient_search_episode`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_search_episode` (
  `service_id` char(36) NOT NULL,
  `patient_id` char(36) NOT NULL,
  `episode_id` char(36) NOT NULL,
  `registration_start` date DEFAULT NULL,
  `registration_end` date DEFAULT NULL,
  `care_mananger` varchar(255) DEFAULT NULL,
  `organisation_name` varchar(255) DEFAULT NULL,
  `organisation_type_code` varchar(10) DEFAULT NULL,
  `registration_type_code` varchar(10) DEFAULT NULL,
  `last_updated` timestamp NOT NULL,
  `registration_status_code` varchar(10) DEFAULT NULL,
  `dt_deleted` datetime DEFAULT NULL,
  `ods_code` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`service_id`,`patient_id`,`episode_id`),
  UNIQUE KEY `uix_patient_search_episode_id` (`episode_id`),
  KEY `ix_patient_id` (`patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `patient_search_local_identifier`
--

DROP TABLE IF EXISTS `patient_search_local_identifier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_search_local_identifier` (
  `service_id` char(36) NOT NULL,
  `local_id` varchar(255) NOT NULL,
  `local_id_system` varchar(255) NOT NULL,
  `patient_id` char(36) NOT NULL,
  `last_updated` timestamp NOT NULL,
  `dt_deleted` datetime DEFAULT NULL,
  PRIMARY KEY (`service_id`,`patient_id`,`local_id_system`,`local_id`),
  KEY `ix_patient_search_local_identifier_id_service_patient` (`local_id`,`service_id`,`patient_id`,`dt_deleted`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping events for database 'eds'
--

--
-- Dumping routines for database 'eds'
--
/*!50003 DROP PROCEDURE IF EXISTS `get_dds_patient_counts` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_dds_patient_counts`(
	    IN date_cutoff date
)
BEGIN

	
	SET SESSION TRANSACTION ISOLATION LEVEL READ UNCOMMITTED ;

	drop table if exists tmp.gp_services;
	drop table if exists tmp.acute_services;
    drop table if exists tmp.community_services;
    drop table if exists tmp.other_services;
	drop table if exists tmp.ccg_region;
	drop table if exists tmp.patient_search_baseline;
	drop table if exists tmp.person_count_1;
	drop table if exists tmp.person_count_2;
	drop table if exists tmp.patient_count_gp;
	drop table if exists tmp.patient_count_acute;


	
	create table tmp.gp_services (
		ods_code varchar(25)
	);

	insert into tmp.gp_services
    select local_id
    from admin.service
    where organisation_type = 'PR'; 

	create index ix on tmp.gp_services  (ods_code);


	
	create table tmp.acute_services (
		ods_code varchar(25)
	);

	insert into tmp.acute_services
	select local_id
    from admin.service
    where organisation_type = 'TR'; 

	create index ix on tmp.acute_services (ods_code);


	
	create table tmp.community_services (
		ods_code varchar(25)
	);

	insert into tmp.community_services
    select local_id
    from admin.service
    where organisation_type = 'CO'; 

	create index ix on tmp.community_services (ods_code);


 	
	create table tmp.other_services (
		ods_code varchar(25)
	);

	insert into tmp.other_services
    select local_id
    from admin.service
    where organisation_type NOT IN ('CO', 'TR', 'PR')
    or organisation_type IS NULL;

	create index ix on tmp.other_services  (ods_code);


	
	create table tmp.ccg_region (
		region_name varchar(25),
		ccg_code varchar(25)
	);

	insert into tmp.ccg_region values ('NEL', '07L');
	insert into tmp.ccg_region values ('NEL', '08F');
	insert into tmp.ccg_region values ('NEL', '08N');
	insert into tmp.ccg_region values ('NEL', '08M');
	insert into tmp.ccg_region values ('NEL', '08V');
	insert into tmp.ccg_region values ('NEL', '07T');
	insert into tmp.ccg_region values ('NEL', '08W');

	insert into tmp.ccg_region values ('NWL', '08G');
	insert into tmp.ccg_region values ('NWL', '08C');
	insert into tmp.ccg_region values ('NWL', '08E');
	insert into tmp.ccg_region values ('NWL', '08Y');
	insert into tmp.ccg_region values ('NWL', '07P');
	insert into tmp.ccg_region values ('NWL', '07Y');
	insert into tmp.ccg_region values ('NWL', '07W');
	insert into tmp.ccg_region values ('NWL', '09A');
	insert into tmp.ccg_region values ('NWL', 'W2U3Z'); 

	insert into tmp.ccg_region values ('SEL', '07N');
	insert into tmp.ccg_region values ('SEL', '07Q');
	insert into tmp.ccg_region values ('SEL', '08A');
	insert into tmp.ccg_region values ('SEL', '08K');
	insert into tmp.ccg_region values ('SEL', '08L');
	insert into tmp.ccg_region values ('SEL', '08Q');
	insert into tmp.ccg_region values ('SEL', '72Q'); 

	create index ix on tmp.ccg_region (region_name, ccg_code);
	create index ix2 on tmp.ccg_region (ccg_code, region_name);

	
	create table tmp.patient_search_baseline as
	select service_id, patient_id, nhs_number, organisation_type_code
	from patient_search
	where dt_created < date(date_cutoff);

	create index ix on tmp.patient_search_baseline (nhs_number);
	create index ix2 on tmp.patient_search_baseline (service_id);

	create table tmp.person_count_1 as
	select count(distinct nhs_number) as `cnt`
	from tmp.patient_search_baseline
	where nhs_number is not null;

	create table tmp.person_count_2 as
	select count(1) as `cnt`
	from tmp.patient_search_baseline
	where nhs_number is null;

	create table tmp.patient_count_gp as
	select s.local_id, s.ccg_code, count(1) as `cnt`
	from tmp.patient_search_baseline b
	inner join admin.service s
	on s.id = b.service_id
    inner join tmp.gp_services a
    on a.ods_code = s.local_id
	group by s.local_id, s.ccg_code;

	create table tmp.patient_count_acute as
	select s.local_id, s.ccg_code, count(1) as `cnt`
	from tmp.patient_search_baseline b
	inner join admin.service s
	on s.id = b.service_id
	inner join tmp.acute_services a
	on a.ods_code = s.local_id
	group by s.local_id, s.ccg_code;

	create table tmp.patient_count_community as
	select s.local_id, s.ccg_code, count(1) as `cnt`
	from tmp.patient_search_baseline b
	inner join admin.service s
	on s.id = b.service_id
	inner join tmp.community_services a
	on a.ods_code = s.local_id
	group by s.local_id, s.ccg_code;

	create table tmp.patient_count_other as
	select s.local_id, s.ccg_code, count(1) as `cnt`
	from tmp.patient_search_baseline b
	inner join admin.service s
	on s.id = b.service_id
	inner join tmp.other_services a
	on a.ods_code = s.local_id
	group by s.local_id, s.ccg_code;

	

	select
		(select cnt from tmp.person_count_1) + (select cnt from tmp.person_count_2) as `person_count`;

	

	select sum(cnt) as `gp_patient_count`
	from tmp.patient_count_gp g;

    select if (region_name is null, 'Other', region_name) as `region_name`, sum(cnt) as `gp_patient_count_per_region`
	from tmp.patient_count_gp g
	left outer join tmp.ccg_region r
	on g.ccg_code = r.ccg_code
	group by if (region_name is null, 'zzOther', region_name); 


	

	select count(distinct local_id) as `gp_practice_count`
	from tmp.patient_count_gp g;

	select if (region_name is null, 'Other', region_name) as `region_name`, count(distinct local_id) as `gp_practice_count_per_region`
	from tmp.patient_count_gp g
	left outer join tmp.ccg_region r
	on g.ccg_code = r.ccg_code
	group by if (region_name is null, 'zzOther', region_name); 


	

	select sum(cnt) as `number_acute_patients`
	from tmp.patient_count_acute;

	select count(distinct local_id) as `number_acute_services`
	from tmp.patient_count_acute;


	

	select sum(cnt) as `number_community_patients`
	from tmp.patient_count_community;

	select count(distinct local_id) as `number_community_services`
	from tmp.patient_count_community;


	

	select sum(cnt) as `number_other_patients`
	from tmp.patient_count_other;

	select count(distinct local_id) as `number_other_services`
	from tmp.patient_count_other;

	drop table if exists tmp.gp_services;
	drop table if exists tmp.acute_services;
    drop table if exists tmp.community_services;
    drop table if exists tmp.other_services;
	drop table if exists tmp.ccg_region;
	drop table if exists tmp.patient_search_baseline;
	drop table if exists tmp.person_count_1;
	drop table if exists tmp.person_count_2;
	drop table if exists tmp.patient_count_gp;
	drop table if exists tmp.patient_count_acute;
    drop table if exists tmp.patient_count_community;
    drop table if exists tmp.patient_count_other;


    
    SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ ;


END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_dds_patient_counts_now` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_dds_patient_counts_now`()
BEGIN

	CALL get_dds_patient_counts(DATE(NOW()));

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_sel_patient_counts` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_sel_patient_counts`()
BEGIN


	SET SESSION TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	drop table if exists tmp.SD200_sel_practices;

	create table tmp.SD200_sel_practices as
	select id, local_id, name, ccg_code
	from admin.service
	where ccg_code IN ('07N', '07Q', '08A', '08K', '08L', '08Q', '72Q');

	create index ix on tmp.SD200_sel_practices (id);

	select s.local_id as `ODS Code`, s.name as `Name`, s.ccg_code as `CCG Code`, count(1) as `DDS Patient Count`
	from tmp.SD200_sel_practices s
	inner join eds.patient_search ps
	on ps.service_id = s.id
	group by s.local_id, s.name, s.ccg_code
	order by s.local_id;

	drop table if exists tmp.SD200_sel_practices;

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

-- Dump completed on 2026-11-30 14:20:48
