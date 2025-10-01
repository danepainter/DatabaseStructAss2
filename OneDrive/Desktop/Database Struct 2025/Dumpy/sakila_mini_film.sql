-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: sakila_mini
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `film`
--

DROP TABLE IF EXISTS `film`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `film` (
  `film_id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(128) NOT NULL,
  `description` text,
  `release_year` year DEFAULT NULL,
  `rating` enum('G','PG','PG-13','R','NC-17') DEFAULT 'G',
  `rental_duration` tinyint unsigned NOT NULL DEFAULT '3',
  `rental_rate` decimal(4,2) NOT NULL DEFAULT '2.99',
  `length` smallint unsigned DEFAULT NULL,
  `replacement_cost` decimal(5,2) NOT NULL DEFAULT '19.99',
  `language` varchar(20) NOT NULL,
  `category` varchar(25) NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`film_id`),
  KEY `idx_film_title` (`title`),
  KEY `idx_film_category` (`category`),
  KEY `idx_film_language` (`language`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `film`
--

LOCK TABLES `film` WRITE;
/*!40000 ALTER TABLE `film` DISABLE KEYS */;
INSERT INTO `film` VALUES (1,'ACADEMY DINOSAUR','Epic dinosaur documentary',2006,'PG',6,0.99,86,20.99,'English','Action','2025-09-29 23:29:04'),(2,'ACE GOLDFINGER','Spy thriller',2006,'PG-13',3,2.99,120,19.99,'English','Comedy','2025-09-29 23:29:04'),(3,'ADAPTATION HOLES','Comedy-drama',2006,'R',5,2.99,95,17.99,'English','Drama','2025-09-29 23:29:04'),(4,'ALIEN INVASION','Sci-fi blockbuster',2010,'PG-13',7,3.99,140,21.99,'English','Sci-Fi','2025-09-29 23:29:04'),(5,'FUNNY BONES','Stand-up comedy special',2018,'G',4,1.99,75,15.99,'French','Comedy','2025-09-29 23:29:04'),(6,'MIDNIGHT HORROR','Haunted mansion mystery',2015,'R',5,2.49,100,18.99,'English','Horror','2025-09-29 23:29:04'),(7,'LOVE STORY','Romantic classic',2000,'PG',3,1.99,110,14.99,'French','Romance','2025-09-29 23:29:04'),(8,'BATTLE HEROES','Action adventure',2020,'PG-13',6,3.99,150,25.99,'English','Action','2025-09-29 23:29:04'),(9,'GALAXY QUEST','Space odyssey',2005,'PG',6,2.99,130,22.99,'English','Sci-Fi','2025-09-29 23:29:04'),(10,'DARK CASTLE','Medieval fantasy',2012,'PG-13',5,3.49,145,23.99,'English','Fantasy','2025-09-29 23:29:04'),(11,'LAUGH OUT LOUD','Comedy collection',2019,'G',3,1.99,90,16.99,'French','Comedy','2025-09-29 23:29:04'),(12,'TERROR NIGHT','Slasher film',2008,'R',4,2.99,105,19.99,'English','Horror','2025-09-29 23:29:04'),(13,'HISTORICAL TALES','Documentary',2011,'PG',7,1.99,160,24.99,'English','Documentary','2025-09-29 23:29:04'),(14,'MAGICAL QUEST','Fantasy epic',2014,'PG-13',6,3.49,170,26.99,'English','Fantasy','2025-09-29 23:29:04'),(15,'ANIMATED DREAMS','Animated feature',2017,'G',5,2.49,80,18.99,'French','Animation','2025-09-29 23:29:04'),(16,'MUSICAL JOY','Broadway hits',2016,'PG',3,2.99,95,20.99,'English','Musical','2025-09-29 23:29:04'),(17,'SPY SHADOWS','Thriller espionage',2021,'PG-13',6,4.99,150,27.99,'English','Thriller','2025-09-29 23:29:04'),(18,'DESERT JOURNEY','Adventure saga',2013,'PG-13',5,3.49,140,23.99,'English','Adventure','2025-09-29 23:29:04'),(19,'CRIME CITY','Gritty drama',2009,'R',4,2.99,125,19.99,'English','Drama','2025-09-29 23:29:04'),(20,'OCEAN LIFE','Nature documentary',2018,'G',7,2.49,85,17.99,'English','Documentary','2025-09-29 23:29:04');
/*!40000 ALTER TABLE `film` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-01 18:26:38
