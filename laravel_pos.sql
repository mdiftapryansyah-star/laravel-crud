-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: 127.0.0.1    Database: laravel_pos
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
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
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL,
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
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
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
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL,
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
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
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
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_12_11_154000_create_products_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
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
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `products` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `image` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `price` bigint(20) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'laptop-asus-rog.jpg','Laptop ASUS ROG','Laptop gaming performa tinggi',15000000,10,'2026-12-11 08:48:23','2026-12-11 08:48:23'),(2,'mouse-logitech-wireless.jpg','Mouse Logitech Wireless','Mouse ergonomis tanpa kabel',350000,25,'2026-12-11 08:48:23','2026-12-11 08:48:23'),(3,'prod-1.jpg','Pariatur','Qui est sequi necessitatibus veniam nulla esse non qui.',33157,51,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(4,'prod-3.jpg','Soluta','Aut vitae aut error asperiores.',80846,51,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(5,'prod-5.jpg','Excepturi','Et est molestiae rem esse minus neque quo occaecati.',66695,61,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(6,'prod-5.jpg','Optio','Non aliquam distinctio quaerat tenetur alias explicabo amet.',43341,86,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(7,'prod-5.jpg','Saepe','Quas sed hic in quia iste.',70174,58,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(8,'prod-3.jpg','Sint','Architecto possimus ratione omnis incidunt repellendus.',27646,39,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(9,'prod-4.jpg','Natus','Ut non pariatur itaque vero quia magnam.',9986,34,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(10,'prod-4.jpg','Quo','Laboriosam et et quibusdam nobis eos.',79205,47,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(11,'prod-4.jpg','Omnis','Officiis ab quibusdam dolorem occaecati odit.',67887,20,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(12,'prod-4.jpg','Porro','Necessitatibus soluta quos mollitia.',39030,71,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(13,'prod-5.jpg','Perferendis','Sapiente atque quia ad et perspiciatis minus quam.',58889,28,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(14,'prod-3.jpg','Commodi','Tempora cum ex rem consequatur quia eum eum.',66491,45,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(15,'prod-4.jpg','Enim','Voluptas laborum natus unde occaecati quia qui quod autem.',40267,21,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(16,'prod-4.jpg','Maiores','Sed enim possimus dolor dolorem sed ullam quod.',60243,21,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(17,'prod-5.jpg','Assumenda','Nemo adipisci in aliquid quam.',26082,11,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(18,'prod-3.jpg','Dolorem','Fuga vel asperiores sit et sed.',10896,14,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(19,'prod-1.jpg','Optio','Sed quasi aut in et enim magni.',32839,27,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(20,'prod-3.jpg','Ea','Aut sint qui delectus.',27907,54,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(21,'prod-1.jpg','Repellendus','Molestiae voluptatem adipisci beatae nulla aspernatur.',82322,68,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(22,'prod-4.jpg','Et','Quaerat omnis consequatur perferendis aut error quo.',22068,92,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(23,'prod-5.jpg','Et','Quia earum qui vitae et sed eos.',57518,6,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(24,'prod-5.jpg','Recusandae','Molestiae nihil doloremque in magnam reiciendis cumque dolorem.',35853,65,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(25,'prod-4.jpg','Omnis','Inventore dicta similique dolor sint sed quibusdam omnis.',5653,12,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(26,'prod-2.jpg','Dignissimos','Architecto quam qui est laborum.',27976,85,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(27,'prod-2.jpg','Fuga','Quia magnam iure voluptatem voluptates et eius.',60933,93,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(28,'prod-3.jpg','Sit','Molestiae saepe ducimus eum similique quibusdam quidem omnis.',51520,46,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(29,'prod-4.jpg','Non','Eos ratione odio ut non fuga amet.',87010,10,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(30,'prod-4.jpg','Qui','Laboriosam porro incidunt est dolores unde temporibus itaque.',60552,56,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(31,'prod-2.jpg','Necessitatibus','Veniam aut quam explicabo ad est.',53844,79,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(32,'prod-4.jpg','Totam','Facilis architecto rem odit aut.',59736,54,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(33,'prod-5.jpg','Eum','Magnam officia et occaecati saepe consequatur dolorem.',80602,68,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(34,'prod-2.jpg','Minus','Quisquam mollitia est eaque magnam assumenda nesciunt.',46028,59,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(35,'prod-3.jpg','Necessitatibus','Sint sint molestiae dignissimos rerum.',34680,8,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(36,'prod-3.jpg','Doloribus','Rerum dolores quia ab mollitia quae.',77477,96,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(37,'prod-2.jpg','Nemo','Sunt occaecati ducimus consequatur consequatur saepe eos corporis.',86116,60,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(38,'prod-1.jpg','Voluptatem','Sint dolores voluptates qui voluptatem rerum.',87868,91,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(39,'prod-1.jpg','Natus','Quia at et dolorem dolores architecto.',43912,66,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(40,'prod-3.jpg','Sint','Non quia et rerum quas non.',5591,29,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(41,'prod-4.jpg','Et','Odio necessitatibus perspiciatis consectetur aut et natus.',2075,56,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(42,'prod-2.jpg','Modi','Saepe enim in consequatur voluptatem quis.',28341,44,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(43,'prod-5.jpg','Excepturi','Sed non magni aperiam aut iusto cupiditate voluptatum.',81124,13,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(44,'prod-5.jpg','Commodi','Facere voluptatem vel sed iure commodi illo ab.',66343,43,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(45,'prod-3.jpg','Est','Non magni quo et qui eveniet ab officia.',56460,11,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(46,'prod-4.jpg','Odit','Voluptas quia enim voluptatum facere.',35976,27,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(47,'prod-2.jpg','Similique','Id impedit qui quod corrupti recusandae beatae commodi.',61827,70,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(48,'prod-1.jpg','Animi','Laborum voluptatem aut enim nulla libero veritatis veritatis.',20000,77,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(49,'prod-2.jpg','Tempore','Praesentium vitae amet non nihil pariatur.',9523,77,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(50,'prod-3.jpg','Aut','Necessitatibus ipsa voluptatem non eius eos eum.',6637,81,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(51,'prod-1.jpg','Praesentium','Nulla voluptatem praesentium est voluptates in id.',65115,35,'2026-12-11 08:50:01','2026-12-11 08:50:01'),(52,'prod-1.jpg','Vel','Voluptatibus ab odit fugiat esse ut.',1130,78,'2026-12-11 08:50:01','2026-12-11 08:50:01');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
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
INSERT INTO `sessions` VALUES ('f8iYyxnPhdfid15idBWr5MmjPiZGfzvV2xZ6IKy2',NULL,'127.0.0.1','Symfony','YTozOntzOjY6Il90b2tlbiI7czo0MDoiWnhLQlI3Vm56dWVLZzdDQktrWXZzaWxOc1lUbm1pNTdDUXplcTRDaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTY6Imh0dHA6Ly9sb2NhbGhvc3QiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797004705);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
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

-- Dump completed on 2026-12-11 22:59:16
