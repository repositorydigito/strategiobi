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
INSERT INTO `cache` VALUES ('powerbisuite_cache_77de68daecd823babbb58edb1c8e14d7106e83bb','i:1;',1745337337),('powerbisuite_cache_77de68daecd823babbb58edb1c8e14d7106e83bb:timer','i:1745337336;',1745337336),('powerbisuite_cache_livewire-rate-limiter:05cbf13be9fd04f537dc36f3dbcc438d8e342327','i:1;',1745876558),('powerbisuite_cache_livewire-rate-limiter:05cbf13be9fd04f537dc36f3dbcc438d8e342327:timer','i:1745876558;',1745876558),('powerbisuite_cache_livewire-rate-limiter:1536ce2b946706cbd7313bac030a8691ff9dddb5','i:3;',1746652571),('powerbisuite_cache_livewire-rate-limiter:1536ce2b946706cbd7313bac030a8691ff9dddb5:timer','i:1746652571;',1746652571),('powerbisuite_cache_livewire-rate-limiter:2a93aab60b54600b4ca464ebdc5f028027de0a64','i:1;',1745531693),('powerbisuite_cache_livewire-rate-limiter:2a93aab60b54600b4ca464ebdc5f028027de0a64:timer','i:1745531693;',1745531693),('powerbisuite_cache_livewire-rate-limiter:385aff0a30908338426961d02ea73768de886650','i:1;',1747328158),('powerbisuite_cache_livewire-rate-limiter:385aff0a30908338426961d02ea73768de886650:timer','i:1747328158;',1747328158),('powerbisuite_cache_livewire-rate-limiter:9e2d5ab52053584793c46047f1d96250377abca7','i:1;',1746803815),('powerbisuite_cache_livewire-rate-limiter:9e2d5ab52053584793c46047f1d96250377abca7:timer','i:1746803815;',1746803815),('powerbisuite_cache_livewire-rate-limiter:9ee7c7a23df345503572ee6788561cd95e5b7cee','i:1;',1746804032),('powerbisuite_cache_livewire-rate-limiter:9ee7c7a23df345503572ee6788561cd95e5b7cee:timer','i:1746804032;',1746804032),('powerbisuite_cache_livewire-rate-limiter:d4d47ff0316da829d1df1456c92fc8e8f0df5a47','i:3;',1746719693),('powerbisuite_cache_livewire-rate-limiter:d4d47ff0316da829d1df1456c92fc8e8f0df5a47:timer','i:1746719693;',1746719693),('powerbisuite_cache_livewire-rate-limiter:f1ad7de1ca87e126898240bcbe41b0c8259299de','i:1;',1746331275),('powerbisuite_cache_livewire-rate-limiter:f1ad7de1ca87e126898240bcbe41b0c8259299de:timer','i:1746331275;',1746331275);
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
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2025_04_07_102233_create_tenants_table',1),(5,'2025_04_07_102650_add_tenant_id_to_users_table',1),(6,'2025_04_07_102833_add_is_admin_to_users_table',1),(7,'2025_04_07_124658_create_power_bi_dashboards_table',1),(8,'2025_04_07_124754_create_power_bi_dashboard_tenant_table',1),(9,'2025_04_07_124822_create_power_bi_dashboard_access_logs_table',1),(10,'2025_04_21_101935_add_is_tenant_admin_to_users_table',1);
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
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `power_bi_dashboard_tenant`
--

LOCK TABLES `power_bi_dashboard_tenant` WRITE;
/*!40000 ALTER TABLE `power_bi_dashboard_tenant` DISABLE KEYS */;
INSERT INTO `power_bi_dashboard_tenant` VALUES (22,12,9,'2025-04-22 20:40:51','2025-04-22 20:40:51');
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
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `power_bi_dashboards`
--

