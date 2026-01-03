-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: charity_management
-- ------------------------------------------------------
-- Server version	8.0.42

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
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',2,'add_permission'),(6,'Can change permission',2,'change_permission'),(7,'Can delete permission',2,'delete_permission'),(8,'Can view permission',2,'view_permission'),(9,'Can add group',3,'add_group'),(10,'Can change group',3,'change_group'),(11,'Can delete group',3,'delete_group'),(12,'Can view group',3,'view_group'),(13,'Can add user',4,'add_user'),(14,'Can change user',4,'change_user'),(15,'Can delete user',4,'delete_user'),(16,'Can view user',4,'view_user'),(17,'Can add content type',5,'add_contenttype'),(18,'Can change content type',5,'change_contenttype'),(19,'Can delete content type',5,'delete_contenttype'),(20,'Can view content type',5,'view_contenttype'),(21,'Can add session',6,'add_session'),(22,'Can change session',6,'change_session'),(23,'Can delete session',6,'delete_session'),(24,'Can view session',6,'view_session'),(25,'Can add beneficiary',7,'add_beneficiary'),(26,'Can change beneficiary',7,'change_beneficiary'),(27,'Can delete beneficiary',7,'delete_beneficiary'),(28,'Can view beneficiary',7,'view_beneficiary'),(29,'Can add donor',12,'add_donor'),(30,'Can change donor',12,'change_donor'),(31,'Can delete donor',12,'delete_donor'),(32,'Can view donor',12,'view_donor'),(33,'Can add report',11,'add_report'),(34,'Can change report',11,'change_report'),(35,'Can delete report',11,'delete_report'),(36,'Can view report',11,'view_report'),(37,'Can add staff',8,'add_staff'),(38,'Can change staff',8,'change_staff'),(39,'Can delete staff',8,'delete_staff'),(40,'Can view staff',8,'view_staff'),(41,'Can add transaction',10,'add_transaction'),(42,'Can change transaction',10,'change_transaction'),(43,'Can delete transaction',10,'delete_transaction'),(44,'Can view transaction',10,'view_transaction'),(45,'Can add user',9,'add_user'),(46,'Can change user',9,'change_user'),(47,'Can delete user',9,'delete_user'),(48,'Can view user',9,'view_user');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (1,'pbkdf2_sha256$1000000$BLHIlJzP0i4EQI56VuDZBj$a0fvGrvuE0ywl8w4Cfuoo4N+giAnjp5kgTC42fhYvu4=','2025-09-28 08:35:22.692672',1,'jeet','','','1jeetpandey1@gmail.com',1,1,'2025-09-17 11:34:56.244979');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `beneficiaries`
--

DROP TABLE IF EXISTS `beneficiaries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `beneficiaries` (
  `beneficiary_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `category_of_help` enum('education','medical') NOT NULL,
  `amount_allocated` decimal(10,2) DEFAULT '0.00',
  `mode_of_amount` varchar(50) DEFAULT NULL,
  `beneficiated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `document_type` enum('aadhar','pan') NOT NULL,
  `document_number` varchar(50) NOT NULL,
  `document_path` varchar(255) DEFAULT NULL,
  `verification_status` enum('pending','approved','rejected') DEFAULT 'pending',
  `verification_date` timestamp NULL DEFAULT NULL,
  `verified_by` int DEFAULT NULL,
  PRIMARY KEY (`beneficiary_id`),
  KEY `user_id` (`user_id`),
  KEY `fk_beneficiaries_verifiedby` (`verified_by`),
  CONSTRAINT `fk_beneficiaries_verifiedby` FOREIGN KEY (`verified_by`) REFERENCES `staff` (`staff_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `beneficiaries`
--

