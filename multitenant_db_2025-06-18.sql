-- MySQL dump 10.13  Distrib 8.0.41, for Linux (x86_64)
--
-- Host: localhost    Database: multitenant_db
-- ------------------------------------------------------
-- Server version	8.0.41-0ubuntu0.24.04.1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
INSERT INTO `cache` VALUES ('powerbisuite_cache_livewire-rate-limiter:05cbf13be9fd04f537dc36f3dbcc438d8e342327','i:1;',1750252933),('powerbisuite_cache_livewire-rate-limiter:05cbf13be9fd04f537dc36f3dbcc438d8e342327:timer','i:1750252933;',1750252933),('powerbisuite_cache_livewire-rate-limiter:1536ce2b946706cbd7313bac030a8691ff9dddb5','i:1;',1748011606),('powerbisuite_cache_livewire-rate-limiter:1536ce2b946706cbd7313bac030a8691ff9dddb5:timer','i:1748011606;',1748011606),('powerbisuite_cache_livewire-rate-limiter:385aff0a30908338426961d02ea73768de886650','i:1;',1750196241),('powerbisuite_cache_livewire-rate-limiter:385aff0a30908338426961d02ea73768de886650:timer','i:1750196241;',1750196241),('powerbisuite_cache_livewire-rate-limiter:624f977015dd1360c59aa80c77236d8a36eff23f','i:1;',1748390151),('powerbisuite_cache_livewire-rate-limiter:624f977015dd1360c59aa80c77236d8a36eff23f:timer','i:1748390151;',1748390151),('powerbisuite_cache_livewire-rate-limiter:76b96b28240b9419bfdaf67f9afd8b0d555553ed','i:2;',1748390421),('powerbisuite_cache_livewire-rate-limiter:76b96b28240b9419bfdaf67f9afd8b0d555553ed:timer','i:1748390421;',1748390421),('powerbisuite_cache_livewire-rate-limiter:9e2d5ab52053584793c46047f1d96250377abca7','i:1;',1747426521),('powerbisuite_cache_livewire-rate-limiter:9e2d5ab52053584793c46047f1d96250377abca7:timer','i:1747426521;',1747426521),('powerbisuite_cache_livewire-rate-limiter:a9e60bcda7cc59888fd312f87878b0fda0720edb','i:1;',1749836907),('powerbisuite_cache_livewire-rate-limiter:a9e60bcda7cc59888fd312f87878b0fda0720edb:timer','i:1749836906;',1749836907),('powerbisuite_cache_livewire-rate-limiter:aa57a63a42072ea7ed9e31857ef860c613c61cf7','i:1;',1748441679),('powerbisuite_cache_livewire-rate-limiter:aa57a63a42072ea7ed9e31857ef860c613c61cf7:timer','i:1748441679;',1748441679),('powerbisuite_cache_livewire-rate-limiter:bf65a7b3e900298df52d6da524ff8ce75e6e77ad','i:1;',1749844325),('powerbisuite_cache_livewire-rate-limiter:bf65a7b3e900298df52d6da524ff8ce75e6e77ad:timer','i:1749844325;',1749844325),('powerbisuite_cache_livewire-rate-limiter:e7434a155315a2c0fd168f64a0a09b5ab0168284','i:2;',1748389601),('powerbisuite_cache_livewire-rate-limiter:e7434a155315a2c0fd168f64a0a09b5ab0168284:timer','i:1748389601;',1748389601);
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2025_04_07_102233_create_tenants_table',1),(5,'2025_04_07_102650_add_tenant_id_to_users_table',1),(6,'2025_04_07_102833_add_is_admin_to_users_table',1),(7,'2025_04_07_124658_create_power_bi_dashboards_table',1),(8,'2025_04_07_124754_create_power_bi_dashboard_tenant_table',1),(9,'2025_04_07_124822_create_power_bi_dashboard_access_logs_table',1),(10,'2025_04_21_101935_add_is_tenant_admin_to_users_table',1),(11,'2025_05_01_create_tenant_user_table',2);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `power_bi_dashboard_access_logs`
--

DROP TABLE IF EXISTS `power_bi_dashboard_access_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `power_bi_dashboard_access_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `dashboard_id` bigint unsigned NOT NULL,
  `tenant_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `access_ip` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `accessed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `power_bi_dashboard_access_logs_dashboard_id_foreign` (`dashboard_id`),
  KEY `power_bi_dashboard_access_logs_tenant_id_foreign` (`tenant_id`),
  KEY `power_bi_dashboard_access_logs_user_id_foreign` (`user_id`),
  CONSTRAINT `power_bi_dashboard_access_logs_dashboard_id_foreign` FOREIGN KEY (`dashboard_id`) REFERENCES `power_bi_dashboards` (`id`) ON DELETE CASCADE,
  CONSTRAINT `power_bi_dashboard_access_logs_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE,
  CONSTRAINT `power_bi_dashboard_access_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `power_bi_dashboard_access_logs`
--

