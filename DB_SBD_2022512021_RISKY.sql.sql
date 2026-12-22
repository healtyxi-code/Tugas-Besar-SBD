-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: db_penjualan_petasan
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
-- Table structure for table `barang`
--

DROP TABLE IF EXISTS `barang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `barang` (
  `ID_Barang` varchar(10) NOT NULL,
  `Kode_Barang` varchar(30) DEFAULT NULL,
  `Nama_Barang` varchar(100) NOT NULL,
  PRIMARY KEY (`ID_Barang`),
  UNIQUE KEY `Kode_Barang` (`Kode_Barang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `barang`
--

LOCK TABLES `barang` WRITE;
/*!40000 ALTER TABLE `barang` DISABLE KEYS */;
INSERT INTO `barang` VALUES ('BRG001','IFT0519-15','15 Eagle Bola W/C'),('BRG002','PG155-36','S\'Conic Fountain 36/6'),('BRG003','GE707','Asap Warna 50/5'),('BRG004','IFB8502','Bawang Ajaib 24/50/25'),('BRG005','GEOB60','Bola Ninja 40/12/6'),('BRG006',NULL,'Corsair GEKTPKL+'),('BRG007','IFW6671','Dino Q48 Isi 12'),('BRG008',NULL,'Dino Tor VX667T/48/10'),('BRG009','IFW3013P+','Happy Crack 24/18'),('BRG010','PG6238T+','Magical 208 72'),('BRG011','GE1187-N+','Moon Shotter 40/10'),('BRG012',NULL,'Pulling GAO210'),('BRG013','IFW608+','Rodaz Gila 80PCS'),('BRG014','IF101','Rubbing Bang 24/1'),('BRG015','PG2060-2+','Smoke Mini'),('BRG016','VX2060-2//','SMS 2 60/20'),('BRG017',NULL,'Ular Cobra 24PC'),('BRG018','PG712B','Woodpecker 20/20');
/*!40000 ALTER TABLE `barang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detail_pembelian`
--

DROP TABLE IF EXISTS `detail_pembelian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `detail_pembelian` (
  `ID_Bukti` varchar(15) NOT NULL,
  `No_Detail` int(11) NOT NULL,
  `ID_Barang` varchar(10) NOT NULL,
  `Qty` int(11) NOT NULL,
  `Harga_Satuan` decimal(15,2) NOT NULL,
  `Jumlah` decimal(15,2) NOT NULL,
  PRIMARY KEY (`ID_Bukti`,`No_Detail`),
  KEY `ID_Barang` (`ID_Barang`),
  CONSTRAINT `detail_pembelian_ibfk_1` FOREIGN KEY (`ID_Bukti`) REFERENCES `pembelian` (`ID_Bukti`),
  CONSTRAINT `detail_pembelian_ibfk_2` FOREIGN KEY (`ID_Barang`) REFERENCES `barang` (`ID_Barang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_pembelian`
--

LOCK TABLES `detail_pembelian` WRITE;
/*!40000 ALTER TABLE `detail_pembelian` DISABLE KEYS */;
INSERT INTO `detail_pembelian` VALUES ('PB-001',1,'BRG001',3,54054.00,162162.00),('PB-001',2,'BRG002',2,46013.00,92026.00),('PB-001',3,'BRG003',5,36153.00,180765.00),('PB-001',4,'BRG004',15,64885.00,973275.00),('PB-001',5,'BRG005',5,43685.00,218425.00),('PB-001',6,'BRG006',5,25010.00,125050.00),('PB-001',7,'BRG007',16,41366.00,661856.00),('PB-001',8,'BRG008',3,59762.00,179286.00),('PB-001',9,'BRG009',5,79373.00,396865.00),('PB-001',10,'BRG010',10,27555.00,275550.00),('PB-001',11,'BRG011',3,45817.00,137451.00),('PB-001',12,'BRG012',1,92125.00,92125.00),('PB-001',13,'BRG013',20,36722.00,734440.00),('PB-001',14,'BRG014',3,102340.00,307020.00),('PB-001',15,'BRG015',4,28290.00,113160.00),('PB-001',16,'BRG016',1,28923.00,28923.00),('PB-001',17,'BRG017',2,38003.00,76006.00),('PB-001',18,'BRG018',3,57608.00,172824.00);
/*!40000 ALTER TABLE `detail_pembelian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pemasok`
--

DROP TABLE IF EXISTS `pemasok`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pemasok` (
  `ID_Pemasok` varchar(10) NOT NULL,
  `Nama_Pemasok` varchar(100) NOT NULL,
  `Kota_Pemasok` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ID_Pemasok`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pemasok`
--

LOCK TABLES `pemasok` WRITE;
/*!40000 ALTER TABLE `pemasok` DISABLE KEYS */;
INSERT INTO `pemasok` VALUES ('SUP-001','Toko Mainan Anak-Anak','Balikpapan');
/*!40000 ALTER TABLE `pemasok` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pembelian`
--

DROP TABLE IF EXISTS `pembelian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pembelian` (
  `ID_Bukti` varchar(15) NOT NULL,
  `ID_Pemasok` varchar(10) NOT NULL,
  `Tanggal_Pembelian` date NOT NULL,
  `Waktu_Pembelian` time DEFAULT NULL,
  `Nama_Penerima` varchar(100) DEFAULT NULL,
  `Total_Pembelian` decimal(15,2) DEFAULT NULL,
  `Uang_Tunai` decimal(15,2) DEFAULT NULL,
  `Pembulatan` decimal(10,2) DEFAULT NULL,
  `Kembalian` decimal(15,2) DEFAULT NULL,
  PRIMARY KEY (`ID_Bukti`),
  KEY `ID_Pemasok` (`ID_Pemasok`),
  CONSTRAINT `pembelian_ibfk_1` FOREIGN KEY (`ID_Pemasok`) REFERENCES `pemasok` (`ID_Pemasok`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pembelian`
--

LOCK TABLES `pembelian` WRITE;
/*!40000 ALTER TABLE `pembelian` DISABLE KEYS */;
INSERT INTO `pembelian` VALUES ('PB-001','SUP-001','2026-12-12','10:07:30','Rahmat Rama',4927841.00,4930000.00,59.00,2100.00);
/*!40000 ALTER TABLE `pembelian` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-22  7:18:52