LOCK TABLES `beneficiaries` WRITE;
/*!40000 ALTER TABLE `beneficiaries` DISABLE KEYS */;
INSERT INTO `beneficiaries` VALUES (6,16,'education',0.00,NULL,'2025-09-26 03:50:18','aadhar','',NULL,'approved',NULL,NULL),(7,17,'medical',0.00,NULL,'2025-09-26 09:21:02','aadhar','',NULL,'approved',NULL,NULL),(9,19,'medical',0.00,NULL,'2025-09-26 09:49:18','aadhar','',NULL,'approved',NULL,NULL),(10,20,'medical',0.00,NULL,'2025-09-26 09:55:51','aadhar','',NULL,'approved',NULL,NULL),(12,22,'education',0.00,NULL,'2025-09-26 10:37:16','pan','123456','help_docs/Rak5402_Screenshot 2024-05-09 214814.png','approved',NULL,NULL),(13,23,'education',0.00,NULL,'2025-09-27 23:34:37','aadhar','123456789','help_docs/Sek7996_Screenshot 2025-09-26 112012.png','approved',NULL,NULL),(14,24,'education',0.00,NULL,'2025-09-28 00:37:58','pan','123456','help_docs/Roh5402_Screenshot 2025-09-26 112012.png','approved',NULL,NULL),(15,25,'education',0.00,NULL,'2025-09-28 01:59:47','pan','123456','help_docs/Vik7996_Screenshot 2025-09-26 112012.png','pending',NULL,NULL),(16,26,'education',0.00,NULL,'2025-09-28 05:28:55','aadhar','123456789','help_docs/Jee799603_Screenshot 2024-05-09 214814.png','pending',NULL,NULL);
/*!40000 ALTER TABLE `beneficiaries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (1,'2025-09-21 20:15:16.283540','2','Staff Jee5402',2,'[]',8,1),(2,'2025-09-22 14:23:19.993361','1','Staff Aru3456',3,'',8,1);
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(3,'auth','group'),(2,'auth','permission'),(4,'auth','user'),(5,'contenttypes','contenttype'),(7,'core','beneficiary'),(12,'core','donor'),(11,'core','report'),(8,'core','staff'),(10,'core','transaction'),(9,'core','user'),(6,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2025-09-17 11:32:40.218229'),(2,'auth','0001_initial','2025-09-17 11:32:40.818854'),(3,'admin','0001_initial','2025-09-17 11:32:40.975044'),(4,'admin','0002_logentry_remove_auto_add','2025-09-17 11:32:40.981154'),(5,'admin','0003_logentry_add_action_flag_choices','2025-09-17 11:32:40.988657'),(6,'contenttypes','0002_remove_content_type_name','2025-09-17 11:32:41.100757'),(7,'auth','0002_alter_permission_name_max_length','2025-09-17 11:32:41.170193'),(8,'auth','0003_alter_user_email_max_length','2025-09-17 11:32:41.194536'),(9,'auth','0004_alter_user_username_opts','2025-09-17 11:32:41.202783'),(10,'auth','0005_alter_user_last_login_null','2025-09-17 11:32:41.265452'),(11,'auth','0006_require_contenttypes_0002','2025-09-17 11:32:41.269259'),(12,'auth','0007_alter_validators_add_error_messages','2025-09-17 11:32:41.274466'),(13,'auth','0008_alter_user_username_max_length','2025-09-17 11:32:41.337442'),(14,'auth','0009_alter_user_last_name_max_length','2025-09-17 11:32:41.405640'),(15,'auth','0010_alter_group_name_max_length','2025-09-17 11:32:41.425056'),(16,'auth','0011_update_proxy_permissions','2025-09-17 11:32:41.430798'),(17,'auth','0012_alter_user_first_name_max_length','2025-09-17 11:32:41.503812'),(18,'sessions','0001_initial','2025-09-17 11:32:41.546095'),(19,'core','0001_initial','2025-09-17 15:48:51.231407');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES ('09bi31yzr394k1m1ui14ts1lvfjo01ij','eyJ1c2VyX2lkIjoiVmlrNTQwMiIsInJvbGUiOiJEb25vciJ9:1v1S2x:cQXWhjQ8AT1lHGq11C_CyLZPeZ7kdYpGIBF7bU5ywZI','2025-09-24 16:28:47.518030'),('0fvevbta5vxwhz47ghu2agazzxmps7gz','.eJxVjEEKwjAQRe-StQTTtJmMS_eCNyiZZGKjJYG0XYh4d1soSLfvvf8_Ypm49imIi7hXBkQjTqKWkVdw5cwx-eTqe4W9W-ah_-fqyMj5F-dNhKfLjyJ9yXNNJLdE7naStxJ4vO7t4WBw07CuEcHEpsUzdZ1nUAAYsMNAKraAhrW1jdMWDfrWaUOBogILhF5pbBSJ7w9uMEP6:1v13or:z5bAvI1JfyTcNFlHfVrAv80XjmII9FHyUqRb7n1A7cQ','2025-09-23 14:36:37.267422'),('0ilzupjkqs2p9vjyuknk5od0fe0rr1n0','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v0tvU:J-z5S2RmPsUZ_jl1eNssyBjJ0HeGuru8Q-J4yFJlQco','2025-09-23 04:12:48.040510'),('0ngrqlk8r7csqmlyckzwvhuy0zu9xoxq','eyJ1c2VyX2lkIjoiUHJlNzk5NiIsInJvbGUiOiJCZW5lZmljaWFyeSJ9:1v0gMd:cmrzvncv1kPjy83LG4wEMrBVUJsGxcO_bWjOrpEaTLM','2025-09-22 13:43:55.377715'),('0oe38k16bud82mjq3oxd5g40apm6a057','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1v0K7a:OLVfK-POrKGSjV9mP15l70b8vq2jx7Ina4W9s8yXmd8','2025-09-21 13:58:54.766470'),('0vp3g5mkpc5cho3vp0rm0qs5r1weaa9c','eyJ1c2VyX2lkIjoiVmlrNTQwMiIsInJvbGUiOiJEb25vciJ9:1v2kjB:0RcBUUZ4YIhLmjTvJc7ticUgf2zWl7mTooL7cF9ar4Y','2025-09-28 06:37:45.560174'),('14mvuw190815z2z4t8yh9t5etwrnh5t5','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v2BF8:kCmT_uJQVQRfLMTLbDeOf3ouyd0_1bXoyEbdILF8QOQ','2025-09-26 16:44:22.219908'),('166kkeg4ev1wqx5nseb22mlslc4b6b39','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1uzutL:NBn9N1qYNdp1wLGQA9M7FOxk4L16_bQfI9cZCvF-OEc','2025-09-20 11:02:31.253842'),('16s7voqm8041uasw0e6i661lvdz5r9ot','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v0Ngw:bvoiwXnDro_amtFmfyeHJjJgVAGrOBlxTrJXXYCdW7c','2025-09-21 17:47:38.928885'),('199t04renw78zx4y7vpqehfrxw2k1m9h','eyJ1c2VyX2lkIjoiUHJlNzk5NiIsInJvbGUiOiJCZW5lZmljaWFyeSJ9:1v21yZ:A1y1YIqBZ5zw34bwNNG_tHDou6oXoOBexZejJYxcbZE','2025-09-26 06:50:39.545376'),('1ykc2haysghdqk2459keo62rcq7hqdec','eyJ1c2VyX2lkIjoiSmVlNTQwMjAxIiwicm9sZSI6IkRvbm9yIn0:1v1mJM:T8i6Y1BZcDuQVxXm9DIdJcavUNQfd-OLSly9EslS-wc','2025-09-25 14:07:04.766195'),('21cpcybm1g3k9izmj7ftx2o3b5u5r6ax','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v0MX3:5OxAjod9lgYXD89It0LtSxhogTScTKZmQzeLTG-QuQE','2025-09-21 16:33:21.732600'),('27gabbo43k4vw5zs8epsu6mba9tv6lxm','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1v0Mwt:doL-v_obwvUB-8LJQiPI9zJSV3uPZoLJODA6IQDDry0','2025-09-21 17:00:03.924077'),('2s08fuuudwe0lqv7nc8dqrnq3m0e5v38','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v15ID:0YlbQf6je2AHB8ve4c2Gfs-L25Dm4ys40ojETa6_Qyg','2025-09-23 16:11:01.386048'),('36va4hyoh6hhsewixjgo3whkxyel5asl','eyJ1c2VyX2lkIjoiVmlrNTQwMiIsInJvbGUiOiJEb25vciJ9:1v1peA:I-2m7K2_amRN2xqL0X_fn_GJxKSMlkHF3dZXFrFbqww','2025-09-25 17:40:46.072832'),('37r7w65aj05pjoxpswduwbbi2k710t4b','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v17JA:ctqPAB_VVrPdGP63H1JvOJb4SGF1DzchMOy96m3UgCU','2025-09-23 18:20:08.578072'),('3f0nh33k5ag87e9193rvza0stup44eie','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v25CQ:JhDabwT-LK4au7yNqlmDJxnWTTd6z6CPkpgupdbjAcQ','2025-09-26 10:17:10.825451'),('3neob7807d5ctf6090bt1jfp1dm9zkdw','eyJ1c2VyX2lkIjoiVmlrNTQwMiIsInJvbGUiOiJEb25vciJ9:1v1QgG:qWreNlh5LBPARsEdALHYG_pQ08XJUmGFou2--PfDPOc','2025-09-24 15:01:16.983194'),('3z7slkp7ttupwed8c2bo569insoqe577','eyJ1c2VyX2lkIjoiVmlrNTQwMiIsInJvbGUiOiJEb25vciJ9:1v1fXO:BKroY6kIRT4wIA9vXTLoIiMpps6hLjpzJ1FGwU6d4L0','2025-09-25 06:53:06.483537'),('47ssqd9zf15krhd700ebdj5jvyb1q8x6','eyJ1c2VyX2lkIjoiVmlrNTQwMiIsInJvbGUiOiJEb25vciJ9:1v1UVO:URiMfEi6qqE4jtxGAQuQZV7HpZWPJDSZaLht3wCyjGA','2025-09-24 19:06:18.345026'),('4c4hhfl6c1z9jwx7b7nqjvm46gd8zd4w','.eJxVjMsKwjAQRf8lawnNO-PSpeDKDygzycRWpYE-VuK_20JBurznnns_Ypl4bPsszuLK7GyjxUmM9c0ruM9YyhpbXOau_YvqyAjTi4etyE8cHlWmOsxjT3JT5N5O8lYzvy-7ezjocOrWNUDwRVtoyLnEQYUAGRxkUsUG8Gxi1GgieEgWjadMRYUYCJIyoBWJ7w9oSUFm:1v0hPk:J4IZs3EiNuDe6CBU4dPbQPDTGOISrubbCBzDyc4AQgY','2025-09-22 14:51:12.014283'),('4pmof0l78gmbeqs8ffx75jblnzjzhlgf','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1uyvV8:eQaUUFWXj0qnxx3JV4jYu5kPdZ1bVXgsnMY2OLpJ9E0','2025-09-17 17:29:26.086119'),('56j41wep35foiu2k3kbj7r6ghmjpiqch','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v0eLV:MyPTM6o_YCvgfi4phOjkoLHaNfbSWXiBOPGwlnFYgew','2025-09-22 11:34:37.438927'),('57lckab34rz9gill078vr68x5wiin1h5','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1uzw62:DfIq95TZWIy_uPDcbYlwr9TyIzU-TC_kXLVHKOBmlmA','2025-09-20 12:19:42.760841'),('5c7c08cvvuvw33mykjgnmv8ird735ucc','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v0hnj:OaNhEuRJ80UBhbS4ueFVssothJeIBYNKrHpXbV6z_Yk','2025-09-22 15:15:59.245725'),('5hxzgcy37oax9hm3cqispnpxfwmd0n30','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1v0PsV:jX_6sxiyKry1l6cSWdZSB_VDfecsLn4l8TshINFUTow','2025-09-21 20:07:43.204071'),('5q13gn657qdld90tnsi98rvhiq6a59wm','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1uzczl:m4LZWSUHb_uOsdPKyStaH0fYXZSmyyZqKXqvAPxQccw','2025-09-19 15:55:57.074572'),('5x49ztwb956qcl4ybgonub9tejo9ujap','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v0kHn:J5nqgQHzXZOizIO_PR8v2CHD9LL9jeBdxszMI_N9Lq0','2025-09-22 17:55:11.616756'),('5xsvdlud5qsokf8n4neuzv822mi34aja','eyJ1c2VyX2lkIjoiSmVlNTQwMjAxIiwicm9sZSI6IkRvbm9yIn0:1v2E4L:fefY6rLkxQTD36FlX1IOKnOix5ZrzQ_aONmzKQqhFk8','2025-09-26 19:45:25.985919'),('6fkx5r92ooum0w4bq7ez2fhp0iialvmu','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1v0Pvk:lqdSL-nvaZnIfItjX0XOBIH6V71ILX1-QWdKp91owjU','2025-09-21 20:11:04.293233'),('6r8pf04572q6luwfjung0ydmz0ytefxx','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v0NsZ:4DfOM5S-DYKLHicAOVcIvEBC_MqM__fcM9_mn_SZjc8','2025-09-21 17:59:39.338179'),('721vg39t8rcrv08qrybwc877k33om277','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v0gwh:QxnTIDr952YNtwXCKp-MGWnzbmQJXfqfZLJ-BKu0CZ0','2025-09-22 14:21:11.940124'),('777f52o8dd4s46ms70s6lkhr8paar2xi','eyJ1c2VyX2lkIjoiVmlrNTQwMiIsInJvbGUiOiJEb25vciJ9:1v1Sve:xnlClIDfmEKwh5vdx9qslWD27LKvtszAbvLNVJVhQGw','2025-09-24 17:25:18.309994'),('7g5yjsmcy1qs26s6rs4dm21v9t0rqcjv','eyJ1c2VyX2lkIjoiSmVlNTQwMjAxIiwicm9sZSI6IkRvbm9yIn0:1v1Iro:QQyNdN963evKaKxYmiAduLay0xzUoz27ZhArXkp4B6Y','2025-09-24 06:40:40.524854'),('7sgvpjh1ihrhyxz4udm7ib14sf1q6y8h','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v28nZ:TWggXq3aCxm_6xbYR_g9DAsEimZpazFTrgVWhrx04zI','2025-09-26 14:07:45.683851'),('7uuywp9421a1qkxqo69sm10v8ps32m9p','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v2BqQ:SIVB3jejtlOAaeEO0VF4uvA1dvzNJXWZPW8R0UXLBgU','2025-09-26 17:22:54.790640'),('7xp3yj2v9794f92xgk2m263o17c3dc60','eyJ1c2VyX2lkIjoiVmlrNTQwMiIsInJvbGUiOiJEb25vciJ9:1v1ovW:hmRqlu7o4ABV2Aftc5DJs54VA2ijpdoL3wdPUgc4hQg','2025-09-25 16:54:38.578984'),('8n1fuz075k06i4mhhovfzlr22vqovarp','eyJ1c2VyX2lkIjoiSmVlNTQwMjAxIiwicm9sZSI6IkRvbm9yIn0:1v1NsS:6nO2GzmxW4s_lkYK8hvVCMqbTMQnIaiPFr9BpzpropU','2025-09-24 12:01:40.289019'),('8xixg56y9rzp00t2xk4zt7zw2ec5n2hq','eyJ1c2VyX2lkIjoiSmF5Nzk5NiIsInJvbGUiOiJEb25vciJ9:1uzhMK:dVjCpj6p-t-u1S4iXDgXW2iUzyXY_qqjK10t2HXYcnM','2025-09-19 20:35:32.029424'),('9hq7c0vkkplsggztzrd78d87m82dmdsg','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v0PfH:WcRCclBKqy9JlDuN5s9s_B79b0-mYGhYVbyJ5gvVtKY','2025-09-21 19:54:03.194371'),('9ixg1x2qlky6130463si74q0jxs51a42','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v2FAe:2finamEjGXToN2PbgyZqeLEbwAU6EwMzu65MNIf91Vc','2025-09-26 20:56:00.401009'),('9s3u9xveskxys8xmtttwlotvqc7buvw2','eyJ1c2VyX2lkIjoiSmVlNTQwMjAxIiwicm9sZSI6IkRvbm9yIn0:1v21El:DV0-DJ7dT-SjztRix6qifmAOnIyGtCx_4QAM6W4N3Ww','2025-09-26 06:03:19.529967'),('anpycpt5wy8bi33deo49gcdn59sw3uqo','eyJ1c2VyX2lkIjoiUHJlNzk5NiIsInJvbGUiOiJCZW5lZmljaWFyeSJ9:1v0i1H:na8S4YyUUcGQno5ftcZYJxAJwoXIFRzTK8KPOlDbIdk','2025-09-22 15:29:59.127003'),('bdcnhjs38nuzudlbsebbp745kizmww95','eyJ1c2VyX2lkIjoiSmVlNTQwMjAxIiwicm9sZSI6IkRvbm9yIn0:1v1eDh:7ppRa5q3dqrbkpJAjmQAY7jN2xHQ4yiwLaSi567AQPQ','2025-09-25 05:28:41.404676'),('bmvoeadrxq9vkrvsx7fdtuswi75dwq47','eyJ1c2VyX2lkIjoiUHJlNzk5NiIsInJvbGUiOiJCZW5lZmljaWFyeSJ9:1v0zpE:qmjF1vibnzlRoNwY3ZDmMHoYUuLlYXIPcr9ozRVz_Ow','2025-09-23 10:20:44.576795'),('bze9s8cj871212orakx6mczqd6ble5ks','eyJ1c2VyX2lkIjoiVmlrNTQwMiIsInJvbGUiOiJEb25vciJ9:1v1jyf:zD_4J4Ux1cLjiO46bBS3oFQ__-GRr851sEhVzc0dHow','2025-09-25 11:37:33.767968'),('cjedozauggon8jixqk1vd86mchcx297g','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v25Jm:me4qPyQgQnp5guOIx6CRjo6XHoJ5gA0nDbZjb_VjqKg','2025-09-26 10:24:46.817427'),('ckyxeb1weva0hkhg5m0bvtpow3rg25gq','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1uzpS5:5QB-oaacCBPG1o_GaX6y3xtXPjFCNzo5UOf6znPW2_4','2025-09-20 05:14:01.222518'),('cvepp8yze74r9bqcrihwlzxmu10zp428','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1uz5ht:6q50TXXQ99U-dNPjLK4qIHUW5lisaylSzutNGL7HdLQ','2025-09-18 04:23:17.334841'),('d2f2qkx6yym1iapk9i0u2b7aqrh456e5','eyJ1c2VyX2lkIjoiVmlrNTQwMiIsInJvbGUiOiJEb25vciJ9:1v1jZC:ImqRQvK6pdsjyOnu2k8TE7Y6xB56imQnHw4054LTD-o','2025-09-25 11:11:14.772443'),('dqskd9nxft3lrxy8m94asgfyrn9ssnkx','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v0PhU:NJ5ZAjzgybwsCHBgj3WOjSZOnYPrz1QV5RlPRkUKRq0','2025-09-21 19:56:20.792969'),('e3t1ih5ptra8szut4gi8topxaxi26m5d','eyJ1c2VyX2lkIjoiSmVlNTQwMjAxIiwicm9sZSI6IkRvbm9yIn0:1v1g1Q:7CRI-QjaMls1HVym5SMMvN5toTtnj3R8nfMxYHvpIV8','2025-09-25 07:24:08.285318'),('e41177bm36v6fcl6xerchd89jp5stvrn','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v0Q5k:GxeyhrFmkaORU1He8oocPu_U8fke_b0sdNhrv-09Tmg','2025-09-21 20:21:24.044778'),('e4gfbf5o36dhiqivnwpt27jutpd2798y','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v0QTR:2WuRe1t6CIItLefB-jm5ossotFlIKfWfYNlaQtkMpV4','2025-09-21 20:45:53.157794'),('e5pl7w87kdek18z5c3oalpn0ps0b3gsd','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1uzvLS:kXybAfYWZu317weh4LjpzE-zrYeliVXjAPaT1FtSmd8','2025-09-20 11:31:34.339831'),('ezj5czl5whrz4an3n07ocitu0f4qc5ry','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v27CN:2ZJwhvr94EOBWf-qwdWhXGSejJ82odC8a8lNnEU3Wp4','2025-09-26 12:25:15.183123'),('f3oswhsm7347ctbdm21agecje0n85569','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v0NH9:dbehqDmZqtNbqIMBAKh3oYyU0WLlR9EJWgTnWyvRgZM','2025-09-21 17:20:59.353817'),('f8ehuwsdb8sp3lw1bbjhqoeyxojrl8iv','eyJ1c2VyX2lkIjoiVmlrNTQwMiIsInJvbGUiOiJEb25vciJ9:1v1lhz:haZif9plZrV3BntfpVynmT-YohsT-UsAEucgF4MG4m8','2025-09-25 13:28:27.498854'),('g0e2ku9p49jax3jzdneoclq4il9y1ag8','.eJxVjEEKwjAQRe-StQTTtJmMS_eCNyiZZGKjJYG0XYh4d1soSLfvvf8_Ypm49imIi7hXBkQjTqKWkVdw5cwx-eTqe4W9W-ah_-fqyMj5F-dNhKfLjyJ9yXNNJLdE7naStxJ4vO7t4WBw07CuEcHEpsUzdZ1nUAAYsMNAKraAhrW1jdMWDfrWaUOBogILhF5pbBSJ7w9uMEP6:1v137x:DSGDw5KuT_wrqLExs7CRIG9bpnWpdwsWccKsKpOPj6A','2025-09-23 13:52:17.193448'),('gnz2jgephskepzr8je16gyatixghhomz','eyJ1c2VyX2lkIjoiSmVlNTQwMjAxIiwicm9sZSI6IkRvbm9yIn0:1v2DhH:S6SydKcU_Yd9YYZTvO0ZxeFdZQl711112ZbXYVs0RxQ','2025-09-26 19:21:35.722817'),('h6to9956c4xtk5p0b71g7sxajbodkl69','eyJ1c2VyX2lkIjoiSmVlNTQwMjAxIiwicm9sZSI6IkRvbm9yIn0:1v1Vqb:iQ4XHqIfZh9G9vv2fWucy3zUQvnMVmaYIgKQF0R-9t4','2025-09-24 20:32:17.389781'),('higsmhxr933hi7if33ddebjjzf3gjefa','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1uzhGP:8yPKsXmu6ypx6LpHJIBWSVOj68hSyfJPjE4IYlOXIXw','2025-09-19 20:29:25.761520'),('hmu27pfdeckrrfmcu5ese3j087iygiad','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v16hF:7APpLt5-A4o573ukW0cJydlIfTe-KqRgAsvy7dlHzrg','2025-09-23 17:40:57.616238'),('hneftvy6ur0530ddlc9j2dy1oxfxdk36','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1v0PsD:vopfA4OJI2v-wEvkH_2ZifSiJvzpZMHFxDwAdx9NkZA','2025-09-21 20:07:25.226076'),('i63pkiopgqepkckcgiopd2du9oyitr59','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v2nRL:6j5PDe50Ga-0H6EkYoz5LUYFvlt5MHymc3jDZqfYtAg','2025-09-28 09:31:31.408616'),('idybf31hbinrviau4ugvwonmntwi9vtm','eyJ1c2VyX2lkIjoiSmVlNTQwMjAxIiwicm9sZSI6IkRvbm9yIn0:1v1rH5:47DKtMEcSj5tCxz1rtKTxfnzwSULU7RprgMGCjKoaQk','2025-09-25 19:25:03.727799'),('igu7zbhvnkja497krq73dhi27dfsltnw','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v0Pfr:7XdvsP-gBuAdfrccPH87xf1HzDIcGWglRsE5OI-G4lw','2025-09-21 19:54:39.520515'),('inmob717840wt08ivojfc80mhi34sx6g','eyJ1c2VyX2lkIjoiSmVlNTQwMjAxIiwicm9sZSI6IkRvbm9yIn0:1v1IQ1:Wtyzb9x_ndJ9u7DEzgb37vkNh5O_JMP1RD548l22QjU','2025-09-24 06:11:57.474121'),('iu47os2a4qbw75fw226osps9s6qnpdwh','eyJ1c2VyX2lkIjoiSmVlNTQwMjAxIiwicm9sZSI6IkRvbm9yIn0:1v1qez:OkfQloZns3caGYlNUI6XUcb0sYjuUhn9JWylKuT0MMk','2025-09-25 18:45:41.711445'),('k0b36x9qz86qyclyh74xdx964xmlgjok','eyJ1c2VyX2lkIjoiSmVlNTQwMjAxIiwicm9sZSI6IkRvbm9yIn0:1v1Pg1:dRuxBdXgjqkwEosRIZ_r3tfq5K9IxcB6IBc1jkod_34','2025-09-24 13:56:57.331739'),('k1493pp0d28yjtlt9aj343585ftn72si','eyJ1c2VyX2lkIjoiVmlrNTQwMiIsInJvbGUiOiJEb25vciJ9:1v1hjJ:xsrFl5gzqNEiEkQOZc2bCOswMJF7v3tcd-q6V_Eaxow','2025-09-25 09:13:33.911761'),('k8irljut4tbvtfdlwq0rq5mutwfe7lmq','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1uzwIc:Okh0xsNAPkbiUYhZ7Aw5nBhpB3xYPOXzGcdIVYOtPvU','2025-09-20 12:32:42.312278'),('kdk7z206pc3dmob875azg8xnsbqg48ut','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v28np:fzmq37DBzKMLd6qdjDL5Us4kLYgRnECJvIoWwpj9fvs','2025-09-26 14:08:01.739846'),('kg6fncbcf1ya1qqdlpdlyhx1vmq9mbm5','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1uzvmv:Of1bb9HYvL1V0lep7DL_z_I1wAPACOGLh8GS62Bov9A','2025-09-20 11:59:57.812423'),('kzwj72ndk1h9klnrr6sydqtj5wxble0z','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v0PEI:nxCFf28-8XERla4RJr4hjkkszH3F47dHVA7M1voZm10','2025-09-21 19:26:10.419139'),('l16djwssaj9hc17eg868il8pnke4yurb','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1uzrhs:J-0G8PbEOkIZ8n3Z_dG2YnBco-rsCjM2MXFqK6Zb1e4','2025-09-20 07:38:28.608851'),('lw8v3r17v6re2wy7pd5lnu2ict59ndp2','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v24dT:hM_BGSeSaLpUW53hkIxSvoN_IwDJmfA8tB_nml0AafU','2025-09-26 09:41:03.239246'),('lxxzcko2f8oma3eozhmb4xuvohaa2v66','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1uyqTg:kPeswuc_OC7HRllaII7bvIHfCoRgyud5xLsTKsK_Jd8','2025-09-17 12:07:36.175526'),('mwgae01ojolafveqjywl9u3pacal3mcg','eyJ1c2VyX2lkIjoiSmVlNTQwMjAxIiwicm9sZSI6IkRvbm9yIn0:1v1NLU:Fy_4qREy37Q09wvvIsjurkg0n9jbcNzxUi1PIKZ9otk','2025-09-24 11:27:36.117948'),('n1321gyr3k98abshnkn1neuovbh54ewm','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1uzvrP:qUVkVisdGDM-bnxxFkgXV8rAnCOfIypRfAaryB2x-rA','2025-09-20 12:04:35.391908'),('n1w8qtt33sxvlvru4zv4jva2tr8rwma9','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v28p2:H0RTEoE4amoEMLNJCfvjGj-ZCrFE6BNCVQ-hMzkYFB4','2025-09-26 14:09:16.185298'),('n5urh7bckvm5rvots75xonzwq3i9s6ls','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1uzeJc:966zj-eAIRwxxJt81ziTb1SLNJTR8SKSyV4AayebL3c','2025-09-19 17:20:32.113298'),('n67mddrpqhtyztau6c7yk735qjluvck4','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1v1HY3:881m805Nrn17YIbzc5-L1m9ksjtqaMXAD7jZrmZo9hI','2025-09-24 05:16:11.368738'),('nm39pi9t41hp78bv0raetvp7q6viaic6','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v0M65:se1f8h0CzSdyWwYnv6EOetUW6BaWp55eIPScEWU22qg','2025-09-21 16:05:29.435701'),('o2u4zvfpb0h74togrcp60zaktwzotk4h','eyJ1c2VyX2lkIjoiVmlrNTQwMiIsInJvbGUiOiJEb25vciJ9:1v1Tm7:DR_SH3e1JAnZrPQkVXYk6KBMVdetuU8ZJnGKdAUE_lM','2025-09-24 18:19:31.562176'),('o9qe3ffcb4agj8gpz22vwqrrt3an73gg','eyJ1c2VyX2lkIjoiUHJlNzk5NiIsInJvbGUiOiJCZW5lZmljaWFyeSJ9:1v10lT:uIA5yPjWjVxdRlUU-6IZhUUwnDo2-ZcGH1rbSva8Cac','2025-09-23 11:20:55.251948'),('ot3dnha5vnmgp0ka6lzdy30gtdowo5u5','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v0QXl:9MZodO2INP4pIRWe-y7GwRH5ax6FwUJbCE5nEqngF24','2025-09-21 20:50:21.595732'),('p0yc1r24h6du7om6iexphphwnmslnasy','.eJxVjMsKgzAURP8l6xLMO7fL4qrQb5Dc5FptJYGoq9J_r4JQXM6ZM_Nh60y1GxO7sjuR0Y1sBLuwWibaUFtyqVvswroM3V8VZ4YhvinvRXqF_Cw8lrzUEfmu8KOd-aMkmm6HezoYwjxsawBne6mhQWMiOeEcJDCQUPTagSXlvQzKg4Wog7KYsBfOO4QoFEiB7PsDxM9B1Q:1v21Yl:hizPSsJou-WA0ZaBqInmkxlnsm0umdBWOlCEuHzbbpc','2025-09-26 06:23:59.498469'),('p3oismzku1zk2svkiiir999qno4n5kqt','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1v0Ps3:hfF3ldV-B_FqV7TfWcw6Y3F0vRkAmaSlICjTMMPNaYc','2025-09-21 20:07:15.151447'),('pw9hz8dk1zp3wp14p83zf0i0gahuxcnf','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1uzgjj:xzaPZDWb69Tqu3sYEna0A80U4Z88yTxoaIxXCKD17CY','2025-09-19 19:55:39.441024'),('qda55l3zpo0dnptm2v6krajnkyc53dxn','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v0Mt5:a-g2-au8NoKIDmK09wLWCUa3RTTPKW6gzQzZWrNtEr8','2025-09-21 16:56:07.986980'),('qnp60yhr90rnpepjw0ql5z6hyj591jgb','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v17ku:dEPXDCIAOCG27ULaU5dP23pQXtebFjsfZKIJr5bquqc','2025-09-23 18:48:48.220290'),('qo2tj7cvbq98offcnfqii1cg17pkq8yj','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v2EZe:U99bzj-ge1vtgP-NZO8lv9tnqZsecsbNYlDAd7hTqvs','2025-09-26 20:17:46.423109'),('r3ly6fu5k80efu7swgfbsee0wxz52qis','eyJ1c2VyX2lkIjoiVmlrNTQwMiIsInJvbGUiOiJEb25vciJ9:1v1Q2b:ZFLZ1nwJvPLWo0yTkLEg1TxpGSnv2IF6iogwevuzjTw','2025-09-24 14:20:17.851694'),('rdu5o172r03g8gnin7a9ww2lq37fq9zq','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1uzwFc:k2gQ21kcjPZ_1xYma65POX4FIMZZIJ-UcCqNKiVdgT8','2025-09-20 12:29:36.605074'),('rgfx81rfcqpcve4h5e29v33qg59e7lrf','eyJ1c2VyX2lkIjoiSmVlNTQwMjAxIiwicm9sZSI6IkRvbm9yIn0:1v1miY:yrBbM7oI01LZE5HBEghE3s_lWtR9O5yN9tj6O2d7gYU','2025-09-25 14:33:06.721965'),('s82c25qesmkmek9julbs45t7woakodmr','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v25Rk:ejFJvDciqZa0e1KpSbSjZxXH9ZKRCyJLm44D7M37VRc','2025-09-26 10:33:00.330306'),('shk4r3vyqll0y8h5n64wnopnkzwqzhxg','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1uyuPF:9ch7lRpXjwngdr0aUife8iXNn_sCp9KkcePiphRQHo0','2025-09-17 16:19:17.307261'),('swpn2tfl3zbipi87j3thrvgtl5r6abki','eyJ1c2VyX2lkIjoiUmFrNTQwMiIsInJvbGUiOiJCZW5lZmljaWFyeSJ9:1v2aKr:GdwFVDPCL01mUdU2HF2dW3nlOwWsVnHU_ii0ktK7muE','2025-09-27 19:31:57.196573'),('syonct9jgxs8qhktf5jvmz0mulxuj4yd','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v25FQ:nzbC-QC_zsE0MyOHGN8yg7w2b2bd-2iPWy5C3OVPGp8','2025-09-26 10:20:16.922852'),('t5ihd20ilukove3i3hvi6bq1b57st6dz','eyJ1c2VyX2lkIjoiUHJlNzk5NiIsInJvbGUiOiJCZW5lZmljaWFyeSJ9:1v0vhZ:vFUvJY8mNlhdahXdcxXTFz99VXhlTcTj5wy0UdBPF8M','2025-09-23 06:06:33.854245'),('tr6t1j55zdoextoj4yqvrr7kvnrfo1df','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v15ve:Z-CDXxaEOfvpiPWdNzI56pNMsJ4vK0jD4qsaL4ywSi4','2025-09-23 16:51:46.887720'),('tv4e6c1f7y5us5rrpyq6l7lyyafqcdud','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1uzhAM:_P84JNQl9JHOssEhubh7JCQ1UwtC0MyFWbZaJepXvvY','2025-09-19 20:23:10.129276'),('uhk7uu8wg95apnaenqrh8tjugbyotb7h','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1v2msM:vU9oiiP9lYmbyVUMPE97k9pnn8aAQ6pTuNHBDbORcbw','2025-09-28 08:55:22.702672'),('v916g2dvfeckwhstms4bow4gnq4osdb7','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v0gIE:D0oM7LbNm9l0yCek1BalaWwyLeDuMkCwXpyeeectZYc','2025-09-22 13:39:22.615390'),('vfc1y3rx7wg2iogjw3iodh6yo3qpnvi2','eyJ1c2VyX2lkIjoiUnVwNTQwMiIsInJvbGUiOiJCZW5lZmljaWFyeSJ9:1v2Qgg:En2aZvbxjZpKXwfxazT32IdIlwQbPTMQfFeNOe2aMvw','2025-09-27 09:13:50.121473'),('vvnnvsrtgz7889q6tenplxbcfojsbwto','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1v0PDg:zvnn7EBQh7eqaPlHVa-VmZUkeV9hmmV99oFAcsOXt6Y','2025-09-21 19:25:32.204514'),('w27fk5gta38p78evfg6gpsqle92fvjgv','eyJ1c2VyX2lkIjoiSmVlNTQwMjAxIiwicm9sZSI6IkRvbm9yIn0:1v2h4x:MsNNbXSUOJPAPLhgajGltvrazVdhgTozROjs_9vjaVA','2025-09-28 02:43:59.677932'),('w326kmhwh8ik9rijni19z76i5gwx09sg','eyJ1c2VyX2lkIjoiUHJlNzk5NiIsInJvbGUiOiJCZW5lZmljaWFyeSJ9:1v10DR:FAEFlXgxKm40kb5x5CnxkhLaf_NehFyabreve--Gsss','2025-09-23 10:45:45.171648'),('w6s6clk35j1pkeqnk0bp07ohvx0n48ug','eyJ1c2VyX2lkIjoiUHJlNzk5NiIsInJvbGUiOiJCZW5lZmljaWFyeSJ9:1v0My3:yshxppkNgTyK9MrA1lPhQ29AA9R6mRNf5S_CXdREteo','2025-09-21 17:01:15.591704'),('wud579oev7avc0p2zjzysyyjohfukkgt','eyJ1c2VyX2lkIjoiVmlrNTQwMiIsInJvbGUiOiJEb25vciJ9:1v1hKB:i2_aJq-KXNH7F_i0eXrTQT_TdYBy7sTuMfTb259frwY','2025-09-25 08:47:35.808589'),('x4400tz3hww9nuk61olmcir2w21hiqf1','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1v0QSd:ZBh8n71wQOK3EwLlMswsL5S94PpBEOMLRebN1Gn8JkU','2025-09-21 20:45:03.768517'),('xbgok0zcy03sh797ounot41ciwpaf2kf','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1v0Ns1:pZiFX7axHU6t2Tt7XC2mfHBvdl7dzQ6U4Bq0W7plLK8','2025-09-21 17:59:05.525620'),('xfg053vh0p3odctbjz6t7zxe08p9or4u','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v0QHI:gETFlLGuBUgRXs3wtDcRE1yxkRzTFia0TA-iGQRWmiU','2025-09-21 20:33:20.734273'),('xl1hzi01fhzz20fuwxmv9zym19m3ygzc','eyJ1c2VyX2lkIjoiUHJlNzk5NiIsInJvbGUiOiJCZW5lZmljaWFyeSJ9:1v0gxF:AQEO7vcXI1_Yz_xSYXEHtOPsEjV20YJAuGNGBMXw8OY','2025-09-22 14:21:45.791204'),('xla2lqh7wz0ppphz590hj0ig4hwvym64','eyJ1c2VyX2lkIjoiUHJlNzk5NiIsInJvbGUiOiJCZW5lZmljaWFyeSJ9:1v11Jx:nPCdwXtBrDFuiTEBb0OHZWRib_LcPjI6FwKHvksUrX8','2025-09-23 11:56:33.536572'),('xr3st0tuazftc3mr6y7qbyq0mv1dhapp','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1uysXv:hh83nEfdFzfi_U4rZ8-NQFyc2l_h5ycu2msMXtKrwtM','2025-09-17 14:20:07.858706'),('y48tlln0log4mopgm7454et6x2veonaa','eyJ1c2VyX2lkIjoiSmVlNTQwMjAxIiwicm9sZSI6IkRvbm9yIn0:1v20hC:l8DQZ_EgJEEavD7mAe4bpj1vEXVigKRHz2hDRK2cm68','2025-09-26 05:28:38.281395'),('y61ufwwp13ytdjaeu65934rngc1swiap','eyJ1c2VyX2lkIjoiSmVlNTQwMjAxIiwicm9sZSI6IkRvbm9yIn0:1v1qK2:9XfcV5mNQ9LE9Soz1ZeYc2J2qmIMzn-9AihJFRIRnkk','2025-09-25 18:24:02.185820'),('ydkb6y2tzq5zwzdj1gd3mq9yxq9180qj','eyJ1c2VyX2lkIjoiUHJlNzk5NiIsInJvbGUiOiJCZW5lZmljaWFyeSJ9:1v0guo:3y8sSBgycluhhV0qldWEUmf_w7cjENGxSXBK3-sRWZQ','2025-09-22 14:19:14.272375'),('ye68vqukpctcvm0n2a4wrwrckcm0823t','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v25LI:_mC52ypWFaPOpntQAATicHHvJDnapHWEX9wzzVt2V3g','2025-09-26 10:26:20.393614'),('yjqc9qrjffe70ter6ugmu2r3pjt11hpw','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1v0Prv:qzeSzmpvtfFgPZwFSX4AHnw-9tlTJs9LwJfmeY9ZlTE','2025-09-21 20:07:07.725567'),('yo98qoymyld6si1k1ikczvbusbbuj0ju','eyJ1c2VyX2lkIjoiSmVlNTQwMjAxIiwicm9sZSI6IkRvbm9yIn0:1v1P1F:d83sKg7ODADba4BwP1tgz66LMC9Kn63KjXL3VE8Hrtg','2025-09-24 13:14:49.748382'),('yopbdqcakxa5xwsbn3h58gkpfy8evltx','eyJ1c2VyX2lkIjoiUHJlNzk5NiIsInJvbGUiOiJCZW5lZmljaWFyeSJ9:1v0hHw:YqgX0OqZknIcmxKUs42VBZTmX7wONQW2qWnJVgiUEDk','2025-09-22 14:43:08.436478'),('ys5ctpitkv16j6bqr1foa4p3bpyk2f7y','.eJxVjDsOwjAQBe_iGln4u15K-pzB8vqDA8iW4qRC3B0ipYD2zcx7MR-2tfpt5MXPiV2YYKffjUJ85LaDdA_t1nnsbV1m4rvCDzr41FN-Xg_376CGUb81ItgiNZ7JmJhBAGBCg4lE0YA2K-dkUA4tRh2UpURFgAPCKBRKQez9AcEzNxo:1uzhH1:8RiU8sL1sePyjvVp_E3CfHz8IZNurkpb1RUnUZYol8I','2025-09-19 20:30:03.733655'),('yulb10kqtmej1bij3sokeg5wowrc96y4','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v25Mu:JreE-d6oqzHkogl7QTFUm9nvr_Cr4XCqNuH-qfL9o_0','2025-09-26 10:28:00.623355'),('z0s74gmg7laz7fj9kdyup6d54z1mwf4l','eyJ1c2VyX2lkIjoiSmVlNTQwMiIsInJvbGUiOiJTdGFmZiJ9:1v1HaT:xQFdpbrQfw6opa6LqTsCazGOHIDGH4PgQOhzJQEBLJU','2025-09-24 05:18:41.832030'),('z0vjaxxna4v1pq90uve5vtljt0wj136o','eyJ1c2VyX2lkIjoiUHJlNzk5NiIsInJvbGUiOiJCZW5lZmljaWFyeSJ9:1v0MyC:lKloi_nSAxIyhtD1VvdkxCM1PPxXhHkKrHUMU0R29Fs','2025-09-21 17:01:24.257371');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `donors`
--

DROP TABLE IF EXISTS `donors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donors` (
  `donor_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `occupation` varchar(100) NOT NULL,
  PRIMARY KEY (`donor_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `donors_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `donors`
--

LOCK TABLES `donors` WRITE;
/*!40000 ALTER TABLE `donors` DISABLE KEYS */;
INSERT INTO `donors` VALUES (1,5,'Engineer'),(2,9,'service'),(3,12,'service'),(4,14,'service'),(5,27,'service');
/*!40000 ALTER TABLE `donors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `general_donation_allocations`
--

DROP TABLE IF EXISTS `general_donation_allocations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `general_donation_allocations` (
  `allocation_id` int NOT NULL AUTO_INCREMENT,
  `transaction_id` int NOT NULL,
  `beneficiary_id` int NOT NULL,
  `handled_by_id` int DEFAULT NULL,
  `allocated_amount` decimal(10,2) NOT NULL,
  `allocated_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`allocation_id`),
  KEY `fk_gda_transaction` (`transaction_id`),
  KEY `fk_gda_beneficiary` (`beneficiary_id`),
  KEY `fk_gda_staff` (`handled_by_id`),
  CONSTRAINT `fk_gda_beneficiary` FOREIGN KEY (`beneficiary_id`) REFERENCES `beneficiaries` (`beneficiary_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_gda_staff` FOREIGN KEY (`handled_by_id`) REFERENCES `staff` (`staff_id`) ON DELETE SET NULL,
  CONSTRAINT `fk_gda_transaction` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`transaction_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `general_donation_allocations`
--

LOCK TABLES `general_donation_allocations` WRITE;
/*!40000 ALTER TABLE `general_donation_allocations` DISABLE KEYS */;
INSERT INTO `general_donation_allocations` VALUES (1,24,12,2,100.00,'2025-09-26 17:09:58'),(2,24,12,2,100.00,'2025-09-26 17:10:47'),(3,24,12,2,100.00,'2025-09-26 17:17:07'),(4,25,12,2,884.00,'2025-09-26 17:17:07'),(5,26,12,2,19.00,'2025-09-26 17:17:07'),(6,24,7,2,100.00,'2025-09-27 05:52:58'),(7,25,7,2,884.00,'2025-09-27 05:52:58'),(8,26,7,2,3016.00,'2025-09-27 05:52:58'),(9,24,9,2,100.00,'2025-09-27 08:39:48'),(10,25,9,2,884.00,'2025-09-27 08:39:48'),(11,26,9,2,5016.00,'2025-09-27 08:39:48'),(12,24,12,2,100.00,'2025-09-27 19:11:37'),(13,25,12,2,598.00,'2025-09-27 19:11:37'),(14,24,9,2,100.00,'2025-09-28 07:38:29'),(15,25,9,2,286.00,'2025-09-28 07:38:29'),(16,26,9,2,314.00,'2025-09-28 07:38:29');
/*!40000 ALTER TABLE `general_donation_allocations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `help_requests`
--

DROP TABLE IF EXISTS `help_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `help_requests` (
  `request_id` int NOT NULL AUTO_INCREMENT,
  `beneficiary_id` int NOT NULL,
  `category_of_help` enum('education','medical') NOT NULL DEFAULT 'education',
  `description` text NOT NULL,
  `money_required` decimal(10,2) NOT NULL DEFAULT '0.00',
  `document` varchar(255) DEFAULT NULL,
  `status` enum('pending','approved','rejected','fulfilled') DEFAULT NULL,
  `submitted_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `verified_by` int DEFAULT NULL,
  `verification_date` datetime DEFAULT NULL,
  PRIMARY KEY (`request_id`),
  KEY `fk_helprequest_beneficiary` (`beneficiary_id`),
  KEY `fk_helprequest_staff` (`verified_by`),
  CONSTRAINT `fk_helprequest_beneficiary` FOREIGN KEY (`beneficiary_id`) REFERENCES `beneficiaries` (`beneficiary_id`),
  CONSTRAINT `fk_helprequest_staff` FOREIGN KEY (`verified_by`) REFERENCES `staff` (`staff_id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `help_requests`
--

LOCK TABLES `help_requests` WRITE;
/*!40000 ALTER TABLE `help_requests` DISABLE KEYS */;
INSERT INTO `help_requests` VALUES (8,7,'education','need help urgent',18000.00,'help_docs/Pre7996_Screenshot 2024-07-08 101927.png','fulfilled','2025-09-26 15:01:23',2,'2025-09-26 15:01:53'),(9,12,'education','money',1003.00,'help_docs/Rak5402_Screenshot 2024-07-08 101927.png','fulfilled','2025-09-26 16:10:35',2,'2025-09-26 16:11:42'),(10,12,'education','need money',1000.00,'help_docs/Rak5402_Screenshot 2025-09-26 112012.png','approved','2025-09-26 18:56:07',2,'2025-09-27 05:52:36'),(11,12,'medical','need money for medical',5998.00,'help_docs/Rak5402_Screenshot 2025-09-26 112012_AYTNkZm.png','fulfilled','2025-09-26 19:00:15',2,'2025-09-26 19:01:00'),(12,7,'education','need help',4000.00,'help_docs/Pre7996_Screenshot 2024-07-30 103113.png','fulfilled','2025-09-26 20:30:54',2,'2025-09-26 20:31:31'),(13,7,'medical','need money for medical',6500.00,'help_docs/Pre7996_Screenshot 2025-09-26 112012.png','fulfilled','2025-09-27 05:48:04',2,'2025-09-27 08:39:35'),(14,7,'medical','mone money',8000.00,'help_docs/Pre7996_Screenshot 2024-07-08 101927_ztiAvY2.png','pending','2025-09-27 05:54:47',NULL,NULL),(15,9,'medical','need money ',6000.00,'help_docs/Rup5402_Screenshot 2025-09-26 112012.png','fulfilled','2025-09-27 08:38:40',2,'2025-09-27 08:39:19'),(16,9,'medical','need help',5000.00,'help_docs/Rup5402_Screenshot 2025-09-26 112012_V8yTiFs.png','fulfilled','2025-09-27 08:51:19',2,'2025-09-27 08:52:13'),(17,12,'medical','require money for medical',698.00,'help_docs/Rak5402_Screenshot 2025-09-22 225124.png','fulfilled','2025-09-27 19:10:25',2,'2025-09-27 19:11:14'),(18,9,'medical','need money',700.00,'help_docs/Rup5402_Screenshot 2025-09-26 112012_VVs0a23.png','fulfilled','2025-09-28 02:21:37',2,'2025-09-28 07:31:57'),(19,7,'education','need money urgent for education',1000.00,'help_docs/Pre7996_Screenshot (6).png','pending','2025-09-28 11:08:02',NULL,NULL);
/*!40000 ALTER TABLE `help_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reports`
--

DROP TABLE IF EXISTS `reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reports` (
  `report_id` int NOT NULL AUTO_INCREMENT,
  `staff_id` int NOT NULL,
  `transaction_id` int NOT NULL,
  `report_category` enum('education','medical') NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`report_id`),
  KEY `fk_reports_staff` (`staff_id`),
  KEY `fk_reports_transaction` (`transaction_id`),
  CONSTRAINT `fk_reports_staff` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_reports_transaction` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`transaction_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reports`
--

LOCK TABLES `reports` WRITE;
/*!40000 ALTER TABLE `reports` DISABLE KEYS */;
/*!40000 ALTER TABLE `reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff` (
  `staff_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `qualification` varchar(100) NOT NULL,
  `date_of_join` date NOT NULL,
  PRIMARY KEY (`staff_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `staff_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff`
--

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` VALUES (2,8,'bsc','2025-09-20'),(3,28,'Mca','2025-09-28');
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `transaction_id` int NOT NULL AUTO_INCREMENT,
  `beneficiary_id` int DEFAULT NULL,
  `donor_id` int NOT NULL,
  `transaction_amount` decimal(10,2) NOT NULL,
  `remaining_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `transaction_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `transaction_mode` varchar(50) DEFAULT NULL,
  `donor_ack_no` varchar(100) DEFAULT NULL,
  `donor_ack_at` datetime DEFAULT NULL,
  `handled_by` int DEFAULT NULL,
  `donation_category` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`transaction_id`),
  KEY `fk_transactions_beneficiary` (`beneficiary_id`),
  KEY `fk_transactions_donor` (`donor_id`),
  KEY `fk_transactions_staff` (`handled_by`),
  CONSTRAINT `fk_transactions_beneficiary` FOREIGN KEY (`beneficiary_id`) REFERENCES `beneficiaries` (`beneficiary_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_transactions_donor` FOREIGN KEY (`donor_id`) REFERENCES `donors` (`donor_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_transactions_staff` FOREIGN KEY (`handled_by`) REFERENCES `staff` (`staff_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES (17,NULL,1,5000.00,0.00,'2025-09-25 06:37:41','Credit Card','jeet.axio.upi',NULL,NULL,'General'),(18,NULL,1,500.00,0.00,'2025-09-25 07:04:27','UPI','myupi.id',NULL,NULL,'General'),(19,NULL,1,1000.00,0.00,'2025-09-25 08:27:54','UPI','myupi.id',NULL,NULL,'General'),(20,NULL,1,5000.00,0.00,'2025-09-25 08:45:18','Credit Card','123456789',NULL,NULL,'General'),(21,NULL,1,1000.00,0.00,'2025-09-25 08:53:49','Credit Card','123456',NULL,NULL,'General'),(22,NULL,1,4000.00,0.00,'2025-09-25 09:00:33','UPI','upiid.my',NULL,NULL,'General'),(23,NULL,1,500.00,0.00,'2025-09-25 09:00:53','Credit Card','123456',NULL,NULL,'General'),(24,NULL,1,100.00,100.00,'2025-09-25 10:51:32','UPI','jeet.axio.upi',NULL,NULL,'General'),(25,NULL,1,884.00,884.00,'2025-09-25 11:18:23','UPI','myuppi',NULL,NULL,'General'),(26,NULL,1,10000.00,1635.00,'2025-09-25 11:30:25','Credit Card','123456789',NULL,NULL,'General'),(27,NULL,1,10000.00,10000.00,'2025-09-25 11:30:53','Credit Card','jeet.axio.upi',NULL,NULL,'General'),(28,NULL,1,1000.00,1000.00,'2025-09-25 13:08:43','UPI','upiid.my',NULL,NULL,'General'),(29,NULL,1,1000.00,1000.00,'2025-09-25 13:47:19','UPI','jeet.axio.upi',NULL,NULL,'General'),(30,NULL,1,9000.00,9000.00,'2025-09-25 14:13:38','UPI','myupi.id',NULL,NULL,'General'),(31,NULL,1,4000.00,4000.00,'2025-09-25 14:39:28','UPI','myupi.id',NULL,NULL,'General'),(32,NULL,1,10000.00,10000.00,'2025-09-25 16:34:58','Credit Card','123456789',NULL,NULL,'General'),(33,NULL,1,10000.00,10000.00,'2025-09-25 16:34:58','Credit Card','123456789',NULL,NULL,'General'),(34,NULL,1,8000.00,8000.00,'2025-09-25 17:21:27','Debit Card','123456',NULL,NULL,NULL),(35,NULL,1,700.00,700.00,'2025-09-25 17:40:01','UPI','myupi.id',NULL,NULL,NULL),(36,NULL,1,4000.00,4000.00,'2025-09-25 18:26:02','Credit Card','123456',NULL,NULL,NULL),(37,NULL,1,4000.00,4000.00,'2025-09-25 18:36:27','UPI','upiid.my',NULL,NULL,NULL),(38,NULL,1,1000.00,1000.00,'2025-09-25 18:43:24','UPI','jeet.axio.upi',NULL,NULL,NULL),(39,NULL,1,500.00,500.00,'2025-09-25 19:07:02','Credit Card','4456252',NULL,NULL,NULL),(40,NULL,1,1000.00,1000.00,'2025-09-26 05:08:54','UPI','myupi.id',NULL,NULL,'general'),(41,NULL,1,5000.00,5000.00,'2025-09-26 05:17:31','Credit Card','1234563',NULL,NULL,'general'),(42,NULL,3,5555.00,5555.00,'2025-09-26 05:49:38','Credit Card','123456',NULL,NULL,'general'),(43,NULL,4,400.00,400.00,'2025-09-26 11:06:11','Credit Card','jeet.axio.upi',NULL,NULL,'general'),(44,NULL,4,700.00,700.00,'2025-09-26 12:04:30','Credit Card','upiid.my',NULL,NULL,'general'),(45,NULL,4,700.00,700.00,'2025-09-26 14:49:37','UPI','123456',NULL,NULL,'general'),(46,7,3,18000.00,18000.00,'2025-09-26 15:02:50','Credit Card','123456',NULL,NULL,'general'),(47,NULL,4,500.00,500.00,'2025-09-26 19:15:36','UPI','upi123456',NULL,NULL,'General'),(48,12,4,1000.00,1000.00,'2025-09-26 19:18:24','UPI','upi654321',NULL,NULL,'education'),(49,12,3,5998.00,5998.00,'2025-09-26 19:49:42','Credit Card','123456789',NULL,NULL,'education'),(50,9,4,5000.00,5000.00,'2025-09-27 08:53:10','UPI','myupiId.in',NULL,NULL,'medical'),(51,7,2,6500.00,6500.00,'2025-09-28 11:27:25','UPI','jeet.axio.upi',NULL,NULL,'medical');
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(10) NOT NULL,
  `password` varchar(128) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `mid_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `phone` varchar(15) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `gender` varchar(6) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `role` varchar(20) NOT NULL,
  `state` varchar(50) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `area` varchar(50) DEFAULT NULL,
  `pin` varchar(10) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Rav3210','secret123','Ravi',NULL,'Sharma','9876543210',NULL,'male',25,'donor','Delhi','New Delhi','Connaught Place','110001','2025-09-19 00:58:42'),(2,'Jee7996','123456','jeet','kumar','Pandey','8777357996',NULL,'Male',23,'Staff','west bengal','kolkata','tala','700037','2025-09-19 11:30:37'),(3,'Jee799601','123456','jeet','kumar','Pandey','8777357996',NULL,'Male',23,'Staff','west bengal','kolkata','tala','700037','2025-09-19 11:30:50'),(4,'Jee799602','123456','jeet','kumar','Pandey','8777357996',NULL,'Male',23,'Staff','west bengal','kolkata','tala','700037','2025-09-19 13:27:37'),(5,'Rav321001','secret12','Ravi','K','Sharma','9876543210','ravi@example.com','male',30,'Donor','Delhi','New Delhi','Karol Bagh','110005','2025-09-19 13:57:41'),(7,'Aru3456','secret12','Arun',NULL,'Singh','9001123456','arun@example.com','male',35,'Staff','UP','Lucknow','Hazratganj','226001','2025-09-19 13:58:46'),(8,'Jee5402','122333','jeet','kumar','pandey','9432095402','jeetk@gmail.com','Male',23,'Staff','west bengal','kolkata','tala','700037','2025-09-19 14:04:02'),(9,'Jay7996','123456','jay','  ','kumar','8777357996','example@gmail.com','Male',55,'Donor','new delhi','new delhi','tala','700037','2025-09-19 14:35:08'),(12,'Jee540201','123456','jeet','kumar','pandey','9432095402','rakesh@gmail.com','Male',22,'Donor','west bengal','kolkata','tala','700037','2025-09-22 21:51:49'),(14,'Vik5402','123456','vikram',' ','kumar','9432095402','vikram@gmail.com','Male',40,'Donor','bihar','patna',' patna city','800002','2025-09-24 08:29:44'),(16,'New7996','123456','newben','  ','k','8777357996','rakesh@gmail.com','Female',14,'Beneficiary','bihar','patna','rc','700037','2025-09-26 03:50:18'),(17,'Pre7996','123456','prerna',' ','pandey','8777357996','rakesh@gmail.com','Female',20,'Beneficiary','west bengal','kolkata','tala','700037','2025-09-26 09:21:02'),(19,'Rup5402','123456','rupa','k','pandey','9432095402','computer@gmail.com','Female',43,'Beneficiary','west bengal','kolkata','tala','700037','2025-09-26 09:49:18'),(20,'Jay5402','123456','jay','kumar','verma','9432095402','1jay1@gmail.com','Male',18,'Beneficiary','new delhi','new delhi','belgachia','370000','2025-09-26 09:55:51'),(22,'Rak5402','123456','rakesh','k','mital','9432095402','rakesh@gmail.com','Male',25,'Beneficiary','west bengal','kolkata',' patna city','370000','2025-09-26 10:37:16'),(23,'Sek7996','123456','sekhar','','','8777357996','rakesh@gmail.com','Male',25,'Beneficiary','new delhi','new delhi','','101080','2025-09-27 23:34:37'),(24,'Roh5402','123456','rohan','','singh','9432095402','computer.mate24x7@gmail.com','Male',32,'Beneficiary','west bengal','kolkata','tala','700037','2025-09-28 00:37:58'),(25,'Vik7996','123456','vikrant','','','8777357996','example@gmail.com','Female',25,'Beneficiary','new delhi','new delhi','','370000','2025-09-28 01:59:47'),(26,'Jee799603','123456','Jeet','Kumar','Pandey','8777357996','jeet@gmail.com','Male',23,'Beneficiary','Delhi','Delhi','Rithala','110081','2025-09-28 05:28:54'),(27,'Jay799601','123456','jay','','verma','8777357996','jay@gmail.com','Male',25,'Donor','Bihar','patna','city Mor','800021','2025-09-28 05:47:56'),(28,'Tej5844','123456','tejashwi','','kumar','8210475844','tejaswi@gmail.com','Male',23,'Staff','Bihar','Muzaffarpur','Muzaffarpur','842002','2025-09-28 06:02:15');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-28 17:48:44