LOCK TABLES `power_bi_dashboard_access_logs` WRITE;
/*!40000 ALTER TABLE `power_bi_dashboard_access_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `power_bi_dashboard_access_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `power_bi_dashboard_tenant`
--

DROP TABLE IF EXISTS `power_bi_dashboard_tenant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `power_bi_dashboard_tenant` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `dashboard_id` bigint unsigned NOT NULL,
  `tenant_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `power_bi_dashboard_tenant_dashboard_id_tenant_id_unique` (`dashboard_id`,`tenant_id`),
  KEY `power_bi_dashboard_tenant_tenant_id_foreign` (`tenant_id`),
  CONSTRAINT `power_bi_dashboard_tenant_dashboard_id_foreign` FOREIGN KEY (`dashboard_id`) REFERENCES `power_bi_dashboards` (`id`) ON DELETE CASCADE,
  CONSTRAINT `power_bi_dashboard_tenant_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `power_bi_dashboard_tenant`
--

LOCK TABLES `power_bi_dashboard_tenant` WRITE;
/*!40000 ALTER TABLE `power_bi_dashboard_tenant` DISABLE KEYS */;
INSERT INTO `power_bi_dashboard_tenant` VALUES (22,12,9,'2025-04-22 20:40:51','2025-04-22 20:40:51'),(27,16,5,'2025-05-16 03:17:10','2025-05-16 03:17:10'),(28,17,6,'2025-05-16 03:26:36','2025-05-16 03:26:36'),(29,18,7,'2025-05-16 03:28:34','2025-05-16 03:28:34'),(30,19,10,'2025-05-16 03:40:49','2025-05-16 03:40:49'),(31,15,7,'2025-05-16 03:54:27','2025-05-16 03:54:27'),(32,20,11,'2025-05-16 03:58:10','2025-05-16 03:58:10');
/*!40000 ALTER TABLE `power_bi_dashboard_tenant` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `power_bi_dashboards`
--

DROP TABLE IF EXISTS `power_bi_dashboards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `power_bi_dashboards` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `embed_url` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `embed_token` text COLLATE utf8mb4_unicode_ci,
  `report_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `thumbnail` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `power_bi_dashboards`
--

LOCK TABLES `power_bi_dashboards` WRITE;
/*!40000 ALTER TABLE `power_bi_dashboards` DISABLE KEYS */;
INSERT INTO `power_bi_dashboards` VALUES (12,'Tempus la Paz - Dashboard Financiero','https://app.powerbi.com/view?r=eyJrIjoiM2Q3OWZjMDQtMTRjMS00NGE5LTkzNGYtYTAzMDVhNTg3N2JkIiwidCI6ImNlNGQwZWY1LTU2MTEtNDkzNy1hZGE4LWNlNDhmYzc0OTFiMCJ9','3VQ6Pp0eNc4c',NULL,NULL,'finanzas',NULL,1,'2025-04-22 20:37:05','2025-05-16 03:29:50'),(15,'Dígito - Proyecto Inmobiliario','https://app.powerbi.com/view?r=eyJrIjoiMGY3Y2IyZTAtODJiNi00MjU2LWFiOGUtZDZmYzMyZDQ5NjA3IiwidCI6ImNlNGQwZWY1LTU2MTEtNDkzNy1hZGE4LWNlNDhmYzc0OTFiMCJ9',NULL,NULL,'Este dashboard proporciona un análisis completo del desempeño comercial, integrando datos clave como ventas generales (tendencias y volumen), análisis cualitativo (factores e insights que influyen en los resultados), rendimiento de ventas (promedios diarios/semanales y acumulados), comparación entre esfuerzos comerciales y resultados reales, y el seguimiento de presupuesto vs. resultados para identificar desviaciones y cumplimiento de metas. Diseñado para una toma de decisiones estratégica y basada en datos, permite optimizar estrategias y mejorar la eficiencia operativa.','finanzas',NULL,1,'2025-04-24 21:21:48','2025-05-23 19:56:19'),(16,'Strategio - Indicadores de Tesorería','https://app.powerbi.com/view?r=eyJrIjoiMDYwNTA0NzItZjRhNi00M2Q5LWFiYTUtM2QzMjc0Y2U3ZWNlIiwidCI6ImNlNGQwZWY1LTU2MTEtNDkzNy1hZGE4LWNlNDhmYzc0OTFiMCJ9','3VQ6Pp0eNc4c',NULL,NULL,'finanzas',NULL,1,'2025-05-16 03:17:10','2025-05-16 03:17:10'),(17,'Vidarq - Dashboard Financiero','https://app.powerbi.com/view?r=eyJrIjoiM2NhMTIyMDItNWQzOC00M2I0LTgxZDMtZmMyZGY2YTQxY2E0IiwidCI6ImNlNGQwZWY1LTU2MTEtNDkzNy1hZGE4LWNlNDhmYzc0OTFiMCJ9','3VQ6Pp0eNc4c',NULL,NULL,'finanzas',NULL,1,'2025-05-16 03:26:36','2025-05-16 03:27:16'),(18,'Nova Colonial - Dashboard Financiero','https://app.powerbi.com/view?r=eyJrIjoiZGM0NzBhODYtNWUwZS00ZjBkLTllMzItN2RkOWZlZmVkNGNhIiwidCI6ImNlNGQwZWY1LTU2MTEtNDkzNy1hZGE4LWNlNDhmYzc0OTFiMCJ9','3VQ6Pp0eNc4c',NULL,NULL,'finanzas',NULL,1,'2025-05-16 03:28:34','2025-05-16 03:28:34'),(19,'Suburbia - Dashboard Financiero ','https://app.powerbi.com/view?r=eyJrIjoiMjMwMmUyZjgtYmM3Yy00OGZhLWJiYTMtOWUzZGQxNjA1YWY1IiwidCI6ImNlNGQwZWY1LTU2MTEtNDkzNy1hZGE4LWNlNDhmYzc0OTFiMCJ9','3VQ6Pp0eNc4c',NULL,NULL,'finanzas',NULL,1,'2025-05-16 03:40:49','2025-05-17 01:18:29'),(20,'Inmgenio - Dasboard Financiero','https://app.powerbi.com/view?r=eyJrIjoiMjU0NjE5OTUtZGNlMS00MjNhLWIyNGUtY2I3YWM3M2NiOGFjIiwidCI6ImNlNGQwZWY1LTU2MTEtNDkzNy1hZGE4LWNlNDhmYzc0OTFiMCJ9','3VQ6Pp0eNc4c',NULL,NULL,'finanzas',NULL,1,'2025-05-16 03:58:10','2025-06-13 22:57:50');
/*!40000 ALTER TABLE `power_bi_dashboards` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('01aR8rIXQxW5k19JYXbREXYXw7KQk7LMIDf8lMgI',3,'181.224.221.5','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36','YTo2OntzOjY6Il90b2tlbiI7czo0MDoid3oyU3puNHZqSVJmaXBFT2w0azhlMWUwVGhYVDRNbUJOOUFLbWNicCI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjQ5OiJodHRwczovL2JpLmRic3VpdGUudGVjaC9hZG1pbi9wb3dlci1iaS1kYXNoYm9hcmRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MztzOjE3OiJwYXNzd29yZF9oYXNoX3dlYiI7czo2MDoiJDJ5JDEyJEgwaFo3VGF4ZDZ4MlZDZ0hsNHVSTi5nbWxITW9qQ1hSTFk0R2YvV3RxQnVONHZLcklTREJTIjt9',1750196534),('0GNlvse9IjWDMp1HLnjfcetfQFfdbg0icUoGqPD0',NULL,'64.62.197.55','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/114.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiYTZqOGlSTUl4Z04zNnFBaE5WQUwxMnowWGJSZGd5UHd5ZWRqMW9BbyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750211841),('1lemK1tXztvzK7cUK8qWlQ6ucxDQ9Xigo1u4uq0T',30,'181.224.221.5','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiZzdBUnlWdUk3amVNbXV5QVFqaGJEQWkyclBCbGQyU1NWRUJjMk1RcSI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MzA7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjA6IiQyeSQxMiR1R3hCOU8xSDRZR3RQem1VVEYuLmFPemVrRERKaml0VmhDc01jWVU2em9zRzdIOUpIaWpLcSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTk6Imh0dHBzOi8vYmkuZGJzdWl0ZS50ZWNoL3RlbmFudC9pbm1nZW5pby9wb3dlci1iaS9kYXNoYm9hcmRzIjt9fQ==',1750195688),('27KWQ3NHxQ4NHGxal2SCfgdhYBX7YOR1Updboq4D',NULL,'47.251.93.227','Go-http-client/1.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoicE1ReDVlY3FsZlFGdlEyck9oYnJnRE1GWFdhZ0NUcE5Gb2lJYldOUiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vMTYxLjEzMi40MS41My8/bmFtZT1leGFtcGxlLmNvbSZ0eXBlPUEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1750217200),('2DXWai4E2DeubqNnjW7nipBcR6mYdchlckadH0Zh',NULL,'195.80.150.180','WanScannerBot/1.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiNG9kTXBTQVNUeGNZTFkzUWpaVDJOS0tWTjJONTZlekJtZFB6RXJYdCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750189924),('3H2qDdysoyRyNKpWYrdBkj7JDJn7YIQ9mqafGfwp',30,'181.224.221.5','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36','YTo1OntzOjY6Il90b2tlbiI7czo0MDoid1Z3aVdkRGZWWElsT0RraGNidldXNVJETWlnVzJPT1doSENwT25IayI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MzA7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjA6IiQyeSQxMiR1R3hCOU8xSDRZR3RQem1VVEYuLmFPemVrRERKaml0VmhDc01jWVU2em9zRzdIOUpIaWpLcSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTk6Imh0dHBzOi8vYmkuZGJzdWl0ZS50ZWNoL3RlbmFudC9pbm1nZW5pby9wb3dlci1iaS9kYXNoYm9hcmRzIjt9fQ==',1750195735),('3i8AjCo4IrJfzvSxjhchiLOLUuvSpnY69uPZEs6D',3,'179.6.4.133','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36','YTo2OntzOjY6Il90b2tlbiI7czo0MDoiTUlkbHE3MXRZaFFZRmVlYnJTRHpobXZpeWQzVENncnR4RVdTMFUxQiI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjQ5OiJodHRwczovL2JpLmRic3VpdGUudGVjaC9hZG1pbi9wb3dlci1iaS1kYXNoYm9hcmRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MztzOjE3OiJwYXNzd29yZF9oYXNoX3dlYiI7czo2MDoiJDJ5JDEyJEgwaFo3VGF4ZDZ4MlZDZ0hsNHVSTi5nbWxITW9qQ1hSTFk0R2YvV3RxQnVONHZLcklTREJTIjt9',1750252884),('3OfO1bRcjwuOYpK9edffdmovMujPbeuc4q4Z4OZe',NULL,'64.62.197.60','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/114.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiamtUN1hvQnljSmpTc0JCbEVJMDM1cmk5S3AweUlDYm55TENMTThybSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750211114),('5cyeieGlY2WOSx2Z1wIm3aI0y9JIJFdDCFp7JKki',NULL,'185.177.72.205','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoieWZMbk5jaTRSVEpnc2hqcFhxUHF5UkhEUmljQW9aZUNDazV2VkJCQiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozMToiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2gvP3BwPWVudiI7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjMxOiJodHRwczovL2JpLmRic3VpdGUudGVjaC8/cHA9ZW52Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1750194189),('6S9d52ZDZiwEGkZgsP45d7j6HFgBhWrt3Dz4jLxG',NULL,'43.143.28.57','Mozilla/5.0 (Linux; Android 10; LIO-AN00 Build/HUAWEILIO-AN00; wv) MicroMessenger Weixin QQ AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/78.0.3904.62 XWEB/2692 MMWEBSDK/200901 Mobile Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSVl0cWdPSjRlOXNYM0JVWFgwb1h5eXNXUm1NVHRGdEw1MlgxVDBqeCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmkuZGJzdWl0ZS50ZWNoL2xvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1750216103),('7lBOSo1O6sPntFRWzL21GRbOGi4e9u5dDFMvo5DM',NULL,'185.177.72.111','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSjRhSzFJa1c0bGRBR2FLTFJXdFVzM3dJMUZ2dW1aQzB0RDNLQlNVUCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vMTYxLjEzMi40MS41My9sb2dpbj9wcD1lbnYiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1750232215),('7vWZWqrMreJsf0Yk7fjZ8lb4E1CpulWa5vbCiZvs',NULL,'185.242.226.159','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/88.0.4324.190 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoia0RkT2hyY1U2emxrZGM0VlFITXJ3Y0dxanpkUmxNOGl5NXlra3NxTyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750195838),('8caMXFqmWwlfRnS6US27Ulo6gGmN7CXQx1OFaZ4o',NULL,'54.234.173.37','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoieTRGU1dxZzBPZDNpS1JsRm02NUxLSGQ1azRncENJQkFBbGt1YkQ3ayI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750245800),('AnWUHEjSshWIkjcJO47RQo8ry6CclvlNBjIvUUfM',NULL,'147.185.133.0','Expanse, a Palo Alto Networks company, searches across the global IPv4 space multiple times per day to identify customers&#39; presences on the Internet. If you would like to be excluded from our scans, please send IP addresses/domains to: scaninfo@paloaltonetworks.com','YTozOntzOjY6Il90b2tlbiI7czo0MDoidUNvVnJyQVYxSVZOcU9LMDNlYnJ0Q2xjRWhmNjJzc0NVSEZrZXA3TiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750244440),('Ay32uB0oebWhBH3GCwBA9sS8ZFauEH2R1iy3IpMZ',NULL,'47.91.91.123','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_12_2) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/55.0.2883.95 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiVktORkt5MFhjS2gzeXlqVVh0UWRSWkt0R2x0STFvR2gwY3NobkQxYyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750189763),('b2gRdmOg91DpI6zQOA7sV5JO5WQjw7YtlplYf1JT',NULL,'185.177.72.111','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiOUo0VEtJeXZkdFJsRHh4SnE1b0RsRTZ3V3NLVk9tTWFHR1FXc3B2dyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vMTYxLjEzMi40MS41My8/cHA9ZW52Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1750231990),('c6twWyUB9eDMEoZv0Cq3YXasxG19zlfYzhSFa9Am',NULL,'165.22.30.124','','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiODJrUWt5ZXFaUzVDMG5rc1doM0F5dGpMSHVTQWZQTGhLMnVzUTJUUSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2giO31zOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czoyMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2giO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1750202384),('CyBBA6wAsetondHfLvccVedKvCcIRsKA8uxQUknU',NULL,'173.212.223.233','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoibjVadFh3dTFjVVB3Y3d3dEtybTVKVFVCVGNQcWNTa3VISHBDNm82bCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750244437),('DLfkMD5bg4qvWS5dMgz0fluVqOCHeK97kUG94wxg',NULL,'185.242.226.159','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/88.0.4324.190 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiZXM5b0FnN0RHUmhuSklMNTVCNDQ5dVNaWkM0UDVnREhZYXR0djZPRiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750232158),('fkvchjvzC2P0mdLShT6z2RUbMBo4LiXfjcCSOmLD',NULL,'185.177.72.205','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSXZpck9kbGxxRm9vZzRnd1B0YjNtMWdVRENvbldISzZRcG5tSXhsUSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmkuZGJzdWl0ZS50ZWNoL2xvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1750194164),('gIRbGJc3VvmGORocgcuEFaI086Q9dBBu4RLzJnj5',NULL,'38.25.17.69','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiQTFnOXliMFlvWElGTGVvZ1RlR3NsaTV5WGVFU1g0cUNCVWFxSzRvOCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyOToiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2gvYWRtaW4iO31zOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czozNToiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2gvYWRtaW4vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1750254143),('GKvVSzmFYqdIKbnDwePJIlvmXv6oSlZZqMkOfJuj',NULL,'167.94.146.61','Mozilla/5.0 (compatible; CensysInspect/1.1; +https://about.censys.io/)','YTozOntzOjY6Il90b2tlbiI7czo0MDoiYndUOEs0TmxYbUp6R2tnOEk3QXJoVmZQUVVtQVkwb21yZG9VY3NSMiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750218956),('GLpgPtRhQCR7y0zktDxBKp8xlYLxYy1h7aTGEGSr',NULL,'47.251.93.227','Go-http-client/1.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiYndMc2hodmtlQjkzdEp4aGpkOWNDM21ueWlId1ZaUmhMNURRR2tOVCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vMTYxLjEzMi40MS41My8/bmFtZT1leGFtcGxlLmNvbSZ0eXBlPUEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1750217194),('HNtSCDolQ93CoDlAMSSTFVb8Ck1t9qqbKRA6eZWL',30,'181.224.221.5','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiUzVLMEpJR2tnZEM3ejhtNHZQZGJUTVN6d25EOG1PeWtrTkNIQXpPeSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NjA6Imh0dHBzOi8vYmkuZGJzdWl0ZS50ZWNoL2NsaWVudGUvaW5tZ2VuaW8vcG93ZXItYmktZGFzaGJvYXJkcyI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjMwO3M6MTc6InBhc3N3b3JkX2hhc2hfd2ViIjtzOjYwOiIkMnkkMTIkdUd4QjlPMUg0WUd0UHptVVRGLi5hT3pla0RESmppdFZoQ3NNY1lVNnpvc0c3SDlKSGlqS3EiO30=',1750196117),('I0Y8pkVXh4QmZk8L6v3Xy3gfexbGS3K0WkLjRIwb',NULL,'43.143.28.57','Mozilla/5.0 (Linux; Android 10; LIO-AN00 Build/HUAWEILIO-AN00; wv) MicroMessenger Weixin QQ AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/78.0.3904.62 XWEB/2692 MMWEBSDK/200901 Mobile Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiNEZHaVFwc0M0U0NXbkNjTGpYWTlxa0lmSUhrbnY3MzVsbGg5YnA3VSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2giO31zOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czoyMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2giO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1750216097),('iwaJ8H5TdXSCfonDo2aCrrC6L1qMoAkvWV1T02zn',NULL,'132.191.0.168','WhatsApp/2.23.20.0','YTo0OntzOjY6Il90b2tlbiI7czo0MDoid2xjNE9Qcm5lT3kzdTFlRnIxV0toTlZ5U21KVUNWaVdieUd6MElKNyI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyOToiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2gvYWRtaW4iO31zOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czoyOToiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2gvYWRtaW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1750196309),('iz3T7QGjfq6P1pTmrK4B0F2U6g8OHaUy2eCY4oZk',NULL,'185.177.72.111','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiTlVVcW9JQmFZSW9aT2t2ZmJLbTVUWDJDNWhMRnNvNzRNOWJPRE9HVCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750231959),('jLy7HQAQFU6Ll2vzKRVqMXhmN2yBc5uCGHy8ENnJ',NULL,'185.177.72.205','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoieWMwcndCaHNJZnpqYm40QllSeE85R1hqZ0Q0UXl4aHBpVE9PRU5IUSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozMToiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2gvP3BwPWVudiI7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjMxOiJodHRwczovL2JpLmRic3VpdGUudGVjaC8/cHA9ZW52Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1750194189),('juCnZYTaVEdLaJUuIm5Ceq1q8ehawY6k5PUk7U0T',NULL,'66.240.236.109','Mozilla/5.0 zgrab/0.x','YTozOntzOjY6Il90b2tlbiI7czo0MDoiazRzUGRsSkFyRXVJdHo3T0NON0I1NUtCcnpuM0Y0R1o1bVBjbURUYyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750199912),('lJ6g5LutIIUBMKphQmV46PuVw6fZO4oS0RJGy9T6',NULL,'47.251.93.227','Go-http-client/1.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiVDlrTFZ2dlUxdEdwdEpUcEVtWkZHTmFnaVRuVGxPRmJpdTRob1VweCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NjY6Imh0dHBzOi8vMTYxLjEzMi40MS41My8/ZG5zPXF5c0JBQUFCQUFBQUFBQUFCMlY0WVcxd2JHVURZMjl0QUFBQkFBRSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750217198),('Luvf36IL7FcLfttWgXGLhJReW5LblCl3u3RRAUTS',NULL,'54.190.68.90','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_11_5) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/50.0.2661.102 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiOFFvQmh6R0JlZDFaZTlQNEZBbEkzOUNjRGFmcWNldGU5UmhSd2hQciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750211822),('o1oMgKgTBO4tqbcAjDVToMFjUVqreNpP5HHVkQTP',NULL,'195.80.150.180','WanScannerBot/1.1','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiTTVIVUtCbEdoT2t3TVNZWnRka0xMVm85M3RuenJjWmF5bWhkNk94TyI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2giO31zOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czoyMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2giO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1750189927),('ohMnpz1hrFNGgORDVBOGH66uLxCBiCA5hBKcNoaI',NULL,'185.177.72.205','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiNXUxSnRjVWJxMTJRZmFmRjFqVm1QM3RjTTViQ3pHTFh0RXVOeDBjdCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2giO31zOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czoyMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2giO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1750194164),('qzdM8TugH5ik0GzKq8JVQ0aAMG5s93npT5r2ZKhb',NULL,'185.177.72.111','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoidVFqN1puOFRiSU5icTNQUDcxMHU4UUhMcG9uMWVzZWdyWWtqTk05NCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzE6Imh0dHBzOi8vMTYxLjEzMi40MS41My9pbmRleC5waHAiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1750232193),('RBqGJt5woQOMM1G35cUqP6UNfBCEgTy79SKDWc4R',NULL,'185.177.72.205','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiUkNSeGxDbzdheXpuWDBkMDBDOEpwZkxhaFNhclRYMUx5Y21hMDV4biI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmkuZGJzdWl0ZS50ZWNoL2xvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1750194191),('rt19wiqpu55L4FEjgh4Njr1IYwNTMuaPaRhq7BoL',NULL,'185.177.72.205','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSVdNMGQ0cURqYlZqS3lWd2IzUTZhd3FjWVlBQmltclFlc0ZKRjBteCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzY6Imh0dHBzOi8vYmkuZGJzdWl0ZS50ZWNoL2xvZ2luP3BwPWVudiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750194411),('rYn0hGyLxYfVa3Be88BfqZkA1oNHhj7DIaxc8ysW',NULL,'36.112.213.21','Mozilla/5.0(WindowsNT10.0;Win64;x64)AppleWebKit/537.36(KHTML,likeGecko)Chrome/86.0.4240.111Safari/537.36','YToyOntzOjY6Il90b2tlbiI7czo0MDoiemFKdzJEeWlnQnRRVlpyb1pRVENJT1pJc0w5enJpTEV5WE56MGJITSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1750198878),('sC75N0mgUOf5gD4LfMXk0JeDqJcDX6spUBIDhszc',NULL,'185.177.72.205','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZXJqQ3hjcmMyRTRqTU5BYm81N1RPdUtsOUZEUHhCNTh6a0pUd1BJRCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozNjoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2gvP3hkZWJ1Z2luZm89Ijt9czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzY6Imh0dHBzOi8vYmkuZGJzdWl0ZS50ZWNoLz94ZGVidWdpbmZvPSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750194191),('SgEYxXNfDMIhIG0cX3I5ayrNhbuZL9CPurBStQbz',NULL,'47.251.93.227','Go-http-client/1.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoieHo1Sm5hb2sxdlRvYzZNQmV3cjlvbkhrVUtyelNmNEFEN2VrQlFtTyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NjY6Imh0dHBzOi8vMTYxLjEzMi40MS41My8/ZG5zPW9IWUJBQUFCQUFBQUFBQUFCMlY0WVcxd2JHVURZMjl0QUFBQkFBRSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750217190),('Sq8M6dMbGzrEizRFDaggbVXcZP7PlXOJ56BxdEqm',NULL,'132.191.0.168','WhatsApp/2.23.20.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSllMVWVCaTVMWmFYVFRtMUozTkNUQ0NVUng5MUtrNFNXZlFxcFpKbiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzU6Imh0dHBzOi8vYmkuZGJzdWl0ZS50ZWNoL2FkbWluL2xvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1750196309),('THs1dwDvZO0UOU68DgggTnPMdriep04Gq8WYaY3h',NULL,'185.177.72.111','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoickhtRXlLbXZZQ1NiZlVZbEtqUmtrZjdGZTNORmFxbzBkUE1ZVDYzdyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vMTYxLjEzMi40MS41My8/cHA9ZW52Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1750231990),('TtfGwJtxVpEELLgSTXoN9Kor1Dp4c5Tuqq5l7nxI',NULL,'185.177.72.205','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiQnFIUUlKa3phWGxvUkZaREcwMzVSZEltb25MUGpZbDZrbG1vMlNHYiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmkuZGJzdWl0ZS50ZWNoL2xvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1750194190),('UH6rwygTlEPzrMyslHui86BzWGndiM4N08odMeJD',NULL,'165.22.30.124','','YTozOntzOjY6Il90b2tlbiI7czo0MDoiT29qUEFMaks4MFp0cFZ3YjExTERvRWhnU3c4WTF6WUpXMXZzT0dpaiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750202384),('USMgLNrl6Fv36mm4ZK3C3b1lcjBGidD9tNPE1mAU',NULL,'185.177.72.111','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiWTJ3cGlFWXlZbW43TnAxY0N4V0EydXpYZEpDTXNVQkRHQlNMUVhUVCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vMTYxLjEzMi40MS41My8/cT1pbmZvIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1750231991),('UT3b4LoGVCaWJPNYJvAtZtlRleahdASnhpKjdCIY',NULL,'185.177.72.205','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHZYZU51TGpYb0t1UkhIazBpaWdpUmxSa3BnNEJGSlhnWWhOUm5RbCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmkuZGJzdWl0ZS50ZWNoL2xvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1750194189),('UtzYlb7SA4jjs9Hsu8RXsvOnVdbtiXr4UK4ORTwG',NULL,'185.177.72.205','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiVjNOMHpvQTVIVlJlbTduOFZhUFAwWkhlUGlPeUoxaEs1WERlMjIyWSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozMToiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2gvP3E9aW5mbyI7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjMxOiJodHRwczovL2JpLmRic3VpdGUudGVjaC8/cT1pbmZvIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1750194190),('vBVhrI7klK70GetDDhnQ5hb43JFPBerVggneJP4W',NULL,'38.25.17.69','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiR3BSMjRMSW0zdDJVcjZNOThMVTM4UVE3c3k1ZmE0VHZ4ckp5RVVDciI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyOToiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2gvYWRtaW4iO31zOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czozNToiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2gvYWRtaW4vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1750242275),('VMYcS8JMie2agyAY4GrM0okaPFpVpLDE8Mjw4YPM',NULL,'36.112.213.21','','YTo0OntzOjY6Il90b2tlbiI7czo0MDoibFNQMTBTOFRFUVRKRG8wRk1FenhQek43cGFCNG9MVUNLR1lkbWtuTSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2giO31zOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czoyMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2giO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1750198866),('VNFDmpKVKY5Dg3b3agF30gQEfE7pJqGZjnQ8s9rW',NULL,'185.177.72.205','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiM3ZERjRrWUlBZ3hjSWlUOUF3ZWx2eWRXb3lZbmk5dENJMks3SFdOeiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozNDoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2gvP3BocGluZm89MSI7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjM0OiJodHRwczovL2JpLmRic3VpdGUudGVjaC8/cGhwaW5mbz0xIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1750194188),('Wnxvoy7j4Rf83XQBkvJWzDcLGFItJK74s9jHJLqa',NULL,'3.132.23.201','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) Chrome/126.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiNjJUQXJLN2ZFc1ByOVltQWRXUXJXbUMyTTlLaDFkaWxHNm5XN2wxdiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750234039),('WZkrtR3oBSPZcV4VlziTH655trKRe6UrftDGhsAI',NULL,'165.22.30.124','','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiMWx3MFJBb2VrNnhMUmxvOVlRUTJGb0lxUFFMd2VKdDFpc09zQ1plMiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2giO31zOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czoyMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2giO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1750202381),('XCE4euK8EKi4UodCAMXu8maUMzShK5JoybvlDDYg',NULL,'185.177.72.111','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ1lRMUgyWWxtdUhxb0RCUTlRMTZ2NnJvMFY3WXJPbmlZdEM1RnhEZCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHBzOi8vMTYxLjEzMi40MS41My8/cGhwaW5mbz0xIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1750231990),('xFVJGlBNphjV3fCoXHAiw0RresLUcudzF2KN1iLQ',NULL,'78.153.140.177','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/78.0.3904.70 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiTFdUSTdvTGh2QTFISFpaOHRUTUJGdGkxWlhNbUNXNnhycURNODV3eiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzE6Imh0dHBzOi8vMTYxLjEzMi40MS41My8/dXJsPS5lbnYiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1750202349),('xgSnfpqNpqZcKHGU1kimCnDTUFtws8Dk5IFf5C64',NULL,'165.227.148.78','Mozilla/5.0 (compatible; Odin; https://docs.getodin.com/)','YTozOntzOjY6Il90b2tlbiI7czo0MDoiUnpGa2c3ek1rWEpvUzA0R0VIY3pmZHFFZ2FjZHp0SDlQRDJ4VUIyRCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750202386),('xilz0BumQVNbdoXR1vNRBG3eFooBAFE2ZWQYnySP',NULL,'185.177.72.205','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiR1Q0aW1sMkZzT080SWhaRWdyU3RLaExFY2V2Z1R0bXF6WXo2d1dJMiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmkuZGJzdWl0ZS50ZWNoL2xvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1750194188),('XIVBZFrOcUYr2tLNVkRmJ4U0bzT2gKVa6qGCdqoG',NULL,'78.153.140.177','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_7_5) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/44.0.2403.125 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSGlCUUhSTjNFdGg0cWRPdVZrTGptdjdpN2FzdGduOXRBMzlGZ2xYRiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vMTYxLjEzMi40MS41My8/cGhwaW5mbz0tMSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750202347),('Y3o6WyNGKBjWTvBgpUEzqP706ltlkOnpL40bDSWQ',NULL,'194.187.179.96','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:65.0) Gecko/20100101 Firefox/65.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoib3lXYk5vVHNldXVEZDRjRHBkT2RRdWUxUFpIVE1tMTF0UktzekxFSyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750241828),('y9hm7LAtqMYgFPPeHhvxATIVmPcPSO3AlCJyKaxM',NULL,'185.177.72.205','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSnNDT1Vla2VOWlFtdElGTjJKTzRLU3F3SVBjUVBXUFQ3bHZWY1VIbCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmkuZGJzdWl0ZS50ZWNoL2xvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1750194190),('YbryFXLND1yuBcmXHJpj9UdqYiZ7g2hdtUdqesL3',NULL,'185.177.72.111','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiblE5TEtiZ2NOUWJDNnYxeUx5b1lGMTBObThyVGpUUDJhRExNUmZEVyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vMTYxLjEzMi40MS41My8/eGRlYnVnaW5mbz0iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1750231991),('YMqjvVo7Jp14HWbsa1ZcU0kMysCgnKG99vo7agL7',NULL,'185.177.72.205','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiU3pWVUo4RWJ2NXBaOHVQVzNtelpZc2RqZ0NlOFBzN0pMMHJCUXdPNiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmkuZGJzdWl0ZS50ZWNoL2xvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1750194397),('zCxCztWxyxeclhGl70JjerZgWPx068zRUFOQ3v8d',NULL,'185.242.226.159','Python/3.7 aiohttp/3.8.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiRkl6QmtDMkdmMWRZSVFrVTBLY2tkY01jWE1OSGtNb0thaXlQVXoyMSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750228471),('ZrxuxTFa6C1YVCtmRiuvezZ8jzA3rzeOHypnFFaM',NULL,'185.177.72.205','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiNTA4MGtiQjZSa3F2bjFmY2ZVY3FFbnZjRHlrUFFoOXNSM3EwcjZTSiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2gvaW5kZXgucGhwIjt9czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vYmkuZGJzdWl0ZS50ZWNoL2luZGV4LnBocCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1750194397);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tenant_user`
--

DROP TABLE IF EXISTS `tenant_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tenant_user` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tenant_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `is_tenant_admin` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tenant_user_tenant_id_user_id_unique` (`tenant_id`,`user_id`),
  KEY `tenant_user_user_id_foreign` (`user_id`),
  CONSTRAINT `tenant_user_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tenant_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tenant_user`
--

LOCK TABLES `tenant_user` WRITE;
/*!40000 ALTER TABLE `tenant_user` DISABLE KEYS */;
INSERT INTO `tenant_user` VALUES (1,5,13,1,'2025-05-16 01:42:11','2025-05-16 01:42:11'),(16,5,28,0,'2025-05-16 02:17:22','2025-05-16 02:17:22'),(17,7,28,0,'2025-05-16 02:17:28','2025-05-16 02:17:28'),(18,8,28,0,'2025-05-16 02:17:32','2025-05-16 02:17:32'),(19,10,28,0,'2025-05-16 02:17:40','2025-05-16 02:17:40'),(20,9,28,0,'2025-05-16 02:17:44','2025-05-16 02:17:44'),(21,11,28,0,'2025-05-16 02:19:50','2025-05-16 02:19:50'),(22,5,29,0,'2025-05-16 02:29:09','2025-05-16 02:29:09'),(23,6,29,0,'2025-05-16 02:29:11','2025-05-16 02:29:11'),(24,7,29,0,'2025-05-16 02:29:12','2025-05-16 02:29:12'),(25,8,29,0,'2025-05-16 02:29:14','2025-05-16 02:29:14'),(26,9,29,0,'2025-05-16 02:29:16','2025-05-16 02:29:16'),(27,10,29,0,'2025-05-16 02:29:18','2025-05-16 02:29:18'),(28,11,29,0,'2025-05-16 02:29:19','2025-05-16 02:29:19');
/*!40000 ALTER TABLE `tenant_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tenants`
--

DROP TABLE IF EXISTS `tenants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tenants` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tenants_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tenants`
--

LOCK TABLES `tenants` WRITE;
/*!40000 ALTER TABLE `tenants` DISABLE KEYS */;
INSERT INTO `tenants` VALUES (5,'Strategio','strategio',1,'2025-04-22 02:37:37','2025-04-22 02:37:37'),(6,'Vidarq','vidarq',1,'2025-04-22 02:40:46','2025-04-22 02:40:46'),(7,'NovaColonial','novacolonial',1,'2025-04-22 02:41:24','2025-04-22 02:41:24'),(8,'ParkOrquideas','parkorquideas',1,'2025-04-22 02:41:36','2025-04-22 02:41:36'),(9,'TempusLapaz','tempuslapaz',1,'2025-04-22 02:42:00','2025-04-22 20:35:48'),(10,'Suburbia','suburbia',1,'2025-04-22 02:43:40','2025-04-22 02:43:40'),(11,'Inmgenio','inmgenio',1,'2025-04-22 02:43:47','2025-04-22 12:31:24');
/*!40000 ALTER TABLE `tenants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `tenant_id` bigint unsigned DEFAULT NULL,
  `is_admin` tinyint(1) NOT NULL DEFAULT '0',
  `is_tenant_admin` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_tenant_id_foreign` (`tenant_id`),
  CONSTRAINT `users_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (3,'Administrador General','administrador@digito.pe',NULL,'$2y$12$H0hZ7Taxd6x2VCgHl4uRN.gmlHMojCXRLY4Gf/WtqBuN4vKrISDBS','slAX0OjXGqsdbGSmgwzAanLAT5h8nKjE2pQH9u3fkiOLshluHqyFBGlZKpU6','2025-04-22 01:48:28','2025-04-22 17:32:24',NULL,1,0),(13,'Administrador Strategio','bchuco@strategio.pe',NULL,'$2y$12$l/9DgdnG1g4CI7FEZrOUBOH6cxYiE1lBtUz0oiAfwOyDAfoLOQxKm',NULL,'2025-04-22 12:54:29','2025-04-22 12:54:29',5,0,1),(26,'Luis Araujo','laraujo@strategio.pe',NULL,'$2y$12$JTZOMn0uCqOGIRxEkKK/FOU.u6P8K01ZaTDE6NiASq6ChzsABhOYe','WTIfELUct07ohncyZsbV8NmNRq4uMd1sCpbRvZbAMxAVxcuYzxCJuZ8MU5cc','2025-04-29 02:20:39','2025-05-16 02:15:30',NULL,1,0),(28,'Sharon Bueno','sbueno@strategio.pe',NULL,'$2y$12$xsxeYwa4Q52AGBL3QEcB4euLxYUHYcu4sEGXcY34bCweHVM/jiP0K',NULL,'2025-05-16 02:12:34','2025-05-16 20:08:31',NULL,0,0),(29,'Alessandro Bernardo','abernardo@digito.pe',NULL,'$2y$12$qf5KRSd5vuV4FBk1Za1gluLdRBYCOBoN1IrGpa5ppilPD2VMTiPqq','zzH97hFEKbUKdeHRRyZKAivzSrIQ4Bii8fh0bXyGCIYkMAEIBggsqRe4QrEQ','2025-05-16 02:28:37','2025-05-16 02:29:00',NULL,1,0),(30,'Erick Escudero','eescudero@inmgenio.pe',NULL,'$2y$12$uGxB9O1H4YGtPzmUTF..aOzekDDJjitVhCsMcYU6zosG7H9JHijKq','RncUCGY1nqvRl6O2DCnEZfwDrj1CQ9GUKETJhcdTOudc380QQrjEP39RKk5o','2025-05-28 04:44:50','2025-05-28 04:44:50',11,0,0),(31,'Diana Guillen','dguillen@inmgenio.pe',NULL,'$2y$12$fWgA7KyTxUE8okPs/PbyOeTtrljq0HqE4CAjpj99KV10nyygtbESm',NULL,'2025-05-28 04:45:03','2025-05-28 04:59:58',11,0,0),(32,'Isaac Vigueras','ivigueras@inmgenio.pe',NULL,'$2y$12$UlrhdNAtH7pRqfSiWjElUOiG0wz.Lc2ll6gUKWLkPf.yQi4lpK5X.',NULL,'2025-05-28 04:45:13','2025-05-28 05:00:15',11,0,0);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'multitenant_db'
--

--
-- Dumping routines for database 'multitenant_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-06-18  8:46:01
