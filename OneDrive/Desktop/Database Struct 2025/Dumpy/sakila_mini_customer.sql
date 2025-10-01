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
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `customer_id` int unsigned NOT NULL AUTO_INCREMENT,
  `store_id` tinyint unsigned NOT NULL,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `email` varchar(50) DEFAULT NULL,
  `address` varchar(50) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `country` varchar(50) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `create_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `last_update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`customer_id`),
  KEY `idx_customer_store_id` (`store_id`),
  KEY `idx_customer_last_name` (`last_name`),
  CONSTRAINT `fk_customer_store_mini` FOREIGN KEY (`store_id`) REFERENCES `store` (`store_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES (1,1,'Mary','Smith','mary@example.com','789 Lakeshore Dr','Chicago','USA',1,'2025-09-29 19:29:04','2025-09-29 23:29:04'),(2,1,'Patricia','Johnson','patricia@example.com','123 Main St','New York','USA',1,'2025-09-29 19:29:04','2025-09-29 23:29:04'),(3,2,'Robert','Brown','robert@example.com','456 Hollywood Blvd','Los Angeles','USA',1,'2025-09-29 19:29:04','2025-09-29 23:29:04'),(4,3,'Linda','Taylor','linda@example.com','99 Queen St','Toronto','Canada',1,'2025-09-29 19:29:04','2025-09-29 23:29:04'),(5,2,'James','Anderson','james@example.com','500 Broadway','Houston','USA',1,'2025-09-29 19:29:04','2025-09-29 23:29:04'),(6,3,'Wei','Chen','wei@example.com','200 Unter den Linden','Berlin','Germany',1,'2025-09-29 19:29:04','2025-09-29 23:29:04'),(7,4,'Hiroshi','Kobayashi','hiroshi@example.com','300 Shibuya Crossing','Tokyo','Japan',1,'2025-09-29 19:29:04','2025-09-29 23:29:04'),(8,4,'Priya','Sharma','priya@example.com','700 Marine Drive','Mumbai','India',1,'2025-09-29 19:29:04','2025-09-29 23:29:04'),(9,5,'Carlos','Mendez','carlos@example.com','77 Robson St','Vancouver','Canada',1,'2025-09-29 19:29:04','2025-09-29 23:29:04'),(10,5,'Sofia','Lopez','sofia@example.com','1 Oxford St','London','UK',1,'2025-09-29 19:29:04','2025-09-29 23:29:04'),(11,6,'Emma','Dupont','emma@example.com','100 Champs Elysees','Paris','France',1,'2025-09-29 19:29:04','2025-09-29 23:29:04'),(12,6,'Hans','Fischer','hans@example.com','99 Marienplatz','Munich','Germany',1,'2025-09-29 19:29:04','2025-09-29 23:29:04'),(13,1,'Raj','Patel','raj@example.com','600 Collins St','Melbourne','Australia',1,'2025-09-29 19:29:04','2025-09-29 23:29:04'),(14,2,'Amira','Ali','amira@example.com','12 Table Mountain Rd','Cape Town','South Africa',1,'2025-09-29 19:29:04','2025-09-29 23:29:04'),(15,3,'Lucas','Silva','lucas@example.com','400 Osaka Center','Osaka','Japan',1,'2025-09-29 19:29:04','2025-09-29 23:29:04'),(16,4,'Olivia','Nguyen','olivia@example.com','500 George St','Sydney','Australia',1,'2025-09-29 19:29:04','2025-09-29 23:29:04'),(17,5,'David','Kim','david@example.com','800 Connaught Place','Delhi','India',1,'2025-09-29 19:29:04','2025-09-29 23:29:04'),(18,6,'Sarah','Johnson','sarah@example.com','13 Piazza Navona','Berlin','Germany',1,'2025-09-29 19:29:04','2025-09-29 23:29:04'),(19,1,'Ethan','Wright','ethan@example.com','14 Gran Via','Munich','Germany',1,'2025-09-29 19:29:04','2025-09-29 23:29:04'),(20,2,'Mia','Clark','mia@example.com','50 Deansgate','Manchester','UK',1,'2025-09-29 19:29:04','2025-09-29 23:29:04');
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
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
