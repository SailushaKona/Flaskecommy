-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: ecommy
-- ------------------------------------------------------
-- Server version	8.0.41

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
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminemail` varchar(50) NOT NULL,
  `adminname` varchar(50) NOT NULL,
  `password` varbinary(255) DEFAULT NULL,
  `address` text NOT NULL,
  `agree` enum('on','off') DEFAULT NULL,
  `dp` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`adminemail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES ('sailusha.kona14@gmail.com','Sailusha',_binary '$2b$12$VXPVZXqRrqC9k6676.NjQONL4tHPs5ge7L/YFjZp/YqaZitx3Vh1G','Moghalrajpuram, Vijayawada','on',NULL),('sailusha.kona7@gmail.com','Sailusha',_binary '$2b$12$GNVFyxUIKYhFrl6oFQF6WuccnehSYiMVw842cU0PyEj74FcY1Auk.','Moghalrajpuram, Vijayawada,7','on','M8kG5j.jpg');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `itemname` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `category` enum('Home appliances','Electronics','Fashion','Grocery','Sports') DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `quantity` int unsigned NOT NULL DEFAULT '1',
  `added_by` varchar(50) DEFAULT NULL,
  `create_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `imagename` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`itemid`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminemail`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary '\…05}ã\°y\0PV¿\0','Capsicum','fresho! Capsicum - Green (Loose), 1 kg','Grocery',115.00,1,'sailusha.kona7@gmail.com','2025-08-20 11:30:51','F1hL4d.jpg'),(_binary '=Åe|}å\°y\0PV¿\0','iPhone 16 Pro Max','256 GB: 5G Mobile Phone with Camera Control, 4K 120 fps Dolby Vision and a Huge Leap in Battery Life. Works with AirPods; Natural Titanium','Electronics',132900.00,1,'sailusha.kona7@gmail.com','2025-08-20 11:39:32','P7nN1t.jpeg'),(_binary 'A-Ω}ç\°y\0PV¿\0','Fitkit by Cult','FT200M 4.5HP Peak Treadmill (Max Weight: 110Kg, Auto Incline, Max Speed 16km/hr & Massager) for Home Gym Fitness with 1 Year Warranty','Sports',29999.00,1,'sailusha.kona7@gmail.com','2025-08-20 11:46:48','R3oL7w.jpg'),(_binary 'SÅi}ç\°y\0PV¿\0','Sparnod Fitness','STH-3002 Home Use Walking Pad Treadmill for Home Use Compact, Ultra-Slim, Ready to Use | Shock Absorption | LED Display | Manual Incline ','Sports',9999.00,1,'sailusha.kona7@gmail.com','2025-08-20 11:47:18','V8dE9g.jpg'),(_binary 'í;áYx\œ\î`\0PV¿\0','Classmate Pulse 6 Spiral Notebook - 297 mm x 210 mm, Soft Cover, 300 Pages, Unruled','The cover design of the notebook is subject to change, it depends on stock availability\r\n6 subject notebook-unruled, 300 pages, spiral binding, soft cover, 297mm*210mm fghjkl','Home appliances',162.00,1,'sailusha.kona7@gmail.com','2025-08-14 10:58:55','Y8yB6o.jpg'),(_binary '™\Z;U}å\°y\0PV¿\0','iPhone 16 Plus','256 GB: 5G Mobile Phone with Camera Control, A18 Chip and a Big Boost in Battery Life. Works with AirPods; White','Electronics',93499.00,1,'sailusha.kona7@gmail.com','2025-08-20 11:42:35','A3uK3q.jpeg'),(_binary 'µ¢ú}ã\°y\0PV¿\0','Women Embroidered Flared Kurta Set','This Kurta Suit Set comes in stitched condition','Fashion',1525.00,1,'sailusha.kona7@gmail.com','2025-08-20 11:35:44','Z7vV6t.jpeg'),(_binary '\ﬂ¸!*}ã\°y\0PV¿\0','Women Floral Embroidery Flared Kurta Set','This Kurta Suit Set comes in stitched condition. Work : Sequence Embroidery.','Fashion',1625.00,1,'sailusha.kona7@gmail.com','2025-08-20 11:36:56','I1nD3r.jpeg'),(_binary '\Ùy\›}ä\°y\0PV¿\0','Cauliflower','fresho! Cauliflower, 1 pc (approx. 400 to 600 g)','Grocery',26.00,1,'sailusha.kona7@gmail.com','2025-08-20 11:30:19','P0bM9i.jpg');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderid` varchar(50) NOT NULL,
  `order_name` longtext,
  `total_amount` decimal(20,4) DEFAULT NULL,
  `quantity` int unsigned DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `payment_by` binary(16) DEFAULT NULL,
  `order_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`orderid`),
  KEY `itemid` (`itemid`),
  KEY `payment_by` (`payment_by`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`payment_by`) REFERENCES `users` (`userid`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `reviewid` int unsigned NOT NULL AUTO_INCREMENT,
  `title` text,
  `reviewtext` longtext,
  `rating` enum('1','2','3','4','5') DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `reviewby` binary(16) DEFAULT NULL,
  `reviewed_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`reviewid`),
  KEY `itemid` (`itemid`),
  KEY `reviewby` (`reviewby`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE SET NULL,
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`reviewby`) REFERENCES `users` (`userid`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (1,'feedback','okay','3',_binary '=Åe|}å\°y\0PV¿\0',_binary 'á1\r\◊~U\°y\0PV¿\0','2025-08-28 16:14:49'),(2,'drytfyglkuhbnn','gjvhbj','4',_binary '\…05}ã\°y\0PV¿\0',_binary 'á1\r\◊~U\°y\0PV¿\0','2025-09-01 11:36:18');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `userid` binary(16) NOT NULL,
  `username` varchar(50) NOT NULL,
  `useremail` varchar(50) NOT NULL,
  `address` text,
  `gender` enum('male','female') DEFAULT NULL,
  `password` varbinary(255) NOT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (_binary 'á1\r\◊~U\°y\0PV¿\0','S','sailusha.kona7@gmail.com','Moghalrajpuram, Vijayawada','female',_binary '$2b$12$qUp0YugsLvSkIJsmX2Oy9ecR0K97qlCXGnldgMD8pooVHCx659A6W');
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

-- Dump completed on 2025-09-02 11:10:16