LOCK TABLES `power_bi_dashboards` WRITE;
/*!40000 ALTER TABLE `power_bi_dashboards` DISABLE KEYS */;
INSERT INTO `power_bi_dashboards` VALUES (12,'Tempus la Paz - Dashboard Financiero','https://app.powerbi.com/view?r=eyJrIjoiMTA2N2JhNzctNDMyNy00ODk4LTljMzQtMmMzNGZhOGY1YWQ1IiwidCI6ImNlNGQwZWY1LTU2MTEtNDkzNy1hZGE4LWNlNDhmYzc0OTFiMCJ9','3VQ6Pp0eNc4c',NULL,NULL,'finanzas',NULL,1,'2025-04-22 20:37:05','2025-04-29 02:32:45'),(15,'Dígito - Proyecto Inmobiliario','https://app.powerbi.com/view?r=eyJrIjoiMWEzOTQ0YmQtN2FmYi00ZjYzLTkxNGYtNWU2NGU2ZTA5YWU5IiwidCI6ImNlNGQwZWY1LTU2MTEtNDkzNy1hZGE4LWNlNDhmYzc0OTFiMCJ9',NULL,NULL,'Este dashboard proporciona un análisis completo del desempeño comercial, integrando datos clave como ventas generales (tendencias y volumen), análisis cualitativo (factores e insights que influyen en los resultados), rendimiento de ventas (promedios diarios/semanales y acumulados), comparación entre esfuerzos comerciales y resultados reales, y el seguimiento de presupuesto vs. resultados para identificar desviaciones y cumplimiento de metas. Diseñado para una toma de decisiones estratégica y basada en datos, permite optimizar estrategias y mejorar la eficiencia operativa.','finanzas',NULL,1,'2025-04-24 21:21:48','2025-04-24 21:27:48');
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
INSERT INTO `sessions` VALUES ('1Rayxztwprp6PoRlNVGQEbYbCqICztqzHeOEYXJo',NULL,'81.214.38.120','','YTozOntzOjY6Il90b2tlbiI7czo0MDoiMVRjbVY2ZXdKbk8yanZ6TUNJeDhoWXZ2T0NVd21tTzZZU2lwWjlGZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747243195),('20anwrQ4I6pnC0EbYlT0qrV28Z7ScwLLFJQEGRwP',NULL,'71.6.167.142','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/98.0.4758.102 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiQnJTRlNPQ0g3RVRReXM5cGNpMzFKTzh1bUNYVUdiZDBFMzhPaGZwbyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747311692),('3iCimm73eQeuw3RvBOKhZahOd3mcV71sYgq97kRt',NULL,'150.136.76.116','Custom-AsyncHttpClient','YTozOntzOjY6Il90b2tlbiI7czo0MDoiWnhVbXBZdHdsdFFQRWdsa2N1S0lZRVJrVDZhOEtFYmRMQ3pnTzlCcCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjAwOiJodHRwczovLzE2MS4xMzIuNDEuNTMvaW5kZXgucGhwPyUyRiUzQyUzRmVjaG8lMjhtZDUlMjglMjJoaSUyMiUyOSUyOSUzQiUzRiUzRSUyMCUyRnRtcCUyRmluZGV4MS5waHA9JmNvbmZpZy1jcmVhdGUlMjAlMkY9Jmxhbmc9Li4lMkYuLiUyRi4uJTJGLi4lMkYuLiUyRi4uJTJGLi4lMkYuLiUyRnVzciUyRmxvY2FsJTJGbGliJTJGcGhwJTJGcGVhcmNtZCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747319248),('3qPOJPfwR6bGnL2uEw2CQn9CcZd9YnovE5mfiLEQ',NULL,'167.94.138.36','Mozilla/5.0 (compatible; CensysInspect/1.1; +https://about.censys.io/)','YTozOntzOjY6Il90b2tlbiI7czo0MDoibDNCU29LaktkZkNCT3lLNXFMcjlwOEZ5OWU1U2t5alQ5dmhMVjdYdiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747282300),('48p8WV0T0Qws12Hf9V9mpo4Cpa8398jgiFf3eTpV',NULL,'179.43.128.106','Mozilla/5.0 (X11; U; Linux i686; en-US) AppleWebKit/532.4 (KHTML, like Gecko) Chrome/4.0.237.0 Safari/532.4 Debian','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiNWpHR3RONU81dGxGaEhtcHhDQ2xheTBzQlljVW1SOHBrMGZtWlR4TSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2giO31zOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czoyMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2giO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1747308760),('4p1r6AUtZQOxVw7CEmIP7Ps8X1rSGhQqTLGGzLwf',NULL,'185.242.226.159','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/88.0.4324.190 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiU3k3aFBndmRRZTRzNmtVRWEzV2xZaWNLNlZtOUFDa2RONFVTcTVXMSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747214593),('5RFC7WmRTzBect1E2y7x9LCNq2pO8W03Vv0YbEOE',NULL,'79.124.58.198','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/78.0.3904.108 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiN3RSUjRFb2tieU9xWHc1Nlo0S1JFeFhGS3VrNHpxaUZpRklZT1VVNyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTI6Imh0dHBzOi8vMTYxLjEzMi40MS41My8/WERFQlVHX1NFU1NJT05fU1RBUlQ9cGhwc3Rvcm0iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1747179820),('6D5hEyR0FDxSMmjHp9HZChHpLhgwSHuLYzAg7qnY',NULL,'121.229.3.166','Custom-AsyncHttpClient','YTozOntzOjY6Il90b2tlbiI7czo0MDoiRlBRa095bXZ2eWJMNFdwV0s4dmJPWEVUNk92Zm4ydHVDVlI0VEROayI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODk6Imh0dHBzOi8vMTYxLjEzMi40MS41My9pbmRleC5waHA/bGFuZz0uLiUyRi4uJTJGLi4lMkYuLiUyRi4uJTJGLi4lMkYuLiUyRi4uJTJGdG1wJTJGaW5kZXgxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1747285449),('6lidpngDuG5cyJ55LxXqFxYtYBkgEEMAKkp1Kv6Q',NULL,'138.68.250.150','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/128.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSGFWUXlDRW5JbjRoeVE1ZkxDN2xqcmhENnN5d2xQWFIxekpBa3dlbCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747265632),('6Rl2XgiN8R0rpfuYJqdRQtHUDPPG1YWprxBTx6if',NULL,'194.50.16.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:124.0) Gecko/20100101 Firefox/124.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoiajV6V0t3RkpCY2lmd0c0ZXA2RzhqM0NTTkFIMnN4UXZKcmZKSTNTayI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747268520),('6uCAjfuGN8VdLhJ7CnbqOfiZMklnupUuXWV8nEZ0',NULL,'185.242.226.159','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/88.0.4324.190 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoibUZZRkRNM0dXMWpXT1lDRXRnNmZEVmhaakZCZzNyb1R3T29UUmVDRSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747181128),('8MY2SEJWQdPuftRhVtk4TSKUNfUyy7GRvJF4Z3gX',NULL,'104.234.115.134','\'Mozilla/5.0 (compatible; GenomeCrawlerd/1.0; +https://www.nokia.com/genomecrawler)\'','YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1psVGh6Sm8xNGdRcUF1dW5wRmFUUXBGOVhjcVpwUndhbkV1WUI2cSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747174364),('bWWzZxs0jlIQesjRiaI0SxC8ivwQ2NxsjQjPUjqu',NULL,'152.32.142.138','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36 Edg/120.0.0.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoiaGJVaFhFbFlGY25oenU1eTlMajZoZmtxVnl5eUhod3lzamxmRjc5ZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747255991),('By8f9Q1b8ZteVOgQKNNy8JWPU1mLErYoVejH8UPy',NULL,'20.15.201.64','Mozilla/5.0 zgrab/0.x','YTozOntzOjY6Il90b2tlbiI7czo0MDoiajltam9uUUd5SGk0NGF2Q0ZKY0drbUs5UEJMR0JRS3h1TkgwM2ZvYiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747213853),('DU6B6Fsx2S3ucYyMFhZmxeP4QAjcUKYkM6yEO0c4',3,'181.224.221.5','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36','YTo2OntzOjY6Il90b2tlbiI7czo0MDoiQTlBc3NjZGNVeHRYOVh6aWF3OVV3eWdZdEtVNFB2b3REM2RYUFVvMCI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjQyOiJodHRwczovL2JpLmRic3VpdGUudGVjaC9hZG1pbi91c2Vycy9jcmVhdGUiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aTozO3M6MTc6InBhc3N3b3JkX2hhc2hfd2ViIjtzOjYwOiIkMnkkMTIkSDBoWjdUYXhkNngyVkNnSGw0dVJOLmdtbEhNb2pDWFJMWTRHZi9XdHFCdU40dktySVNEQlMiO30=',1747328172),('E3nt3B3RFUkLGa20Y5537hTlcsZUZuFVai8k7s9x',NULL,'185.242.226.159','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/88.0.4324.190 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiUk1kVXEwWmxkMDRDUmRiS2l1Y25WaHU5VThnbXdoUlQzVmh5VmpYRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747318877),('eGbeVdkM8AfTLB3D9vTK8kLsC9BPrCKHE1Zyac04',NULL,'162.142.125.201','Mozilla/5.0 (compatible; CensysInspect/1.1; +https://about.censys.io/)','YTozOntzOjY6Il90b2tlbiI7czo0MDoialpDWUxSaE9MWlgzUzNURER2Q1E5ckdzaEV6a2F4a1prTHROVm1zSCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747285163),('ESbyKuIWlOHII5JsjdfPt1IcGDLTCDnqSbTGnNi0',NULL,'3.143.33.63','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) Chrome/126.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiWGtDTTB0MW9FOWVsWkozS2xpSmpvYjdJdzROOE9RS2xrUmtpUDlCbyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747310635),('eXdusL0sGqMHMSraF6lCGsswyVLnpYXJpx7aGxNf',NULL,'8.208.10.94','Go-http-client/1.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiWER3TUFyWk1NenQ4SGpmTnRvTHlEOE9KQTR3U0pjUWFyNVFpRTM2ciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vMTYxLjEzMi40MS41My8/bmFtZT1leGFtcGxlLmNvbSZ0eXBlPUEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1747188697),('FfTrfpnTq1BSni0Smx2Dw1yal9QLOkpZugNMkBgG',NULL,'104.234.115.215','\'Mozilla/5.0 (compatible; GenomeCrawlerd/1.0; +https://www.nokia.com/genomecrawler)\'','YTozOntzOjY6Il90b2tlbiI7czo0MDoibm9WMm9LbmREWmxicW1GaXNWdWp1RTdIMUlYTzFpdnVEZnozUXpabiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747298550),('FqHFGVzYCJ3wgbKwcRoyUSffTkAUd1y8PEfs6vMi',NULL,'121.229.3.166','Custom-AsyncHttpClient','YTozOntzOjY6Il90b2tlbiI7czo0MDoiZWdRUllrNGxuN1FRT3ZCUktQNEhLdEZOUk9LN0ZKdDMzQmcwMGRHTyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTQ3OiJodHRwczovLzE2MS4xMzIuNDEuNTMvaW5kZXgucGhwP2Z1bmN0aW9uPWNhbGxfdXNlcl9mdW5jX2FycmF5JnM9JTJGaW5kZXglMkYlNUN0aGluayU1Q2FwcCUyRmludm9rZWZ1bmN0aW9uJnZhcnMlNUIwJTVEPW1kNSZ2YXJzJTVCMSU1RCU1QjAlNUQ9SGVsbG8iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1747285447),('FWJtZIMksP5ycawKRbIPb3fZyOqqR4lhCUI6Dxvr',NULL,'35.241.157.174','python-requests/2.32.3','YTozOntzOjY6Il90b2tlbiI7czo0MDoiMGxsOUNEMkJZWG5Tc2h2Q1RqMFE4YlJHcmJZZmVuTkFsTTJsVXk3MiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747189624),('ggamhnXGn3yWq0h4HRcM4vcc57cHy4hqStgXQPEn',NULL,'135.237.127.14','Mozilla/5.0 zgrab/0.x','YTozOntzOjY6Il90b2tlbiI7czo0MDoiVHF0YjQ2QWpJc2EwVDN5WjVsYU1HOXJ6bExBNWtKYVk4WHVDVDJ0OSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747314585),('h1yFSUFxaSddiQRccIcM0SfV2YY5zbIFZc1ydPzQ',NULL,'155.2.190.8','WanScannerBot/1.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoidmRoaDFNaE1IblBnZVY2RnNoM01XTGprSERZb24wR0tQN0JsU1plTSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmkuZGJzdWl0ZS50ZWNoL2xvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1747275341),('HnY7QpGPBZ3dUS6sYYpCrlIFvpnbimWKwXDX26cs',NULL,'81.68.234.150','Mozilla/5.0 (Linux; Android 10; LIO-AN00 Build/HUAWEILIO-AN00; wv) MicroMessenger Weixin QQ AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/78.0.3904.62 XWEB/2692 MMWEBSDK/200901 Mobile Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiUW1mUElGV05Wd1duMjNHNnhvSVVtMFVvVXdLOEoxVVA3TEJlbDRVTCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmkuZGJzdWl0ZS50ZWNoL2xvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1747310071),('Hu05HQ7Y9ASpTZkBwhwaFeL0QPXUCh7K8lZ5jyr3',NULL,'35.203.210.77','Expanse, a Palo Alto Networks company, searches across the global IPv4 space multiple times per day to identify customers&#39; presences on the Internet. If you would like to be excluded from our scans, please send IP addresses/domains to: scaninfo@paloaltonetworks.com','YTozOntzOjY6Il90b2tlbiI7czo0MDoiM2hQSzIzRXVwRUJxUGMzb0g0bEtua1QycGM1RFI3YUV6ek1vYVJpaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747306937),('IEjJYSk8YnmzjCUgJtfAK57NhhsJPK7J0t0ZSMKe',NULL,'8.208.10.94','Go-http-client/1.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoianBIWU9Oa1c1SUNRdXBKQXl5U0djOGw1aUJ3RmZUVk1DWk1VNFQ0aCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NjY6Imh0dHBzOi8vMTYxLjEzMi40MS41My8/ZG5zPUg2UUJBQUFCQUFBQUFBQUFCMlY0WVcxd2JHVURZMjl0QUFBQkFBRSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747188698),('IL0bVqeZrl70w4HFaKQANSBAdfrTB2amHWM9x8Yp',NULL,'93.123.109.230','l9tcpid/v1.1.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoiZUhlQnJLZVBXZ1NNdW55ZFkzWlIwclNCcDEwY2trMnZSZTZWSjJGaiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747210994),('iuRopr7nErTqx6VH91NaIfy5STKjgQFNparRoXn4',NULL,'155.2.190.8','WanScannerBot/1.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoibHltczQ4TjIyTWNKODJZOWxERXRrT1lybEs2QmlOY3gwQzRFd1dCQyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747275332),('jHY9hywIBGQo5LtOqxqOPSlOJzRU5GXbM7g11hZC',NULL,'142.93.149.205','Mozilla/4.0 (compatible; MSIE 9.0; Windows NT 10.0; .NET4.0C; .NET4.0E; .NET CLR 2.0.50727; .NET CLR 3.0.30729; .NET CLR 3.5.30729)','YTozOntzOjY6Il90b2tlbiI7czo0MDoibEpzVUVISVhadG5rSXhsZGFadVpGY1hybVp1ZndsQzYzRWhMTFFBQSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747304343),('JLZHKxo9JH5ZDnWY45kSvSZiJl0nffeHHaYsfjJn',NULL,'147.182.205.4','Mozilla/4.0 (compatible; MSIE 9.0; Windows NT 10.0; .NET4.0C; .NET4.0E; .NET CLR 2.0.50727; .NET CLR 3.0.30729; .NET CLR 3.5.30729)','YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ2c3UTJyRGFGYjdwUHhCSktsQk5Iek1nVk9ZQlMyWnJFUHRqSmsxUSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747200259),('kgesml2F0uqccXV8b5L3jlFh5ja2TmcPyMEhr9tH',NULL,'15.204.37.83','Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:134.0) Gecko/20100101 Firefox/134.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoidWVmN0gwRmFTQnBKQjRtbTlxT0JJaDNYdkxuelRxdE5tWjVnTUEzMSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747185370),('KR8In0EBPYhvB3BGkKZAaIGDGpIVMOeZYlqK9IPn',NULL,'179.43.128.106','Mozilla/5.0 (Macintosh; U; PPC Mac OS X; en) AppleWebKit/125.2 (KHTML, like Gecko) Safari/125.8','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiQjczcWlzelRJMHJGVmN3Nng2T2hnMTVWVWVWeU5wT1J4elZmdFdUbyI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2gvaW5kZXgucGhwIjt9czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vYmkuZGJzdWl0ZS50ZWNoL2luZGV4LnBocCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747308759),('KuO3WMsw3hz5Y3JdncHM3Nco938JaWDFFDW8zX4m',NULL,'155.2.190.8','WanScannerBot/1.0','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiblVaME93Y2I2WnZocnB1MFljZFl0WUxTZlQ1MzNpZU42MUR6b1I3USI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2giO31zOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czoyMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2giO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1747275338),('LIv3YFQ6NbnqEv584ujbUHMPYGWCBUh3bpYggQap',NULL,'162.142.125.45','Mozilla/5.0 (compatible; CensysInspect/1.1; +https://about.censys.io/)','YTozOntzOjY6Il90b2tlbiI7czo0MDoib3MyMDlKYTNsejdyYzgyT3kyc3RaNktRTUdTU0VsSzBvZzJVWUc2NiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747315981),('mGmBlZXrMpHhyDnhYKZROsI4QQwYdtruTVmK3AQk',NULL,'20.80.88.160','Mozilla/5.0 zgrab/0.x','YTozOntzOjY6Il90b2tlbiI7czo0MDoiVGtlOXpsWTR2MVFYR3BTM1ZBV0lPWWJxRjNLYjNrRzh5M3JzRWdvYSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vMTYxLjEzMi40MS41My9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747239088),('mXOWgMXkoew8TiVXRY8HbCU7rG3l8mvCCMPZErOY',NULL,'93.123.109.230','l9tcpid/v1.1.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoiOXlybDlFVjRSaTluUWhVdnRqODQ3NXVOWFY3bEVBazhiYXlmV3ZXeCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747300068),('Nd9ThAq5mFL3n2K356nAWQIRDNBkv4URINF01kB7',NULL,'142.93.149.205','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiTlZGQVhSUlp0MjlQV01sQWNESXJLYzNPd05HS2RMNzcyVWRWckNLZyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747304340),('oFKrWH1AJvAD8XnYoiKlRczmJQTS6qJklku0Terv',NULL,'185.242.226.159','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/88.0.4324.190 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiN0l1bnl1NHdwc05PNlU3VTByN2tLTndRM1NETmMzZ0FSbkthdGU5bSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747250557),('oLjMJq1fOWJg4ksYQsxG3E36dNZcLyTW0KnPVZJp',NULL,'87.236.176.202','Mozilla/5.0 (compatible; InternetMeasurement/1.0; +https://internet-measurement.com/)','YTozOntzOjY6Il90b2tlbiI7czo0MDoiQlQybTlxY1RteW05OFBWWTI0b3FJTTBzcU5kRHZxQlk0bmFERWYwWiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747301517),('paKeAodFj441yF1jCTOVzFSiAgYm3vzQuT3e6ksi',NULL,'45.156.129.46','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/60.0.3112.113 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiOUVnMm43ZVlscW1NZkNCY0tWRDRvS0VOU0dzSkxEbFp4UHZIRkVSRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747216097),('pKf1q9v0SV6TZHbzi0QKcvEoeKGHYNpmgMX43rPw',NULL,'81.68.234.150','Mozilla/5.0 (Linux; Android 10; LIO-AN00 Build/HUAWEILIO-AN00; wv) MicroMessenger Weixin QQ AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/78.0.3904.62 XWEB/2692 MMWEBSDK/200901 Mobile Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiTmZ2U1RZY050VmhuT0JWY3B6d2ZNd1pFeUtOTjY4WThPeUVNT3M0WSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2giO31zOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czoyMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2giO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1747310069),('PxxrS98oOPZ9y5bBfAayE8IRYPnZspeQG6UxCn5Y',NULL,'45.156.130.6','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/60.0.3112.113 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiNGU5bjFRSkQ5RG4xRUJ2YTkxaGpZUldxUms0WHVMcndVVTVpYnkxMSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747168656),('PySAaJDvXUcWSTm259tBEdbWWTvuwPfAUq6YZuGk',NULL,'64.62.156.99','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36 OPR/94.0.0.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoiUDdpT3NYVDgwbUxreGM3eWNjWDVMSnh3VXczU2xSa2dTdTJrQ1p3bSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747272759),('Q7CBA58XBh4J9BoE9EBarczwoa0xtGk9UMgk1K6Y',NULL,'121.229.3.166','Custom-AsyncHttpClient','YTozOntzOjY6Il90b2tlbiI7czo0MDoiVWVDSXhsSGVGUkR5R0RZcUlNejRYSkNhajJqdGoxQWw5Z1lEc2loTiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjAwOiJodHRwczovLzE2MS4xMzIuNDEuNTMvaW5kZXgucGhwPyUyRiUzQyUzRmVjaG8lMjhtZDUlMjglMjJoaSUyMiUyOSUyOSUzQiUzRiUzRSUyMCUyRnRtcCUyRmluZGV4MS5waHA9JmNvbmZpZy1jcmVhdGUlMjAlMkY9Jmxhbmc9Li4lMkYuLiUyRi4uJTJGLi4lMkYuLiUyRi4uJTJGLi4lMkYuLiUyRnVzciUyRmxvY2FsJTJGbGliJTJGcGhwJTJGcGVhcmNtZCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747285448),('qcYdew4gKt3N49oxW3W0EPRyeQFJHZ6D52x7RxZN',NULL,'180.149.125.172','Mozilla/5.0 (Windows NT 5.1; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/60.0.3112.90 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiR1Rqb09leGluYnAxQ0VGNXB3VmNMalhmSk9oYXJNV0pMN0dvOFFIRSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747309012),('QshPsPdxedEuENifhUwEgW4VcrxmS4dcnU4M0j5R',NULL,'65.49.20.66','Mozilla/5.0 (Windows NT 6.1; WOW64; rv:54.0) Gecko/20100101 Firefox/54.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoiakplNGtEZ1VoTk1jbm51akVVYzlZVzNldlkwc1lNbEIyYjVZYjUwdSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747216967),('R2Llxhvftun9tew9u9VVEpjD1biDfKhJBHl4uBw7',NULL,'66.240.236.116','Mozilla/5.0 zgrab/0.x','YTozOntzOjY6Il90b2tlbiI7czo0MDoiMUY3Zm9GMzFIOEVoMXBPanFpUXhWd0ZnRUJTSml0SnZxeHoyMHpYeSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747291773),('rNVa0fbyIcnUesdEUBO3rKaDXxDX6cpyUWv2Kr2R',NULL,'150.136.76.116','Custom-AsyncHttpClient','YTozOntzOjY6Il90b2tlbiI7czo0MDoicmNHNms5QzFRdzRocWZ4YnJ2eFFJMmxXQ0lseGh4OE1FcVNpdm9mcyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTQ3OiJodHRwczovLzE2MS4xMzIuNDEuNTMvaW5kZXgucGhwP2Z1bmN0aW9uPWNhbGxfdXNlcl9mdW5jX2FycmF5JnM9JTJGaW5kZXglMkYlNUN0aGluayU1Q2FwcCUyRmludm9rZWZ1bmN0aW9uJnZhcnMlNUIwJTVEPW1kNSZ2YXJzJTVCMSU1RCU1QjAlNUQ9SGVsbG8iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1747319245),('ry7p4oGNP3RpUb3Mv9RZwv8VIHKnGa4fuCQ48sww',NULL,'34.34.173.16','python-requests/2.32.3','YTozOntzOjY6Il90b2tlbiI7czo0MDoiZXcyeXdTVGpsRzZ6M052N1RLUlhxbUExYVJvRGI5Y2t5OXFoTFA2aiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747264872),('shgRSr1QyQTLnMxBJAqsDVjeF9G1fYUSKepgUO4C',NULL,'65.49.20.66','Mozilla/5.0 (Windows NT 6.1; WOW64; rv:54.0) Gecko/20100101 Firefox/54.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoibExzY3dic01FZExMYkFuY1ZrNHJUVXg5allzWnlmZHhoS3hZZ2RtMCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747216458),('sWlkCpfj8m8od8vOnhUZresXlmzAMrbAytTOQI8V',NULL,'188.124.37.76','python-requests/2.32.3','YTozOntzOjY6Il90b2tlbiI7czo0MDoiczFUSjY1cXZaSEU1em9xMmVWVU5BZDFZVHRtbHlWWmhLVHpoRzBISSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747301127),('T9JVdeEbaySXFPeoy6rn8Vk8M5uQ5qJBmoSZpVLx',NULL,'194.233.72.214','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/81.0.4044.129 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSmlJU0cxZUlVVHZmWUg3YlFiNUtzdUpRZlBpRWpDbGo2bmtNUGNKcCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747240066),('tgufywxJcrAHNgrgIgUZu2tOKpS8ol0xnBOT1qHC',NULL,'64.62.156.100','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36 OPR/94.0.0.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoidmpWNjZiWjM2WHd5UThEY1AzQ1BxODhoVU1YYlhYWnJ0a0JZdnVRQiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747273294),('twIo5B8V9YDIJoC7wIPoopreTGrjPbviZkWvIOUD',NULL,'150.136.76.116','Custom-AsyncHttpClient','YTozOntzOjY6Il90b2tlbiI7czo0MDoiRmt0NmRKSWpWSDBhZmZvSHdSVE1jSFB4V2lQOE05VUZJcmQ3WUZabiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODk6Imh0dHBzOi8vMTYxLjEzMi40MS41My9pbmRleC5waHA/bGFuZz0uLiUyRi4uJTJGLi4lMkYuLiUyRi4uJTJGLi4lMkYuLiUyRi4uJTJGdG1wJTJGaW5kZXgxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1747319249),('UZpAxoYTBhfBxmYKzYjqVet6R1LJ5cU1Jmw5ak5M',NULL,'172.104.187.45','Mozilla/5.0 (X11; Linux x86_64) Chrome/98.0.4758.132 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiUWprbjdYd2JXU0hJYWttaXlHMHJOcW15R1FSaU9tS09YWFU1ZkFMcCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747210790),('vihyDG3ky77IJCBwYEV7bXeqw2ckb4nUNkQtijb4',NULL,'185.242.226.159','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/88.0.4324.190 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiZHZYTFBHajE2eXdBSHBPclh0WUdHSHRLbE9oMEVzQ2dQZWdXdTNWMCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747284672),('vPXnP57CvYNhfFoIr4QxKtV4IMyNueAbsC16Miii',NULL,'147.182.205.4','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiMHh5Z2lqZ2p3clRUQTVpY2VrS1dSSzRzT3RiZEdZRDhhdFY1UXJuciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747200256),('vWQlISQBoSux1jADbB0WWDwBOivlZk2WkMwNV9uH',NULL,'165.154.118.50','curl/7.29.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoiN3lQTU1rSVNndzVwb3UyTFBTTWNzWU1MdkRyckltY20ydEV5N1lFbiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747271145),('W3cpr1fEiD9xaWI2J2EeQN8rheQVFGoI6GDOeett',NULL,'45.156.130.4','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/60.0.3112.113 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiVGhKZDdKS3NtYU1sajJXREJrdTJMaFpBSDlDeDFCb1hGZVZRNG5JZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747254270),('WUctS5ZcssV1hnDe2wXPDvQ8hxjCNtuBInn9rbSr',NULL,'164.92.129.92','Mozilla/5.0 (X11; Linux x86_64; rv:136.0) Gecko/20100101 Firefox/136.0','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZkxxdUZOaFhGWjJYVENVWUYxSHAyYU5zOHFLMFdNdjdFeFVpOVBZTiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2giO31zOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czoyMzoiaHR0cHM6Ly9iaS5kYnN1aXRlLnRlY2giO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1747323814),('wUU3eBO7JP0mxxcfeTqs1HBW737eWWb342J8tjKD',NULL,'167.94.138.119','Mozilla/5.0 (compatible; CensysInspect/1.1; +https://about.censys.io/)','YTozOntzOjY6Il90b2tlbiI7czo0MDoickhEcDBFbktuMXByUnh4TUkyZDlGdzBPWnExVkJvYjBkMExwam5JTyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747327246),('xX1DGwXEcze106LHiwl5UMrVUZozxpxGFtSELtSa',NULL,'147.185.133.153','Expanse, a Palo Alto Networks company, searches across the global IPv4 space multiple times per day to identify customers&#39; presences on the Internet. If you would like to be excluded from our scans, please send IP addresses/domains to: scaninfo@paloaltonetworks.com','YTozOntzOjY6Il90b2tlbiI7czo0MDoiMWJ6OVhraE9tRkh2N05DNWw4Wk81TkZ3NzlUcXB6WndEYVBla2xYcCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747210369),('YeFOCWwYMYaOmeu9DRyRJspXyFMcTmLiv48b8svh',NULL,'104.152.52.241','curl/7.61.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiMHdQNTJ6T3lKWGs4RUF3eXJUTlBKckxjNDdiMnF2OGJjN21DMkJGNiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747194007),('ypUbq4b6G5E5bZ0MORaMHzQOesybjOmLTVpryfMU',NULL,'8.208.10.94','Go-http-client/1.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ1BFSnBtWFJ2NVRqaG9rNFI1eVdVVWF2MDJ0R1ZMZW9vd1g5alhsYSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NjY6Imh0dHBzOi8vMTYxLjEzMi40MS41My8/ZG5zPTd1a0JBQUFCQUFBQUFBQUFCMlY0WVcxd2JHVURZMjl0QUFBQkFBRSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747188695),('YsU9H4I3FpEfI4CQJE7n6qOddATT5GaQ4QJ0O3TT',NULL,'165.154.206.139','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/586.38 (KHTML, like Gecko) Chrome/89.0.2344 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoic3BFYmF1N1VyWFBIcm5iWWQ4S0VkYmNJckVsTDkyOUMzR01aMEVmVSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747271170),('YTBn8Sd9iAaGxOstqaKywZCFqtPCGb0wCDkaIyRd',NULL,'167.94.145.109','Mozilla/5.0 (compatible; CensysInspect/1.1; +https://about.censys.io/)','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSGFQUjk5UTg1UldjcVhydXN1RGZ1cExqV1BvQmVzczJsVXRNTFpSdiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747307618),('Z5E4JoJoKSjj3OKkrmxdoj55r043sp7tcKzXbBVT',NULL,'45.156.128.45','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/60.0.3112.113 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoidDF5d3V3cFplbHNpbGtmbFpkR21oRDd6OVpadHZSRjc4Wjc4Q1dMciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747243830),('Z87ZgzARavezVpbFVltFaLNlkEtVrBPxsANaIYA3',NULL,'167.99.49.68','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Mobile Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoidHJQTHJ1WGF1b0JxdXdPNG5sbzE4UUNUUHBVVGxPaXFneHRYQllCSyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vMTYxLjEzMi40MS41My8/eGRlYnVnaW5mbz0iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1747306476),('zpNb26hpchoFtdbVx2uxqrL3Do5SMES18rHzQwx4',NULL,'79.124.58.198','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/78.0.3904.108 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2wwVnZxdExtZTl6TkJnaWE1TVlKNGpvQkhyd3R2aEVTekl3YVN6TCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTI6Imh0dHBzOi8vMTYxLjEzMi40MS41My8/WERFQlVHX1NFU1NJT05fU1RBUlQ9cGhwc3Rvcm0iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1747275339),('ZQZ5XCtSRrHrQiEZjsrrjei58OKmp712K86KAsT1',NULL,'164.92.129.92','Mozilla/5.0 (X11; Linux x86_64; rv:136.0) Gecko/20100101 Firefox/136.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoiYnYyNk1wYUFPdER0eTVDUjk2VExIa3JiZW9FRkp6ME5rd3VzbVo2SiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vYmkuZGJzdWl0ZS50ZWNoL2xvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1747323819),('zRAMCua9imEkP4EB9CisSwn4QKP0FuxtySe0w06r',NULL,'8.208.10.94','Go-http-client/1.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoidjJ3QVg2MW0zM1A1cXd4MHh6bU9qN3lHTllhS050QXk2cWY0V09DZyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vMTYxLjEzMi40MS41My8/bmFtZT1leGFtcGxlLmNvbSZ0eXBlPUEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1747188700),('zRMRDz7a2KeLc4JBLyekLSHXuEnDRL0w5vteh8IC',NULL,'45.156.128.129','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/60.0.3112.113 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoib1N4QkloU01yWWRzakpHY3NROE9rV3ZoeHFMTjB0ZWZaTzZid0NneCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747269916),('ZvLqCdTrBExqX3ce7mGUPxUtiDYLmOzFMlRW2pt9',NULL,'185.180.140.103','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/60.0.3112.113 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0Z0S1A3UE5JaVROaVFOSHZIdHBtR01LV3lDNW4wUjFBMkdEcmxzcCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vMTYxLjEzMi40MS41MyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1747261320);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (3,'Administrador General','administrador@digito.pe',NULL,'$2y$12$H0hZ7Taxd6x2VCgHl4uRN.gmlHMojCXRLY4Gf/WtqBuN4vKrISDBS','p8kEMJwX8eqMEBlCQdhedxjx12OZnARqsMTjjS7dGMyWWaCEmMMi0wWNWPKy','2025-04-22 01:48:28','2025-04-22 17:32:24',NULL,1,0),(10,'Administrador Digito','bchuco@digito.pe',NULL,'$2y$12$KIgmOmkFSPDyu/lt8KI6Ee3ftD1h3HqEIY1Kvf8ho9Tg8EuBHU7JW','mFhUbcndYZknoaxJKMgYck3nyxHhKH1CxnAKOE7XG68MLJB2uvEEJObrcM0P','2025-04-22 12:37:21','2025-04-22 12:37:21',NULL,0,1),(13,'Administrador Strategio','bchuco@strategio.pe',NULL,'$2y$12$l/9DgdnG1g4CI7FEZrOUBOH6cxYiE1lBtUz0oiAfwOyDAfoLOQxKm',NULL,'2025-04-22 12:54:29','2025-04-22 12:54:29',5,0,1),(14,'Carlos Perez','carlosperez@strategio.pe',NULL,'$2y$12$COPMnDc0ABuoC4hdVwx7HOr0FcPUUMTGfvs4hNSAvCsd.4h6sUF5K','V51aj4xxH8hLb5BiQJoIXjSCaDNU0QKGjfmcT4XWkbjT8IiqrJs6HWACa3o3','2025-04-22 13:00:40','2025-04-22 13:00:40',5,0,0),(15,'Admin Vidarq','adminvidarq@vidarq.pe',NULL,'$2y$12$cfepki1gfH8EpR5vYApve.E0nuR2fwJmxJ90IP0UH16GMb0LHi/7W',NULL,'2025-04-22 19:44:37','2025-04-22 19:44:51',6,0,1),(16,'Bryann Chuco','bchuco2025@digito.pe',NULL,'$2y$12$CDelZ4G.EeIbJFDENZYw6eGF/Yx7QxX0.qC6BW70vcuCBS26jHDNu',NULL,'2025-04-22 20:15:20','2025-04-22 20:15:20',6,0,0),(17,'Luis Araujo','laraujo@tempuslapaz.pe',NULL,'$2y$12$Gt.btCJrff4UMMMGyOzL8.zNjUhDvW2VtnfRF6IIONDg6GNNJOkpG',NULL,'2025-04-22 20:28:37','2025-04-22 21:09:47',9,0,0),(18,'Fernando Paz','fpaz@tempuslapaz.pe',NULL,'$2y$12$ZOEBjor9NVQFa/ne4kwHOO2bbwsmV4D28Yy5quNM1Zt5IyFt9.Bx6',NULL,'2025-04-22 21:06:40','2025-04-22 21:08:22',9,0,0),(19,'Daniel Hurtado','dhurtado@tempuslapaz.pe',NULL,'$2y$12$jbXEPIelZ1EDa7IuFc8Tge88HWwlJo9OMtR3AqYBhLXFxSOlfed4C',NULL,'2025-04-22 21:08:08','2025-04-22 21:11:47',9,0,0),(20,'Luis Lopez','luis.lopez@tempuslapaz.pe',NULL,'$2y$12$6rP/b2zezh1zc9t3B7CgluEdC8bi83Hn7BhZU83Cv0mUdci2iQOZy',NULL,'2025-04-22 21:15:19','2025-04-22 21:15:19',9,0,0),(21,'Julio Nalvarte','julio.nalvarte@tempuslapaz.pe',NULL,'$2y$12$gQ08sgpitQf6E6MOaSdtPePfARn7vJlOpqPSMc6KB3hvVAwyEzmjO',NULL,'2025-04-22 21:16:10','2025-04-22 21:16:10',9,0,0),(22,'Martín Lopez','martin.lopez@tempuslapaz.pe',NULL,'$2y$12$RN3gW6IUH.C1YKwZ6QqtguXBUfuxtP8vTOqRAVGzSgDbI07f5QZda',NULL,'2025-04-22 21:17:05','2025-04-22 21:19:45',9,0,0),(23,'Sharon Bueno','sbueno@tempuslapaz.pe',NULL,'$2y$12$S6WFOj8xp9culgJaDfJjpOZzBKFqO.0Xj0CP.9pFRuT1wIVF9g3pC',NULL,'2025-04-22 21:18:59','2025-04-22 21:18:59',9,0,0),(24,'Maricielo Gamboa','mgamboa@tempuslapaz.pe',NULL,'$2y$12$YLSCE375Wd224VKx68IaMOQG0sAUq5Hp45weq4D6DjP4aZpDTNtie',NULL,'2025-04-22 21:20:24','2025-04-22 21:20:24',9,0,0),(26,'Luis Araujo','laraujo@strategio.pe',NULL,'$2y$12$CUr2.SCOlIUtLghmWR9Kx.ZTmsJmKV.WuwXpNxDl4YfsAukxptt0e',NULL,'2025-04-29 02:20:39','2025-04-29 02:20:39',NULL,1,0);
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

-- Dump completed on 2025-05-15 12:09:36
