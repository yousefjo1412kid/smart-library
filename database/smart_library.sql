-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: library_db
-- ------------------------------------------------------
-- Server version	9.4.0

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
-- Table structure for table `books`
--

DROP TABLE IF EXISTS `books`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `books` (
  `book_id` int NOT NULL AUTO_INCREMENT,
  `author` varchar(100) NOT NULL,
  `title` varchar(200) NOT NULL,
  `isbn` varchar(20) DEFAULT NULL,
  `total_quantity` int NOT NULL,
  `available_quantity` int NOT NULL,
  PRIMARY KEY (`book_id`),
  UNIQUE KEY `isbn` (`isbn`),
  CONSTRAINT `books_chk_1` CHECK ((`total_quantity` >= 0)),
  CONSTRAINT `books_chk_2` CHECK ((`available_quantity` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `books`
--

LOCK TABLES `books` WRITE;
/*!40000 ALTER TABLE `books` DISABLE KEYS */;
INSERT INTO `books` VALUES (1,'Naguib Mahfouz','Awlad Haratina','9789770916738',10,7),(2,'Gibran Khalil Gibran','The Prophet','9789953891715',8,5),(3,'Taha Hussein','Al-Ayyam','9789770932936',6,4),(4,'Ahmed Khaled Tawfik','Utopia','9789770930079',12,9),(5,'Mostafa Mahmoud','My Journey from Doubt to Faith','9789770902403',5,2),(6,'Youssef Ziedan','Azazeel','9789770932547',9,6),(7,'Alaa Al Aswany','The Yacoubian Building','9789774248606',7,3),(8,'Sonallah Ibrahim','Zaat','9789770930208',6,4),(9,'Ihsan Abdel Quddous','I Do Not Sleep','9789770931113',8,5),(10,'Radwa Ashour','Granada Trilogy','9789774249122',10,7),(11,'Nawal El Saadawi','Woman at Point Zero','9789774249139',6,6),(12,'Bahaa Taher','Sunset Oasis','9789774249146',8,5),(13,'Abdelrahman Munif','Cities of Salt','9789774249153',7,7),(14,'Latifa Al-Zayyat','The Open Door','9789774249160',5,3),(15,'Yahya Haqqi','The Lamp of Umm Hashim','9789774249177',6,4);
/*!40000 ALTER TABLE `books` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `borrowrecord`
--

DROP TABLE IF EXISTS `borrowrecord`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `borrowrecord` (
  `operation_id` int NOT NULL AUTO_INCREMENT,
  `member_id` int NOT NULL,
  `book_id` int NOT NULL,
  `borrow_date` date NOT NULL,
  `due_date` date NOT NULL,
  `return_date` date DEFAULT NULL,
  `fine_amount` decimal(10,2) DEFAULT '0.00',
  `is_paid` tinyint(1) DEFAULT '0',
  `is_book_returned` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`operation_id`),
  KEY `fk_member` (`member_id`),
  KEY `fk_book` (`book_id`),
  CONSTRAINT `fk_book` FOREIGN KEY (`book_id`) REFERENCES `books` (`book_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_member` FOREIGN KEY (`member_id`) REFERENCES `member` (`member_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `borrowrecord`
--

LOCK TABLES `borrowrecord` WRITE;
/*!40000 ALTER TABLE `borrowrecord` DISABLE KEYS */;
INSERT INTO `borrowrecord` VALUES (1,1,2,'2025-01-01','2025-01-15','2025-01-14',0.00,1,1),(2,2,1,'2025-01-03','2025-01-17',NULL,0.00,0,0),(3,3,4,'2025-01-05','2025-01-19','2025-01-22',15.00,1,1),(4,4,3,'2025-01-10','2025-01-24',NULL,0.00,0,0),(5,5,5,'2025-01-12','2025-01-26','2025-01-28',10.00,0,1),(6,2,1,'2025-02-01','2025-02-15','2025-02-14',0.00,1,1),(7,3,1,'2025-02-20','2025-03-06','2025-03-05',0.00,1,1),(8,4,1,'2025-03-10','2025-03-24','2025-03-25',5.00,0,1),(9,5,1,'2025-04-01','2025-04-15',NULL,0.00,0,0),(10,1,1,'2025-04-20','2025-05-04',NULL,0.00,0,0),(11,3,2,'2025-02-05','2025-02-19','2025-02-18',0.00,1,1),(12,4,2,'2025-02-22','2025-03-08','2025-03-10',10.00,0,1),(13,5,2,'2025-03-15','2025-03-29',NULL,0.00,0,0),(14,1,2,'2025-04-05','2025-04-19',NULL,0.00,0,0),(15,2,3,'2025-02-01','2025-02-15','2025-02-16',5.00,1,1),(16,3,3,'2025-02-18','2025-03-04','2025-03-03',0.00,1,1),(17,4,3,'2025-03-07','2025-03-21',NULL,0.00,0,0),(18,5,3,'2025-03-25','2025-04-08',NULL,0.00,0,0),(19,1,4,'2025-02-03','2025-02-17','2025-02-16',0.00,1,1),(20,2,4,'2025-02-20','2025-03-06','2025-03-07',5.00,0,1),(21,3,4,'2025-03-10','2025-03-24',NULL,0.00,0,0),(22,4,4,'2025-03-28','2025-04-11',NULL,0.00,0,0),(23,1,5,'2025-02-02','2025-02-16','2025-02-15',0.00,1,1),(24,2,5,'2025-02-18','2025-03-04','2025-03-06',10.00,0,1),(25,3,5,'2025-03-08','2025-03-22',NULL,0.00,0,0),(26,4,5,'2025-03-25','2025-04-08',NULL,0.00,0,0),(27,1,6,'2025-02-01','2025-02-15','2025-02-14',0.00,1,1),(28,2,6,'2025-03-01','2025-03-15',NULL,0.00,0,0),(29,3,7,'2025-02-05','2025-02-19','2025-02-20',5.00,0,1),(30,4,7,'2025-03-05','2025-03-19',NULL,0.00,0,0),(31,5,8,'2025-02-10','2025-02-24','2025-02-23',0.00,1,1),(32,1,8,'2025-03-10','2025-03-24',NULL,0.00,0,0),(33,2,9,'2025-02-12','2025-02-26','2025-02-25',0.00,1,1),(34,3,9,'2025-03-12','2025-03-26',NULL,0.00,0,0),(35,4,10,'2025-02-15','2025-03-01','2025-03-02',5.00,0,1),(36,5,10,'2025-03-15','2025-03-29',NULL,0.00,0,0),(37,1,12,'2025-02-18','2025-03-04','2025-03-03',0.00,1,1),(38,2,12,'2025-03-18','2025-04-01',NULL,0.00,0,0),(39,3,14,'2025-02-20','2025-03-06','2025-03-07',5.00,0,1),(40,4,14,'2025-03-20','2025-04-03',NULL,0.00,0,0),(41,5,15,'2025-02-22','2025-03-08','2025-03-07',0.00,1,1),(42,1,15,'2025-03-22','2025-04-05',NULL,0.00,0,0);
/*!40000 ALTER TABLE `borrowrecord` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `member`
--

DROP TABLE IF EXISTS `member`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `member` (
  `member_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `age` int DEFAULT NULL,
  `type` enum('student','teacher','guest') NOT NULL,
  `user_name` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  PRIMARY KEY (`member_id`),
  UNIQUE KEY `user_name` (`user_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member`
--

LOCK TABLES `member` WRITE;
/*!40000 ALTER TABLE `member` DISABLE KEYS */;
INSERT INTO `member` VALUES (1,'Ahmed Mohamed',25,'student','ahmed25','pass123'),(2,'Sara Ali',30,'teacher','sara30','pass234'),(3,'Mohamed Hassan',22,'student','mohamed22','pass345'),(4,'Fatima Youssef',28,'student','fatima28','pass456'),(5,'Ali Mahmoud',35,'guest','ali35','pass567');
/*!40000 ALTER TABLE `member` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'library_db'
--

--
-- Dumping routines for database 'library_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-01 19:04:34
