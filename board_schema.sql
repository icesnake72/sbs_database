-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: board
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
-- Table structure for table `boards`
--

DROP TABLE IF EXISTS `boards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `boards` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `description` text,
  `name` varchar(100) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `boards`
--

LOCK TABLES `boards` WRITE;
/*!40000 ALTER TABLE `boards` DISABLE KEYS */;
INSERT INTO `boards` VALUES (1,'2026-06-14 10:02:07.219771','테스트하는 자유게시판입니다.','자유게시판','2026-06-14 10:02:07.219771'),(3,'2026-06-20 09:57:22.417292','테스트하는 공지사항입니다.','공지사항','2026-06-20 09:57:22.417292'),(4,'2026-06-27 10:57:02.723620','테스트하는 광고게시판입니다','광고게시판','2026-06-27 11:02:11.719524'),(5,'2026-06-27 12:26:32.419907','테스트하는 유머게시판입니다.','유머게시판','2026-06-27 12:26:32.431106'),(6,'2026-06-28 11:25:07.413786','테스트하는 테스트 게시판입니다.','테스트 게시판','2026-06-28 11:25:07.413786'),(7,'2026-06-28 11:27:32.621315','테스트하는 테스트 게시판3입니다.','테스트 게시판3','2026-06-28 11:27:32.621872');
/*!40000 ALTER TABLE `boards` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `posts`
--

DROP TABLE IF EXISTS `posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `posts` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `body` text,
  `created_at` datetime(6) DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `user_id` bigint NOT NULL,
  `board_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK5lidm6cqbc7u4xhqpxm898qme` (`user_id`),
  KEY `FK78qo1gxd85rcxqojt2cpcmuj6` (`board_id`),
  CONSTRAINT `FK5lidm6cqbc7u4xhqpxm898qme` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FK78qo1gxd85rcxqojt2cpcmuj6` FOREIGN KEY (`board_id`) REFERENCES `boards` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `posts`
--

LOCK TABLES `posts` WRITE;
/*!40000 ALTER TABLE `posts` DISABLE KEYS */;
INSERT INTO `posts` VALUES (1,'본문 테스트입니다','2026-06-14 10:11:09.635469','글작성 테스트','2026-06-14 10:11:09.635469',1,1),(2,'본문 테스트입니다2 (수정함4)','2026-06-14 11:35:59.123352','글작성 테스트2(수정함4)','2026-06-28 12:09:55.734143',1,1),(4,'본문 테스트입니다5','2026-06-21 11:41:08.594404','글작성 테스트5','2026-06-21 11:41:08.606008',1,1),(5,'본문 테스트입니다6','2026-06-21 12:11:04.642369','글작성 테스트6','2026-06-21 12:11:04.652083',1,1),(6,'본문 테스트입니다7','2026-06-27 10:53:25.397062','글작성 테스트7','2026-06-27 10:53:25.419350',3,1),(7,'본문 테스트입니다8','2026-06-27 11:05:10.211989','글작성 테스트8','2026-06-27 11:05:10.221198',3,1),(8,'본문 테스트입니다8','2026-06-27 11:06:46.384172','글작성 테스트8','2026-06-27 11:06:46.384172',1,1);
/*!40000 ALTER TABLE `posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `refresh_token`
--

DROP TABLE IF EXISTS `refresh_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `refresh_token` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  `token` varchar(255) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKr4k4edos30bx9neoq81mdvwph` (`token`),
  UNIQUE KEY `UKf95ixxe7pa48ryn1awmh2evt7` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `refresh_token`
--

LOCK TABLES `refresh_token` WRITE;
/*!40000 ALTER TABLE `refresh_token` DISABLE KEYS */;
INSERT INTO `refresh_token` VALUES (3,'2026-06-28 11:24:20.386818','2026-06-28 21:26:59.147063','c5ab420f-e677-41c3-9096-412f8f18db69','2026-06-28 11:26:59.151023',3),(4,'2026-06-28 11:25:59.450778','2026-06-28 22:08:45.475356','72d2ac02-2051-4d4a-8652-5d901962a696','2026-06-28 12:08:45.492142',1);
/*!40000 ALTER TABLE `refresh_token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_profiles`
--

DROP TABLE IF EXISTS `user_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_profiles` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `birth` date DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `phone_number` varchar(30) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKe5h89rk3ijvdmaiig4srogdc6` (`user_id`),
  CONSTRAINT `FKjcad5nfve11khsnpwj1mv8frj` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_profiles`
--

LOCK TABLES `user_profiles` WRITE;
/*!40000 ALTER TABLE `user_profiles` DISABLE KEYS */;
INSERT INTO `user_profiles` VALUES (1,NULL,'2026-06-13 12:05:31.796607',NULL,'2026-06-13 12:05:31.796636',1),(3,NULL,'2026-06-13 12:22:39.113852',NULL,'2026-06-13 12:22:39.113852',3),(4,NULL,'2026-06-27 10:33:02.384349',NULL,'2026-06-27 10:33:02.385401',4);
/*!40000 ALTER TABLE `user_profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `email` varchar(500) NOT NULL,
  `nick_name` varchar(100) NOT NULL,
  `password` varchar(200) NOT NULL,
  `role` enum('ADMIN','USER') DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2026-06-13 12:05:31.695784','test001@gmail.com','테스트 사용자','$2a$10$c2YdvzragLgx9UzK8ANWieKQVuFQpQ9xPndaLcRLrSrvDOgxkIjju','USER','2026-06-13 12:05:31.695784'),(3,'2026-06-13 12:22:39.009148','admin@example.com','관리자1','$2a$10$nPXyLlvJdi8XCGwHxNv3PuqlXshnkLO.fTVbXNBkmgw6HMr4LNCd6','ADMIN','2026-06-13 12:22:39.009148'),(4,'2026-06-27 10:33:02.256784','test002@example.com','테스트사용자2','$2a$10$yiKkQkAI9c56P7t0gNFclesGO1e./YYJI8XwJPabt0ca6G9R8C2fy','USER','2026-06-27 10:33:02.334400');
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

-- Dump completed on 2026-06-28 12:37:33
