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
-- Table structure for table `rental`
--

DROP TABLE IF EXISTS `rental`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rental` (
  `rental_id` int unsigned NOT NULL AUTO_INCREMENT,
  `rental_date` datetime NOT NULL,
  `customer_id` int unsigned NOT NULL,
  `film_id` int unsigned NOT NULL,
  `store_id` tinyint unsigned NOT NULL,
  `return_date` datetime DEFAULT NULL,
  `staff_id` smallint unsigned NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`rental_id`),
  KEY `idx_rental_customer` (`customer_id`),
  KEY `idx_rental_film` (`film_id`),
  KEY `idx_rental_store` (`store_id`),
  KEY `idx_rental_staff` (`staff_id`),
  CONSTRAINT `fk_rental_customer_mini` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_rental_film_mini` FOREIGN KEY (`film_id`) REFERENCES `film` (`film_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_rental_staff_mini` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_rental_store_mini` FOREIGN KEY (`store_id`) REFERENCES `store` (`store_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rental`
--

LOCK TABLES `rental` WRITE;
/*!40000 ALTER TABLE `rental` DISABLE KEYS */;
INSERT INTO `rental` VALUES (1,'2025-09-29 19:29:04',1,1,1,'2025-10-01 19:29:04',1,'2025-09-29 23:29:04'),(2,'2025-09-29 19:29:04',2,1,2,'2025-09-30 19:29:04',1,'2025-09-29 23:29:04'),(3,'2025-09-29 19:29:04',3,2,1,'2025-10-02 19:29:04',2,'2025-09-29 23:29:04'),(4,'2025-09-29 19:29:04',4,2,3,'2025-10-04 19:29:04',3,'2025-09-29 23:29:04'),(5,'2025-09-29 19:29:04',5,3,2,'2025-10-01 19:29:04',3,'2025-09-29 23:29:04'),(6,'2025-09-29 19:29:04',6,4,3,'2025-10-03 19:29:04',2,'2025-09-29 23:29:04'),(7,'2025-09-29 19:29:04',7,5,4,'2025-09-30 19:29:04',4,'2025-09-29 23:29:04'),(8,'2025-09-29 19:29:04',8,6,1,'2025-10-05 19:29:04',4,'2025-09-29 23:29:04'),(9,'2025-09-29 19:29:04',9,7,2,'2025-10-02 19:29:04',5,'2025-09-29 23:29:04'),(10,'2025-09-29 19:29:04',10,8,4,'2025-10-04 19:29:04',6,'2025-09-29 23:29:04'),(11,'2025-09-29 19:29:04',11,9,1,'2025-10-01 19:29:04',7,'2025-09-29 23:29:04'),(12,'2025-09-29 19:29:04',12,10,2,'2025-10-02 19:29:04',8,'2025-09-29 23:29:04'),(13,'2025-09-29 19:29:04',13,11,3,'2025-10-03 19:29:04',9,'2025-09-29 23:29:04'),(14,'2025-09-29 19:29:04',14,12,4,'2025-09-30 19:29:04',10,'2025-09-29 23:29:04'),(15,'2025-09-29 19:29:04',15,13,5,'2025-10-04 19:29:04',1,'2025-09-29 23:29:04'),(16,'2025-09-29 19:29:04',16,14,6,'2025-10-05 19:29:04',2,'2025-09-29 23:29:04'),(17,'2025-09-29 19:29:04',17,15,1,'2025-10-01 19:29:04',3,'2025-09-29 23:29:04'),(18,'2025-09-29 19:29:04',18,16,2,'2025-10-03 19:29:04',4,'2025-09-29 23:29:04'),(19,'2025-09-29 19:29:04',19,17,3,'2025-10-02 19:29:04',5,'2025-09-29 23:29:04'),(20,'2025-09-29 19:29:04',20,18,4,'2025-10-04 19:29:04',6,'2025-09-29 23:29:04'),(21,'2024-01-05 10:00:00',1,1,1,'2024-01-10 10:00:00',1,'2025-09-30 01:28:36');
/*!40000 ALTER TABLE `rental` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_rental_return_date_check` BEFORE INSERT ON `rental` FOR EACH ROW begin
	if new.return_date is not null and new.return_date < new.rental_date then
		signal sqlstate '45000'
			set message_text = "Return Date cannot be before rental date";
	end if;
end */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_rental_return_check` BEFORE UPDATE ON `rental` FOR EACH ROW BEGIN
  IF NEW.return_date < NEW.rental_date THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Return date cannot be before rental date';
  END IF;
END */;;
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

-- Dump completed on 2025-10-01 18:26:38
