-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: lab_management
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
-- Current Database: `lab_management`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `lab_management` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `lab_management`;

--
-- Table structure for table `beritas`
--

DROP TABLE IF EXISTS `beritas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `beritas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `judul` varchar(255) NOT NULL,
  `kategori` varchar(255) DEFAULT NULL,
  `ringkasan` varchar(255) DEFAULT NULL,
  `slug` varchar(255) NOT NULL,
  `konten` text NOT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `beritas_slug_unique` (`slug`),
  KEY `beritas_user_id_foreign` (`user_id`),
  CONSTRAINT `beritas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `beritas`
--

LOCK TABLES `beritas` WRITE;
/*!40000 ALTER TABLE `beritas` DISABLE KEYS */;
INSERT INTO `beritas` VALUES (1,'test','Pengumuman','ddddd','test-1777112428','ddddd','berita/oul3u0CgfyYzZb6o5znLVuEJaNVy3u4upvSrDmYM.jpg',1,'2026-04-25 02:20:28','2026-04-25 02:20:28');
/*!40000 ALTER TABLE `beritas` ENABLE KEYS */;
UNLOCK TABLES;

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
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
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
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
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
-- Table structure for table `izin_penelitian`
--

DROP TABLE IF EXISTS `izin_penelitian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `izin_penelitian` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `judul_penelitian` varchar(255) NOT NULL,
  `tujuan` text NOT NULL,
  `dokumen_berkas` varchar(255) DEFAULT NULL,
  `data_dibutuhkan` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`data_dibutuhkan`)),
  `status` enum('menunggu','diverifikasi','disetujui','ditolak') NOT NULL DEFAULT 'menunggu',
  `catatan_verifikasi` text DEFAULT NULL,
  `tanggal_disetujui` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `izin_penelitian_user_id_foreign` (`user_id`),
  CONSTRAINT `izin_penelitian_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `izin_penelitian`
--

LOCK TABLES `izin_penelitian` WRITE;
/*!40000 ALTER TABLE `izin_penelitian` DISABLE KEYS */;
INSERT INTO `izin_penelitian` VALUES (2,5,'Pengaruh Rating Driver Terhadap Customer, Restorant dan Perusahaan Gojek','adsfa vacdcveacdsefefd','izin_penelitian/w7PQenz3YIsuPjidBnEyW05qwqx8RtJIDi8Ehvwu.pdf','[\"Informasi Tambahan yang Relevan\",\"Wawancara\"]','menunggu',NULL,NULL,'2026-04-28 19:56:25','2026-04-28 19:56:25'),(3,5,'adwdsdd','wacsadcacwd','izin_penelitian/VzSLi4WOg24SJg6Q0GIkKtjD1QyDnnwUbeZwYq2x.pdf','[\"Informasi Tambahan yang Relevan\"]','disetujui',NULL,'2026-04-29','2026-04-29 06:19:09','2026-04-29 06:22:15'),(4,5,'Kegiatan Bersih-Bersih Sampah','adnsndjanwjdwn','izin_penelitian/yA8DjNx0EommE0cLSlZ98ielbhTCKoDL5QPAE7w4.pdf','[\"Visi Misi\"]','disetujui',NULL,'2026-04-30','2026-04-29 17:10:09','2026-04-29 17:16:38'),(5,5,'Rancang Bangun Website Company Profile dan Dashboard Penggunaan Sistem Informasi Manajemen','Rancang Bangun Website Company Profile dan Dashboard Penggunaan Sistem Informasi Manajemen','izin_penelitian/ivDyUTtlQEKcQB45fZKVLGA0IiWSYrD5OIDDCrq4.png','[\"Visi Misi\"]','disetujui',NULL,'2026-05-03','2026-05-03 15:28:35','2026-05-03 15:38:23'),(6,5,'Kegiatan Bersih-Bersih Sampah fesfeesfe','ahdwbajnsjicaijwdijcnajinjwbwbfaw','izin_penelitian/UljOrweIs4WFUTP7LcdUVeCMMPFdi2B8RTAUAJuY.png','[\"Informasi Tambahan yang Relevan\"]','menunggu',NULL,NULL,'2026-05-03 17:36:07','2026-05-03 17:36:07'),(7,5,'Kegiatan Bersih-Bersih Sampah','bajbajbdebdbabd','izin_penelitian/TFvo1nOyEMWVd00WmsobNL30H1hftmdtDmxHlGaz.png','[\"Informasi Tambahan yang Relevan\"]','disetujui',NULL,'2026-05-04','2026-05-03 19:22:51','2026-05-03 19:23:29');
/*!40000 ALTER TABLE `izin_penelitian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jadwal_sertifikasi`
--

DROP TABLE IF EXISTS `jadwal_sertifikasi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jadwal_sertifikasi` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `skema_id` bigint(20) unsigned NOT NULL,
  `tanggal` date NOT NULL,
  `kuota` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `jadwal_sertifikasi_skema_id_foreign` (`skema_id`),
  CONSTRAINT `jadwal_sertifikasi_skema_id_foreign` FOREIGN KEY (`skema_id`) REFERENCES `skema_sertifikasi` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jadwal_sertifikasi`
--

LOCK TABLES `jadwal_sertifikasi` WRITE;
/*!40000 ALTER TABLE `jadwal_sertifikasi` DISABLE KEYS */;
INSERT INTO `jadwal_sertifikasi` VALUES (1,1,'2026-04-25',2,'2026-04-25 00:20:35','2026-04-25 00:20:35'),(9,11,'2026-06-26',10,'2026-06-11 13:19:11','2026-06-11 13:19:11'),(10,12,'2026-06-18',10,'2026-06-12 01:19:24','2026-06-12 01:19:24');
/*!40000 ALTER TABLE `jadwal_sertifikasi` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=71 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
INSERT INTO `jobs` VALUES (1,'default','{\"uuid\":\"1fea3d05-bdba-46c3-bc42-95249ef1858c\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:13:\\\"PeminjamanLab\\\";s:6:\\\"status\\\";s:12:\\\"dikembalikan\\\";s:7:\\\"modelId\\\";i:7;s:2:\\\"id\\\";s:36:\\\"8d06e289-35fb-42fb-9b16-de6f7ebeef79\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1778240435,\"delay\":null}',0,NULL,1778240435,1778240435),(2,'default','{\"uuid\":\"cab3766e-936c-4632-b332-a20f0898d608\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:13:\\\"PeminjamanLab\\\";s:6:\\\"status\\\";s:12:\\\"dikembalikan\\\";s:7:\\\"modelId\\\";i:7;s:2:\\\"id\\\";s:36:\\\"8d06e289-35fb-42fb-9b16-de6f7ebeef79\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1778240435,\"delay\":null}',0,NULL,1778240435,1778240435),(3,'default','{\"uuid\":\"0680555a-ff69-447f-9cd7-083a03211a1a\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:13:\\\"PeminjamanLab\\\";s:6:\\\"status\\\";s:12:\\\"diverifikasi\\\";s:7:\\\"modelId\\\";i:8;s:2:\\\"id\\\";s:36:\\\"8f045051-ca2e-4dd1-8496-ab656b12a624\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1778490348,\"delay\":null}',0,NULL,1778490348,1778490348),(4,'default','{\"uuid\":\"78db66e9-118e-4807-b44a-8a21e651f736\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:13:\\\"PeminjamanLab\\\";s:6:\\\"status\\\";s:12:\\\"diverifikasi\\\";s:7:\\\"modelId\\\";i:8;s:2:\\\"id\\\";s:36:\\\"8f045051-ca2e-4dd1-8496-ab656b12a624\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1778490348,\"delay\":null}',0,NULL,1778490348,1778490348),(5,'default','{\"uuid\":\"55065363-4e80-411a-b9d8-6339d24c7037\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:13:\\\"PeminjamanLab\\\";s:6:\\\"status\\\";s:7:\\\"ditolak\\\";s:7:\\\"modelId\\\";i:9;s:2:\\\"id\\\";s:36:\\\"a7a638fd-18b9-4a9b-a0b1-0a5f3a9d90ee\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1778490391,\"delay\":null}',0,NULL,1778490391,1778490391),(6,'default','{\"uuid\":\"8f99041d-4ed7-4e6d-b5a1-49d6d5fc4234\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:13:\\\"PeminjamanLab\\\";s:6:\\\"status\\\";s:7:\\\"ditolak\\\";s:7:\\\"modelId\\\";i:9;s:2:\\\"id\\\";s:36:\\\"a7a638fd-18b9-4a9b-a0b1-0a5f3a9d90ee\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1778490391,\"delay\":null}',0,NULL,1778490391,1778490391),(7,'default','{\"uuid\":\"ea898938-eda3-4170-b631-c84d3393c07b\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:13:\\\"PeminjamanLab\\\";s:6:\\\"status\\\";s:9:\\\"disetujui\\\";s:7:\\\"modelId\\\";i:8;s:2:\\\"id\\\";s:36:\\\"971b9cac-2095-48dd-8fa1-8e0333919516\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1778490438,\"delay\":null}',0,NULL,1778490438,1778490438),(8,'default','{\"uuid\":\"9bd696f8-194f-4283-879d-48cbcd90d811\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:13:\\\"PeminjamanLab\\\";s:6:\\\"status\\\";s:9:\\\"disetujui\\\";s:7:\\\"modelId\\\";i:8;s:2:\\\"id\\\";s:36:\\\"971b9cac-2095-48dd-8fa1-8e0333919516\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1778490438,\"delay\":null}',0,NULL,1778490438,1778490438),(9,'default','{\"uuid\":\"64aeee19-e2b8-41ad-a33a-9cc760768dfc\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:13:\\\"PeminjamanLab\\\";s:6:\\\"status\\\";s:16:\\\"menunggu_kembali\\\";s:7:\\\"modelId\\\";i:8;s:2:\\\"id\\\";s:36:\\\"eb60c4a7-8d32-43a3-a758-a19b11c76d96\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1778490488,\"delay\":null}',0,NULL,1778490488,1778490488),(10,'default','{\"uuid\":\"13a52f4a-39fa-4fee-8f2a-c001addf1945\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:13:\\\"PeminjamanLab\\\";s:6:\\\"status\\\";s:16:\\\"menunggu_kembali\\\";s:7:\\\"modelId\\\";i:8;s:2:\\\"id\\\";s:36:\\\"eb60c4a7-8d32-43a3-a758-a19b11c76d96\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1778490488,\"delay\":null}',0,NULL,1778490488,1778490488),(11,'default','{\"uuid\":\"48a60a13-3a19-43dc-a292-0cf932e6881f\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:13:\\\"PeminjamanLab\\\";s:6:\\\"status\\\";s:12:\\\"dikembalikan\\\";s:7:\\\"modelId\\\";i:8;s:2:\\\"id\\\";s:36:\\\"1e4576f8-1d7d-4242-9262-40fdb3df47d9\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1778490651,\"delay\":null}',0,NULL,1778490651,1778490651),(12,'default','{\"uuid\":\"49c1a08b-8aa7-4bb1-8564-a39aa56855de\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:13:\\\"PeminjamanLab\\\";s:6:\\\"status\\\";s:12:\\\"dikembalikan\\\";s:7:\\\"modelId\\\";i:8;s:2:\\\"id\\\";s:36:\\\"1e4576f8-1d7d-4242-9262-40fdb3df47d9\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1778490651,\"delay\":null}',0,NULL,1778490651,1778490651),(13,'default','{\"uuid\":\"ef62015b-22a5-403b-8b46-e07c040a5f24\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:7;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"96be72aa-e45a-4cd4-a5b4-0b6868188126\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1778493060,\"delay\":null}',0,NULL,1778493060,1778493060),(14,'default','{\"uuid\":\"e26e6cde-eaf4-4bea-933c-94fcccfc732c\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:7;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"96be72aa-e45a-4cd4-a5b4-0b6868188126\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1778493060,\"delay\":null}',0,NULL,1778493060,1778493060),(15,'default','{\"uuid\":\"af1d2ed5-9e46-455a-95b2-595ed89e5340\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:6;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:7;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"b59e3435-a2df-4112-b14d-bd00a930fb4d\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1778493060,\"delay\":null}',0,NULL,1778493060,1778493060),(16,'default','{\"uuid\":\"dad8d979-1453-4aff-bfe4-f9aaf3170a0c\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:6;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:7;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"b59e3435-a2df-4112-b14d-bd00a930fb4d\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1778493060,\"delay\":null}',0,NULL,1778493060,1778493060),(17,'default','{\"uuid\":\"58207d43-1d42-4ebf-8f7b-b88988a58599\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:7;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:7;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"ca3693be-da29-4fd5-b456-6635fd3351fe\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1778493060,\"delay\":null}',0,NULL,1778493060,1778493060),(18,'default','{\"uuid\":\"f1445555-ab05-4be1-ab74-3966a0b3fe93\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:7;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:7;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"ca3693be-da29-4fd5-b456-6635fd3351fe\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1778493060,\"delay\":null}',0,NULL,1778493060,1778493060),(19,'default','{\"uuid\":\"fd52d5f4-2163-4e30-8b76-f78eac069e72\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:22:\\\"PendaftaranSertifikasi\\\";s:6:\\\"status\\\";s:12:\\\"diverifikasi\\\";s:7:\\\"modelId\\\";i:6;s:2:\\\"id\\\";s:36:\\\"87b251d1-bda0-40c4-8e09-df7eae6e7482\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1778493163,\"delay\":null}',0,NULL,1778493163,1778493163),(20,'default','{\"uuid\":\"1b97948a-a1a1-41f6-ad64-fcb9883ab03d\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:22:\\\"PendaftaranSertifikasi\\\";s:6:\\\"status\\\";s:12:\\\"diverifikasi\\\";s:7:\\\"modelId\\\";i:6;s:2:\\\"id\\\";s:36:\\\"87b251d1-bda0-40c4-8e09-df7eae6e7482\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1778493163,\"delay\":null}',0,NULL,1778493163,1778493163),(21,'default','{\"uuid\":\"3a2b5fc4-8380-4ab8-855e-a9c557d0dbaf\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:22:\\\"PendaftaranSertifikasi\\\";s:6:\\\"status\\\";s:11:\\\"tidak_lulus\\\";s:7:\\\"modelId\\\";i:6;s:2:\\\"id\\\";s:36:\\\"63f2cc3a-3a92-47b3-bb35-2d6a8344cb0b\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1778493515,\"delay\":null}',0,NULL,1778493515,1778493515),(22,'default','{\"uuid\":\"e6c793c7-fcfc-4aaa-966f-8206fde2a5d4\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:22:\\\"PendaftaranSertifikasi\\\";s:6:\\\"status\\\";s:11:\\\"tidak_lulus\\\";s:7:\\\"modelId\\\";i:6;s:2:\\\"id\\\";s:36:\\\"63f2cc3a-3a92-47b3-bb35-2d6a8344cb0b\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1778493515,\"delay\":null}',0,NULL,1778493515,1778493515),(23,'default','{\"uuid\":\"6552785a-9b1a-40aa-8dc0-edf7d969cf79\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:8;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"97f455f6-7dd8-4a0b-8989-30ca12988d67\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781187106,\"delay\":null}',0,NULL,1781187106,1781187106),(24,'default','{\"uuid\":\"959f4f2d-5a64-4ad2-87d2-118797e3bb9f\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:8;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"97f455f6-7dd8-4a0b-8989-30ca12988d67\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781187106,\"delay\":null}',0,NULL,1781187106,1781187106),(25,'default','{\"uuid\":\"549b654d-dbfe-4529-8fdf-9b23f5bbf605\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:6;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:8;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"8a0147f5-e40c-4ca3-afaf-bbf5bdfb826d\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781187106,\"delay\":null}',0,NULL,1781187106,1781187106),(26,'default','{\"uuid\":\"1082683f-082d-4106-bd8c-7d036b0b2363\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:6;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:8;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"8a0147f5-e40c-4ca3-afaf-bbf5bdfb826d\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781187106,\"delay\":null}',0,NULL,1781187106,1781187106),(27,'default','{\"uuid\":\"464b9a52-259c-4700-ba3e-2e918ef7476d\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:7;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:8;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"1b4c4339-b845-4722-abe5-d6fbf65b4de2\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781187106,\"delay\":null}',0,NULL,1781187106,1781187106),(28,'default','{\"uuid\":\"b5b30c07-090a-48f7-93ab-1214905e1f2f\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:7;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:8;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"1b4c4339-b845-4722-abe5-d6fbf65b4de2\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781187106,\"delay\":null}',0,NULL,1781187106,1781187106),(29,'default','{\"uuid\":\"e3fe3ecd-4438-41e4-bb2d-11b8a4ded4d9\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:8;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:8;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"fcdf39b1-8f8a-4db9-a0b2-3362edb3e060\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781187106,\"delay\":null}',0,NULL,1781187106,1781187106),(30,'default','{\"uuid\":\"cf1a1a99-33e4-4996-a577-e17a79ca9664\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:8;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:8;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"fcdf39b1-8f8a-4db9-a0b2-3362edb3e060\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781187106,\"delay\":null}',0,NULL,1781187106,1781187106),(31,'default','{\"uuid\":\"40a0162d-2317-4288-b2f6-4a46ab38b9ba\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:10;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:8;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"1422c445-9335-4115-a8b7-79d8c585fd73\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781187106,\"delay\":null}',0,NULL,1781187106,1781187106),(32,'default','{\"uuid\":\"ef834cf1-95e2-4493-96aa-9d70d3144cea\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:10;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:8;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"1422c445-9335-4115-a8b7-79d8c585fd73\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781187106,\"delay\":null}',0,NULL,1781187106,1781187106),(33,'default','{\"uuid\":\"97d38006-1434-46c2-a7b7-491033e1c92b\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:9;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"b95ac775-7cf2-433c-a210-cda9fed71a22\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781187551,\"delay\":null}',0,NULL,1781187551,1781187551),(34,'default','{\"uuid\":\"1e63bff0-628b-406d-abfa-22694b2b3ef8\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:9;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"b95ac775-7cf2-433c-a210-cda9fed71a22\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781187551,\"delay\":null}',0,NULL,1781187551,1781187551),(35,'default','{\"uuid\":\"984c0cde-3d8d-4943-96c8-6ddb266c3c1d\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:6;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:9;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"aaa86918-a3ff-451b-95ad-cdfba9c5a9cf\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781187551,\"delay\":null}',0,NULL,1781187551,1781187551),(36,'default','{\"uuid\":\"0b4299fd-79a3-4a13-9681-31edabd62a74\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:6;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:9;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"aaa86918-a3ff-451b-95ad-cdfba9c5a9cf\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781187551,\"delay\":null}',0,NULL,1781187551,1781187551),(37,'default','{\"uuid\":\"b4248f3f-69a0-4b55-8f13-b47a2952fc38\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:7;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:9;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"18681abd-f6b9-4d04-8114-31ef4d9df1dd\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781187551,\"delay\":null}',0,NULL,1781187551,1781187551),(38,'default','{\"uuid\":\"f9cc47d3-8687-485a-901a-2776145abc00\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:7;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:9;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"18681abd-f6b9-4d04-8114-31ef4d9df1dd\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781187551,\"delay\":null}',0,NULL,1781187551,1781187551),(39,'default','{\"uuid\":\"a1836cfe-1e9b-482d-835f-c259661953de\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:8;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:9;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"a86d80a9-3161-4034-a74e-e19707d7b85c\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781187551,\"delay\":null}',0,NULL,1781187551,1781187551),(40,'default','{\"uuid\":\"861a4a02-6d40-4027-87be-5698ec12fdf6\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:8;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:9;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"a86d80a9-3161-4034-a74e-e19707d7b85c\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781187551,\"delay\":null}',0,NULL,1781187551,1781187551),(41,'default','{\"uuid\":\"7ad98322-c264-4b50-b0fc-63450505ee84\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:10;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:9;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"b40874a2-569f-44cb-9cf8-a3d06171c4bc\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781187551,\"delay\":null}',0,NULL,1781187551,1781187551),(42,'default','{\"uuid\":\"b1f67401-8681-443e-a0d2-8232d334d4a1\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:10;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:9;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"b40874a2-569f-44cb-9cf8-a3d06171c4bc\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781187551,\"delay\":null}',0,NULL,1781187551,1781187551),(43,'default','{\"uuid\":\"62693976-cf70-49a2-811b-6182bd42c576\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:22:\\\"PendaftaranSertifikasi\\\";s:6:\\\"status\\\";s:12:\\\"diverifikasi\\\";s:7:\\\"modelId\\\";i:7;s:2:\\\"id\\\";s:36:\\\"50d1bbb5-12fd-466e-b67c-85c61d3ece55\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781187785,\"delay\":null}',0,NULL,1781187785,1781187785),(44,'default','{\"uuid\":\"a44db86c-549b-4ce7-9be7-9995c8f14d4f\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:22:\\\"PendaftaranSertifikasi\\\";s:6:\\\"status\\\";s:12:\\\"diverifikasi\\\";s:7:\\\"modelId\\\";i:7;s:2:\\\"id\\\";s:36:\\\"50d1bbb5-12fd-466e-b67c-85c61d3ece55\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781187785,\"delay\":null}',0,NULL,1781187785,1781187785),(45,'default','{\"uuid\":\"bfadf039-3c03-48f7-a9ed-f6295b9e0798\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:22:\\\"PendaftaranSertifikasi\\\";s:6:\\\"status\\\";s:5:\\\"lulus\\\";s:7:\\\"modelId\\\";i:7;s:2:\\\"id\\\";s:36:\\\"7a0018ff-97b5-46c1-8293-4e03631e3c81\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781187874,\"delay\":null}',0,NULL,1781187874,1781187874),(46,'default','{\"uuid\":\"5f3fdef8-6683-4525-838d-e07d0f406b23\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:22:\\\"PendaftaranSertifikasi\\\";s:6:\\\"status\\\";s:5:\\\"lulus\\\";s:7:\\\"modelId\\\";i:7;s:2:\\\"id\\\";s:36:\\\"7a0018ff-97b5-46c1-8293-4e03631e3c81\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781187874,\"delay\":null}',0,NULL,1781187874,1781187874),(47,'default','{\"uuid\":\"02b319d5-b4dc-47e5-9718-df7b842a58b0\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:10;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"35e2651b-385b-478a-a95e-7c55362b82cd\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781230764,\"delay\":null}',0,NULL,1781230765,1781230765),(48,'default','{\"uuid\":\"08b6f13d-7e09-4b5b-bedc-87a237ff0999\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:10;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"35e2651b-385b-478a-a95e-7c55362b82cd\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781230765,\"delay\":null}',0,NULL,1781230765,1781230765),(49,'default','{\"uuid\":\"d7128692-785f-4d7d-8898-8a7fe7fd7c5d\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:6;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:10;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"71af853e-b711-4fef-b5ea-f135e92d9574\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781230765,\"delay\":null}',0,NULL,1781230765,1781230765),(50,'default','{\"uuid\":\"b13c1d6f-f66e-424b-abd0-78dc20636b3b\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:6;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:10;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"71af853e-b711-4fef-b5ea-f135e92d9574\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781230765,\"delay\":null}',0,NULL,1781230765,1781230765),(51,'default','{\"uuid\":\"9dafa8db-83a4-4970-9e6b-3b44129f520f\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:7;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:10;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"9b5cf6eb-8b71-4c0c-b0b1-ba5c7dde5e37\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781230765,\"delay\":null}',0,NULL,1781230765,1781230765),(52,'default','{\"uuid\":\"cac29d1f-eed0-4dbb-9576-1de9445391d3\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:7;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:10;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"9b5cf6eb-8b71-4c0c-b0b1-ba5c7dde5e37\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781230765,\"delay\":null}',0,NULL,1781230765,1781230765),(53,'default','{\"uuid\":\"312f17e4-2c4e-4e81-b8a9-d01ffeac023f\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:8;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:10;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"9a0e87bf-651a-4953-baf6-f04675c41384\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781230765,\"delay\":null}',0,NULL,1781230765,1781230765),(54,'default','{\"uuid\":\"ab25c186-ea96-4104-99e1-d774c9e9d164\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:8;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:10;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"9a0e87bf-651a-4953-baf6-f04675c41384\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781230765,\"delay\":null}',0,NULL,1781230765,1781230765),(55,'default','{\"uuid\":\"0745b342-01e7-4d51-bc96-2b7c8ab8220f\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:10;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:10;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"4df1155e-bcb8-4b20-a20a-d97a6b945f2e\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781230765,\"delay\":null}',0,NULL,1781230765,1781230765),(56,'default','{\"uuid\":\"1673600e-d4f5-4a3c-af67-54423087bb44\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:10;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:10;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"4df1155e-bcb8-4b20-a20a-d97a6b945f2e\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781230765,\"delay\":null}',0,NULL,1781230765,1781230765),(57,'default','{\"uuid\":\"ed15b6cb-0e1e-4bbc-9db5-d91ca994a95e\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:13;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:10;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"5ea74481-82e2-434a-be61-9a0c8e760d04\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781230765,\"delay\":null}',0,NULL,1781230765,1781230765),(58,'default','{\"uuid\":\"57e81a4d-bae3-414c-8472-d288559bc110\",\"displayName\":\"App\\\\Notifications\\\\JadwalBaruNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:13;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:40:\\\"App\\\\Notifications\\\\JadwalBaruNotification\\\":2:{s:6:\\\"jadwal\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\JadwalSertifikasi\\\";s:2:\\\"id\\\";i:10;s:9:\\\"relations\\\";a:1:{i:0;s:5:\\\"skema\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"5ea74481-82e2-434a-be61-9a0c8e760d04\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781230765,\"delay\":null}',0,NULL,1781230765,1781230765),(59,'default','{\"uuid\":\"70e6a1d9-3b89-4350-b3ba-f664f552834e\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:13;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:22:\\\"PendaftaranSertifikasi\\\";s:6:\\\"status\\\";s:12:\\\"diverifikasi\\\";s:7:\\\"modelId\\\";i:8;s:2:\\\"id\\\";s:36:\\\"ce022682-1137-456a-803d-9d402679312c\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781230797,\"delay\":null}',0,NULL,1781230797,1781230797),(60,'default','{\"uuid\":\"0747e0cc-6caa-456c-aa11-cbb34988c448\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:13;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:22:\\\"PendaftaranSertifikasi\\\";s:6:\\\"status\\\";s:12:\\\"diverifikasi\\\";s:7:\\\"modelId\\\";i:8;s:2:\\\"id\\\";s:36:\\\"ce022682-1137-456a-803d-9d402679312c\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781230797,\"delay\":null}',0,NULL,1781230797,1781230797),(61,'default','{\"uuid\":\"c00ac1f7-f017-47c6-ac6f-a0fbbf3f3fe7\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:13;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:14:\\\"IzinPenelitian\\\";s:6:\\\"status\\\";s:12:\\\"diverifikasi\\\";s:7:\\\"modelId\\\";i:9;s:2:\\\"id\\\";s:36:\\\"a49f3926-d92b-40aa-a3d2-e2872f123647\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781231005,\"delay\":null}',0,NULL,1781231005,1781231005),(62,'default','{\"uuid\":\"0b1d3ea8-7813-456e-b3ad-f9f18f705d7c\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:13;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:14:\\\"IzinPenelitian\\\";s:6:\\\"status\\\";s:12:\\\"diverifikasi\\\";s:7:\\\"modelId\\\";i:9;s:2:\\\"id\\\";s:36:\\\"a49f3926-d92b-40aa-a3d2-e2872f123647\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781231005,\"delay\":null}',0,NULL,1781231005,1781231005),(63,'default','{\"uuid\":\"765b271d-5718-4981-9469-59298a65cbe5\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:13;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:14:\\\"IzinPenelitian\\\";s:6:\\\"status\\\";s:9:\\\"disetujui\\\";s:7:\\\"modelId\\\";i:9;s:2:\\\"id\\\";s:36:\\\"81cf2f25-8306-4cc2-ac38-43bb1bd28a44\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781231018,\"delay\":null}',0,NULL,1781231018,1781231018),(64,'default','{\"uuid\":\"ea8cb455-d0fa-40a0-95bf-b348b030dd36\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:13;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:14:\\\"IzinPenelitian\\\";s:6:\\\"status\\\";s:9:\\\"disetujui\\\";s:7:\\\"modelId\\\";i:9;s:2:\\\"id\\\";s:36:\\\"81cf2f25-8306-4cc2-ac38-43bb1bd28a44\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781231018,\"delay\":null}',0,NULL,1781231018,1781231018),(65,'default','{\"uuid\":\"8e025300-bd9d-4b40-a994-1f7b7974165b\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:13;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:13:\\\"PeminjamanLab\\\";s:6:\\\"status\\\";s:12:\\\"diverifikasi\\\";s:7:\\\"modelId\\\";i:12;s:2:\\\"id\\\";s:36:\\\"e6f6c3c2-dd33-4e9c-865b-96f324b22cce\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781234146,\"delay\":null}',0,NULL,1781234146,1781234146),(66,'default','{\"uuid\":\"70518090-98c3-4c04-9607-a578ab1876f8\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:13;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:13:\\\"PeminjamanLab\\\";s:6:\\\"status\\\";s:12:\\\"diverifikasi\\\";s:7:\\\"modelId\\\";i:12;s:2:\\\"id\\\";s:36:\\\"e6f6c3c2-dd33-4e9c-865b-96f324b22cce\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781234146,\"delay\":null}',0,NULL,1781234146,1781234146),(67,'default','{\"uuid\":\"188fb219-77b4-43bb-9776-2dc0c7df1479\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:13;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:13:\\\"PeminjamanLab\\\";s:6:\\\"status\\\";s:9:\\\"disetujui\\\";s:7:\\\"modelId\\\";i:12;s:2:\\\"id\\\";s:36:\\\"ed3a68af-3d26-47b0-b4e4-d106015ed77f\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781234189,\"delay\":null}',0,NULL,1781234189,1781234189),(68,'default','{\"uuid\":\"52f4fc7d-f7cf-41d9-a66e-8cfbb6774d6e\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:13;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:13:\\\"PeminjamanLab\\\";s:6:\\\"status\\\";s:9:\\\"disetujui\\\";s:7:\\\"modelId\\\";i:12;s:2:\\\"id\\\";s:36:\\\"ed3a68af-3d26-47b0-b4e4-d106015ed77f\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781234189,\"delay\":null}',0,NULL,1781234189,1781234189),(69,'default','{\"uuid\":\"86909561-a1b2-495f-a679-e2e63c4b3a68\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:13;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:13:\\\"PeminjamanLab\\\";s:6:\\\"status\\\";s:16:\\\"menunggu_kembali\\\";s:7:\\\"modelId\\\";i:12;s:2:\\\"id\\\";s:36:\\\"a1a77a7b-f7d3-43f0-ad29-44d7a903a48e\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781234251,\"delay\":null}',0,NULL,1781234251,1781234251),(70,'default','{\"uuid\":\"8f4fca0b-68a0-4aa8-8f55-77249e07cba6\",\"displayName\":\"App\\\\Notifications\\\\StatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:13;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\StatusUpdatedNotification\\\":4:{s:9:\\\"modelName\\\";s:13:\\\"PeminjamanLab\\\";s:6:\\\"status\\\";s:16:\\\"menunggu_kembali\\\";s:7:\\\"modelId\\\";i:12;s:2:\\\"id\\\";s:36:\\\"a1a77a7b-f7d3-43f0-ad29-44d7a903a48e\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781234251,\"delay\":null}',0,NULL,1781234251,1781234251);
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `log_aktivitas`
--

DROP TABLE IF EXISTS `log_aktivitas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `log_aktivitas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `aktivitas` text NOT NULL,
  `waktu` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `log_aktivitas_user_id_foreign` (`user_id`),
  CONSTRAINT `log_aktivitas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `log_aktivitas`
--

LOCK TABLES `log_aktivitas` WRITE;
/*!40000 ALTER TABLE `log_aktivitas` DISABLE KEYS */;
INSERT INTO `log_aktivitas` VALUES (6,4,'Membuat PeminjamanLab #2','2026-04-25 10:43:04','2026-04-25 02:43:04','2026-04-25 02:43:04'),(11,4,'Memperbarui PeminjamanLab #2','2026-04-25 11:20:51','2026-04-25 03:20:51','2026-04-25 03:20:51'),(13,4,'Memperbarui PeminjamanLab #2','2026-04-25 11:26:13','2026-04-25 03:26:13','2026-04-25 03:26:13'),(24,4,'Memperbarui PeminjamanLab #2','2026-04-28 13:19:43','2026-04-28 05:19:43','2026-04-28 05:19:43'),(25,4,'Memperbarui PeminjamanLab #2','2026-04-28 13:20:19','2026-04-28 05:20:19','2026-04-28 05:20:19'),(26,5,'Membuat PendaftaranSertifikasi #3','2026-04-28 23:43:48','2026-04-28 15:43:48','2026-04-28 15:43:48'),(27,5,'Membuat PeminjamanLab #3','2026-04-28 23:44:41','2026-04-28 15:44:41','2026-04-28 15:44:41'),(28,5,'Membuat IzinPenelitian #2','2026-04-29 03:56:25','2026-04-28 19:56:25','2026-04-28 19:56:25'),(29,5,'Membuat SuratBebasLab #3','2026-04-29 14:10:37','2026-04-29 06:10:37','2026-04-29 06:10:37'),(30,5,'Memperbarui PendaftaranSertifikasi #3','2026-04-29 14:13:25','2026-04-29 06:13:25','2026-04-29 06:13:25'),(31,5,'Memperbarui PeminjamanLab #3','2026-04-29 14:17:54','2026-04-29 06:17:54','2026-04-29 06:17:54'),(32,5,'Membuat IzinPenelitian #3','2026-04-29 14:19:09','2026-04-29 06:19:09','2026-04-29 06:19:09'),(33,5,'Memperbarui IzinPenelitian #3','2026-04-29 14:19:42','2026-04-29 06:19:42','2026-04-29 06:19:42'),(34,5,'Memperbarui PendaftaranSertifikasi #3','2026-04-29 14:21:58','2026-04-29 06:21:58','2026-04-29 06:21:58'),(35,5,'Memperbarui IzinPenelitian #3','2026-04-29 14:22:17','2026-04-29 06:22:17','2026-04-29 06:22:17'),(36,5,'Memperbarui PeminjamanLab #3','2026-04-29 14:22:35','2026-04-29 06:22:35','2026-04-29 06:22:35'),(37,5,'Memperbarui SuratBebasLab #3','2026-04-29 14:23:05','2026-04-29 06:23:05','2026-04-29 06:23:05'),(38,5,'Memperbarui SuratBebasLab #3','2026-04-29 14:29:00','2026-04-29 06:29:00','2026-04-29 06:29:00'),(39,5,'Memperbarui PeminjamanLab #3','2026-04-29 14:30:01','2026-04-29 06:30:01','2026-04-29 06:30:01'),(40,5,'Membuat IzinPenelitian #4','2026-04-30 01:10:09','2026-04-29 17:10:09','2026-04-29 17:10:09'),(41,5,'Memperbarui IzinPenelitian #4','2026-04-30 01:11:13','2026-04-29 17:11:13','2026-04-29 17:11:13'),(42,5,'Memperbarui IzinPenelitian #4','2026-04-30 01:16:38','2026-04-29 17:16:38','2026-04-29 17:16:38'),(43,5,'Memperbarui PeminjamanLab #3','2026-04-30 01:19:15','2026-04-29 17:19:15','2026-04-29 17:19:15'),(44,5,'Membuat SuratBebasLab #4','2026-04-30 01:22:50','2026-04-29 17:22:50','2026-04-29 17:22:50'),(45,5,'Membuat SuratBebasLab #5','2026-04-30 01:22:56','2026-04-29 17:22:56','2026-04-29 17:22:56'),(46,5,'Membuat PeminjamanLab #4','2026-04-30 01:24:16','2026-04-29 17:24:16','2026-04-29 17:24:16'),(47,5,'Memperbarui PeminjamanLab #4','2026-04-30 01:25:06','2026-04-29 17:25:06','2026-04-29 17:25:06'),(48,5,'Memperbarui PeminjamanLab #4','2026-04-30 01:26:14','2026-04-29 17:26:14','2026-04-29 17:26:14'),(49,5,'Memperbarui SuratBebasLab #5','2026-05-03 23:09:41','2026-05-03 15:09:41','2026-05-03 15:09:41'),(50,5,'Memperbarui SuratBebasLab #5','2026-05-03 23:11:42','2026-05-03 15:11:42','2026-05-03 15:11:42'),(51,5,'Membuat PendaftaranSertifikasi #4','2026-05-03 23:15:47','2026-05-03 15:15:47','2026-05-03 15:15:47'),(52,5,'Membuat IzinPenelitian #5','2026-05-03 23:28:35','2026-05-03 15:28:35','2026-05-03 15:28:35'),(53,5,'Membuat PeminjamanLab #5','2026-05-03 23:30:26','2026-05-03 15:30:26','2026-05-03 15:30:26'),(54,5,'Memperbarui PeminjamanLab #5','2026-05-03 23:31:06','2026-05-03 15:31:06','2026-05-03 15:31:06'),(55,5,'Memperbarui IzinPenelitian #5','2026-05-03 23:31:20','2026-05-03 15:31:20','2026-05-03 15:31:20'),(56,5,'Memperbarui SuratBebasLab #4','2026-05-03 23:31:38','2026-05-03 15:31:38','2026-05-03 15:31:38'),(57,5,'Memperbarui IzinPenelitian #5','2026-05-03 23:38:23','2026-05-03 15:38:23','2026-05-03 15:38:23'),(58,5,'Memperbarui PeminjamanLab #5','2026-05-03 23:39:08','2026-05-03 15:39:08','2026-05-03 15:39:08'),(59,5,'Membuat PeminjamanLab #6','2026-05-03 23:40:42','2026-05-03 15:40:42','2026-05-03 15:40:42'),(60,5,'Memperbarui PeminjamanLab #6','2026-05-03 23:43:35','2026-05-03 15:43:35','2026-05-03 15:43:35'),(61,5,'Memperbarui PeminjamanLab #6','2026-05-03 23:45:24','2026-05-03 15:45:24','2026-05-03 15:45:24'),(62,5,'Memperbarui PeminjamanLab #6','2026-05-03 23:46:57','2026-05-03 15:46:57','2026-05-03 15:46:57'),(63,5,'Memperbarui PeminjamanLab #6','2026-05-03 23:47:46','2026-05-03 15:47:46','2026-05-03 15:47:46'),(64,5,'Membuat IzinPenelitian #6','2026-05-04 01:36:07','2026-05-03 17:36:07','2026-05-03 17:36:07'),(65,5,'Membuat PeminjamanLab #7','2026-05-04 02:03:48','2026-05-03 18:03:48','2026-05-03 18:03:48'),(66,5,'Membuat PendaftaranSertifikasi #5','2026-05-04 03:20:51','2026-05-03 19:20:51','2026-05-03 19:20:51'),(67,5,'Membuat IzinPenelitian #7','2026-05-04 03:22:51','2026-05-03 19:22:51','2026-05-03 19:22:51'),(68,5,'Memperbarui IzinPenelitian #7','2026-05-04 03:23:14','2026-05-03 19:23:14','2026-05-03 19:23:14'),(69,5,'Memperbarui IzinPenelitian #7','2026-05-04 03:23:29','2026-05-03 19:23:29','2026-05-03 19:23:29'),(70,5,'Memperbarui PeminjamanLab #7','2026-05-05 01:40:16','2026-05-04 17:40:16','2026-05-04 17:40:16'),(71,5,'Memperbarui PeminjamanLab #7','2026-05-05 01:40:57','2026-05-04 17:40:57','2026-05-04 17:40:57'),(72,5,'Memperbarui PeminjamanLab #7','2026-05-05 01:57:08','2026-05-04 17:57:08','2026-05-04 17:57:08'),(73,5,'Memperbarui PeminjamanLab #7','2026-05-08 18:40:35','2026-05-08 10:40:35','2026-05-08 10:40:35'),(74,5,'Membuat PeminjamanLab #8','2026-05-11 15:50:23','2026-05-11 07:50:23','2026-05-11 07:50:23'),(75,5,'Memperbarui PeminjamanLab #8','2026-05-11 16:05:48','2026-05-11 08:05:48','2026-05-11 08:05:48'),(76,5,'Membuat PeminjamanLab #9','2026-05-11 16:06:25','2026-05-11 08:06:25','2026-05-11 08:06:25'),(77,5,'Memperbarui PeminjamanLab #9','2026-05-11 16:06:31','2026-05-11 08:06:31','2026-05-11 08:06:31'),(78,5,'Memperbarui PeminjamanLab #8','2026-05-11 16:07:18','2026-05-11 08:07:18','2026-05-11 08:07:18'),(79,5,'Memperbarui PeminjamanLab #8','2026-05-11 16:08:08','2026-05-11 08:08:08','2026-05-11 08:08:08'),(80,5,'Memperbarui PeminjamanLab #8','2026-05-11 16:10:51','2026-05-11 08:10:51','2026-05-11 08:10:51'),(81,5,'Membuat PendaftaranSertifikasi #6','2026-05-11 16:52:17','2026-05-11 08:52:17','2026-05-11 08:52:17'),(82,5,'Memperbarui PendaftaranSertifikasi #6','2026-05-11 16:52:43','2026-05-11 08:52:43','2026-05-11 08:52:43'),(83,5,'Memperbarui PendaftaranSertifikasi #6','2026-05-11 16:58:35','2026-05-11 08:58:35','2026-05-11 08:58:35'),(87,5,'Membuat PendaftaranSertifikasi #7','2026-06-11 21:22:55','2026-06-11 13:22:55','2026-06-11 13:22:55'),(88,5,'Memperbarui PendaftaranSertifikasi #7','2026-06-11 21:23:05','2026-06-11 13:23:05','2026-06-11 13:23:05'),(89,5,'Memperbarui PendaftaranSertifikasi #7','2026-06-11 21:24:34','2026-06-11 13:24:34','2026-06-11 13:24:34');
/*!40000 ALTER TABLE `log_aktivitas` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2024_01_01_000001_add_columns_to_users_table',1),(5,'2024_01_01_000002_add_tanda_tangan_to_users_table',1),(6,'2024_01_01_000002_create_skema_sertifikasi_table',1),(7,'2024_01_01_000003_add_jurusan_to_users_table',1),(8,'2024_01_01_000003_create_jadwal_sertifikasi_table',1),(9,'2024_01_01_000004_create_pendaftaran_sertifikasi_table',1),(10,'2024_01_01_000005_create_izin_penelitian_table',1),(11,'2024_01_01_000006_create_peminjaman_lab_table',1),(12,'2024_01_01_000007_create_surat_bebas_lab_table',1),(13,'2024_01_01_000008_create_log_aktivitas_table',1),(14,'2024_01_01_000009_create_beritas_table',1),(15,'2024_01_01_000010_add_nilai_to_pendaftaran_sertifikasi_table',1),(16,'2024_01_01_000010_create_moduls_table',1),(17,'2024_01_01_000011_add_data_dibutuhkan_to_izin_penelitian',1),(18,'2024_01_01_000012_add_kembalikan_status_to_peminjaman_lab',1),(19,'2024_01_01_000013_create_site_settings_table',1),(20,'2026_04_25_000000_add_logo_to_skema_sertifikasi_table',2),(21,'2026_04_25_000001_create_site_settings_table',2),(22,'2026_04_25_000002_add_missing_columns_to_site_settings',3),(23,'2026_04_25_000003_add_kategori_to_beritas',4),(24,'2026_04_25_000004_create_struktur_organisasi_table',5),(25,'2026_04_25_000005_add_missing_columns_to_moduls_table',6),(26,'2026_04_25_000006_add_daftar_ruangan_to_site_settings',7),(27,'2026_04_25_000007_create_ruangans_table',8),(28,'2026_04_25_000008_create_program_studis_table',9),(29,'2026_04_26_000000_add_tema_warna_to_site_settings',10),(30,'0001_01_01_000003_create_password_reset_tokens_table',11),(31,'2024_01_01_000013_add_waktu_kembali_to_peminjaman_lab',11),(32,'2026_05_03_000000_add_profile_completed_to_users_table',11),(33,'2026_05_03_174212_add_email_domains_to_site_settings_table',11);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `moduls`
--

DROP TABLE IF EXISTS `moduls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `moduls` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nama_modul` varchar(255) NOT NULL,
  `mata_kuliah` varchar(255) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `file_path` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `moduls_user_id_foreign` (`user_id`),
  CONSTRAINT `moduls_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `moduls`
--

LOCK TABLES `moduls` WRITE;
/*!40000 ALTER TABLE `moduls` DISABLE KEYS */;
INSERT INTO `moduls` VALUES (1,'Jaringan Komputer','Pengantar Jaringan Komputer',NULL,'moduls/2CqNtMhS6FU888FVlsRgdSqDCYYZEo2DaCjAMpNa.pdf','2026-04-25 02:46:26','2026-04-25 02:46:26',4);
/*!40000 ALTER TABLE `moduls` ENABLE KEYS */;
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
-- Table structure for table `peminjaman_lab`
--

DROP TABLE IF EXISTS `peminjaman_lab`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `peminjaman_lab` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `ruangan` varchar(100) NOT NULL,
  `tanggal_pinjam` date NOT NULL,
  `jam_mulai` time NOT NULL,
  `jam_selesai` time NOT NULL,
  `keperluan` text NOT NULL,
  `status` enum('menunggu','diverifikasi','disetujui','ditolak','menunggu_kembali','dikembalikan') NOT NULL DEFAULT 'menunggu',
  `surat_keterangan` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `waktu_dikembalikan` timestamp NULL DEFAULT NULL,
  `waktu_diterima_admin` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `peminjaman_lab_user_id_foreign` (`user_id`),
  CONSTRAINT `peminjaman_lab_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `peminjaman_lab`
--

LOCK TABLES `peminjaman_lab` WRITE;
/*!40000 ALTER TABLE `peminjaman_lab` DISABLE KEYS */;
INSERT INTO `peminjaman_lab` VALUES (2,4,'Lab Multimedia','2026-04-25','18:42:00','18:44:00','kelas','dikembalikan',NULL,'2026-04-25 02:43:04','2026-04-28 05:20:19',NULL,NULL),(3,5,'Lab Multimedia','2026-04-29','14:13:00','17:35:00','adds','dikembalikan','peminjaman/4jq7iqG0bLC14QCx34Y2hH5eCHxiltuvsOo6jVoi.pdf','2026-04-28 15:44:41','2026-04-29 17:19:15',NULL,NULL),(4,5,'Lab Kom 1','2026-04-30','08:00:00','18:00:00','kebutuhan akademik','disetujui','peminjaman/xZUISvJi7yUc2RKSIHevayS5GX28BhGViVz5Bia0.pdf','2026-04-29 17:24:16','2026-04-29 17:26:14',NULL,NULL),(5,5,'Lab Multimedia','2026-05-04','08:30:00','20:30:00','Kegiatan Akademik','disetujui','peminjaman/6IYKmhqPBcxEevRwSP3L4SYlrREVQx27zvsTwKGY.png','2026-05-03 15:30:26','2026-05-03 15:39:08',NULL,NULL),(6,5,'Lab Kom 1','2026-05-04','08:40:00','19:40:00','awdaafwcadwa','dikembalikan','peminjaman/ymOgFTpwoYFg846wWdraSgQvJql62u7uFNGFMd7Y.png','2026-05-03 15:40:42','2026-05-03 15:47:46','2026-05-03 15:46:56','2026-05-03 15:47:46'),(7,5,'Lab Kom 1','2026-05-04','10:02:00','18:00:00','ajanwdjnacjbwajdnj','dikembalikan','peminjaman/ysTxGZdhCqrk3W7X6GhoEco99ikq5EZgg1XfPHat.png','2026-05-03 18:03:48','2026-05-08 10:40:33','2026-05-04 17:57:07','2026-05-08 10:40:33'),(8,5,'Lab Kom 1','2026-05-22','11:12:00','14:13:00','awdawdw','dikembalikan','peminjaman/86S6TkitmWS8qrWLv2wWz4tSsc3y5x8lqizNpQoA.pdf','2026-05-11 07:50:23','2026-05-11 08:10:51','2026-05-11 08:08:08','2026-05-11 08:10:51'),(9,5,'Lab Kom 2','2026-06-03','06:00:00','18:00:00','adad','ditolak','peminjaman/x3oTX4bvzD0kkVDeV4PLEEJKXjj52AfrROBVrK8A.pdf','2026-05-11 08:06:25','2026-05-11 08:06:31',NULL,NULL);
/*!40000 ALTER TABLE `peminjaman_lab` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pendaftaran_sertifikasi`
--

DROP TABLE IF EXISTS `pendaftaran_sertifikasi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pendaftaran_sertifikasi` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `jadwal_id` bigint(20) unsigned NOT NULL,
  `dokumen_berkas` varchar(255) DEFAULT NULL,
  `status` enum('menunggu','diverifikasi','lulus','tidak_lulus') NOT NULL DEFAULT 'menunggu',
  `token_ujian` varchar(10) DEFAULT NULL,
  `jawaban_ujian` text DEFAULT NULL,
  `hasil_validasi` text DEFAULT NULL,
  `nilai` tinyint(3) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pendaftaran_sertifikasi_user_id_foreign` (`user_id`),
  KEY `pendaftaran_sertifikasi_jadwal_id_foreign` (`jadwal_id`),
  CONSTRAINT `pendaftaran_sertifikasi_jadwal_id_foreign` FOREIGN KEY (`jadwal_id`) REFERENCES `jadwal_sertifikasi` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pendaftaran_sertifikasi_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pendaftaran_sertifikasi`
--

LOCK TABLES `pendaftaran_sertifikasi` WRITE;
/*!40000 ALTER TABLE `pendaftaran_sertifikasi` DISABLE KEYS */;
INSERT INTO `pendaftaran_sertifikasi` VALUES (3,5,1,'sertifikasi/iPqYEidtqCPavQQYIaQ3a7EfghgRzHbr2FOVawv5.pdf','lulus','86A8OT',NULL,NULL,89,'2026-04-28 15:43:48','2026-04-29 06:21:58'),(7,5,9,'sertifikasi/au3ZJW6vsAbjbPUsP6DcdYuw8gM3bMIq358Vj9KT.jpg','lulus','NKDHOL',NULL,NULL,80,'2026-06-11 13:22:55','2026-06-11 13:24:34');
/*!40000 ALTER TABLE `pendaftaran_sertifikasi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `program_studis`
--

DROP TABLE IF EXISTS `program_studis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `program_studis` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nama_program_studi` varchar(255) NOT NULL,
  `jenjang` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `program_studis`
--

LOCK TABLES `program_studis` WRITE;
/*!40000 ALTER TABLE `program_studis` DISABLE KEYS */;
INSERT INTO `program_studis` VALUES (1,'Sistem Informasi','S1','2026-04-25 05:35:30','2026-04-25 05:35:30'),(2,'Manajemen Informasi','D3','2026-04-29 06:23:44','2026-04-29 06:23:56'),(3,'Teknik Informatik','S1','2026-05-03 15:32:08','2026-05-03 15:32:08');
/*!40000 ALTER TABLE `program_studis` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ruangans`
--

DROP TABLE IF EXISTS `ruangans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ruangans` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nama_ruangan` varchar(255) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `fasilitas` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ruangans`
--

LOCK TABLES `ruangans` WRITE;
/*!40000 ALTER TABLE `ruangans` DISABLE KEYS */;
INSERT INTO `ruangans` VALUES (1,'Lab Multimedia',NULL,NULL,'2026-04-25 05:23:19','2026-04-25 05:23:19'),(2,'Lab Kom 1',NULL,NULL,'2026-04-29 06:23:23','2026-04-29 06:23:23'),(3,'Lab Kom 2',NULL,NULL,'2026-05-03 15:31:55','2026-05-03 15:31:55');
/*!40000 ALTER TABLE `ruangans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `site_settings`
--

DROP TABLE IF EXISTS `site_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `site_settings` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nama_website` varchar(255) DEFAULT NULL,
  `nama_kampus` varchar(255) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `favicon` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `telepon` varchar(255) DEFAULT NULL,
  `email_kontak` varchar(255) DEFAULT NULL,
  `jam_operasional` varchar(255) DEFAULT NULL,
  `facebook` varchar(255) DEFAULT NULL,
  `instagram` varchar(255) DEFAULT NULL,
  `twitter` varchar(255) DEFAULT NULL,
  `youtube` varchar(255) DEFAULT NULL,
  `daftar_ruangan` text DEFAULT NULL,
  `gallery_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`gallery_images`)),
  `tema_warna` varchar(255) DEFAULT 'ungu',
  `domain_email_mahasiswa` varchar(255) DEFAULT NULL,
  `domain_email_pegawai` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `site_settings`
--

LOCK TABLES `site_settings` WRITE;
/*!40000 ALTER TABLE `site_settings` DISABLE KEYS */;
INSERT INTO `site_settings` VALUES (1,'SILAB STMIK Samarinda','STMIK Samarinda','site/85auSVSzWmRcbHOzdNksklm6W3AxDw2aM2Ll6nw1.png',NULL,'2026-04-14 00:04:46','2026-06-11 13:14:11',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'[\"site\\/gallery\\/J452bQx5sjGft0he6lRVWPmO8LvaSnQKzgRXR8Ur.jpg\"]','merah',NULL,NULL);
/*!40000 ALTER TABLE `site_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `skema_sertifikasi`
--

DROP TABLE IF EXISTS `skema_sertifikasi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `skema_sertifikasi` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nama_skema` varchar(100) NOT NULL,
  `deskripsi` text NOT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `skema_sertifikasi`
--

LOCK TABLES `skema_sertifikasi` WRITE;
/*!40000 ALTER TABLE `skema_sertifikasi` DISABLE KEYS */;
INSERT INTO `skema_sertifikasi` VALUES (1,'Canva Code','Build interactive experiences instantly—no code required. With Canva Code, transform your designs, websites, social posts, and more.','skema_logos/zynfXtQ857FRVlAd6Y58lACahhFWjScxxpdnRP0b.png','2026-04-25 00:20:22','2026-04-29 07:01:04'),(10,'OpenAI','Belajar menggunakan AI','skema_logos/5aEULBSqnXiw8bZQZF4uu5DeNfkaE4anvPaaZDEN.webp','2026-06-11 13:11:11','2026-06-11 13:11:11'),(11,'Google Training','Lorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. In id cursus mi pretium tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. Iaculis massa nisl malesuada lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra inceptos himenaeos.','skema_logos/3DfEEtLRvI68SmUjsYAwEP5OEto0dlhoPm8X0xGd.webp','2026-06-11 13:18:40','2026-06-11 13:18:40'),(12,'adwkwd','jandjndjwn','skema_logos/B2WgLfmeWeI6a3JXSCsHh5u73p8bIUWAw5U8V3qm.jpg','2026-06-12 01:19:08','2026-06-12 01:19:08');
/*!40000 ALTER TABLE `skema_sertifikasi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `struktur_organisasi`
--

DROP TABLE IF EXISTS `struktur_organisasi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `struktur_organisasi` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) NOT NULL,
  `jabatan` varchar(255) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `urutan` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `struktur_organisasi`
--

LOCK TABLES `struktur_organisasi` WRITE;
/*!40000 ALTER TABLE `struktur_organisasi` DISABLE KEYS */;
INSERT INTO `struktur_organisasi` VALUES (1,'awdsdcad','sdcac','sdacsd',NULL,0,'2026-04-29 06:25:31','2026-04-29 06:25:31');
/*!40000 ALTER TABLE `struktur_organisasi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `surat_bebas_lab`
--

DROP TABLE IF EXISTS `surat_bebas_lab`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `surat_bebas_lab` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `tanggal_pengajuan` date NOT NULL,
  `status` enum('menunggu','masih_tanggungan','diverifikasi','disetujui') NOT NULL DEFAULT 'menunggu',
  `catatan` text DEFAULT NULL,
  `tanggal_disetujui` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `surat_bebas_lab_user_id_foreign` (`user_id`),
  CONSTRAINT `surat_bebas_lab_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `surat_bebas_lab`
--

LOCK TABLES `surat_bebas_lab` WRITE;
/*!40000 ALTER TABLE `surat_bebas_lab` DISABLE KEYS */;
INSERT INTO `surat_bebas_lab` VALUES (3,5,'2026-04-29','disetujui',NULL,'2026-04-29','2026-04-29 06:10:37','2026-04-29 06:29:00'),(4,5,'2026-04-30','diverifikasi',NULL,NULL,'2026-04-29 17:22:50','2026-05-03 15:31:38'),(5,5,'2026-04-30','disetujui',NULL,'2026-05-03','2026-04-29 17:22:56','2026-05-03 15:11:42');
/*!40000 ALTER TABLE `surat_bebas_lab` ENABLE KEYS */;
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
  `nim_nip` varchar(30) DEFAULT NULL,
  `jurusan` varchar(100) DEFAULT NULL,
  `profile_completed` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'Flag untuk menandai profil mahasiswa sudah lengkap',
  `email` varchar(255) NOT NULL,
  `role` enum('mahasiswa','admin','kepala_lab','dosen') NOT NULL DEFAULT 'mahasiswa',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `foto_profil` varchar(255) DEFAULT NULL,
  `tanda_tangan` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Test User',NULL,NULL,0,'test@example.com','admin','2026-04-14 00:04:45','$2y$12$nPg3egFa8l1q9Yy6PpukFOLtVJ9PAWWM1ZGmK62lQYevxs21nic9q','ABE3UQ46EwNOkIc3kiemZ02BFyDGXIIZTsm44kr6wrn639M6nDWY8LzS69HV',NULL,NULL,'2026-04-14 00:04:46','2026-04-14 00:04:46'),(3,'Risna','123456789','Teknik Informatika',0,'keplab@stmik-smd.ac.id','kepala_lab','2026-04-25 02:41:36','$2y$12$1ifSedh186VsOp2FPElQS.6D9Gr0fA94muowjxjTIjTey0KaWma/.',NULL,'foto_profil/sHKxEKfwxsM2ibyyI3YvILASxDYk4RW8YkCcDA21.png','tanda_tangan/brmKm454JRTzlr0RVZnbKtwcUA9TjdpG7gttTpyU.jpg','2026-04-25 02:41:36','2026-04-29 06:35:47'),(4,'Dosen','1234567890','Teknik Informatika',0,'dosen@stmik-smd.ac.id','dosen','2026-04-25 02:42:24','$2y$12$eemFrAH8X8aivPnBDhpKA.69M1DD08z86fjjbQjDLAp/jffVB5Iwy',NULL,NULL,NULL,'2026-04-25 02:42:24','2026-04-25 02:42:24'),(5,'Anggara Kurniawan','12131313','Sistem Informasi',1,'1@gmail.com','mahasiswa',NULL,'$2y$12$2G.LzJi/3d9hMHMXwjjhoe2IJ9Sqz7UHVQy/Xdw1fxMl6Ilx8TITi',NULL,'foto_profil/n9seJDLsHaT4iadL5ImVrn6mvGO8MMfDRYkvP7bF.png',NULL,'2026-04-28 06:38:59','2026-05-03 15:13:53'),(6,'1',NULL,NULL,0,'12@gmail.com','mahasiswa',NULL,'$2y$12$1s1eT88e28NNcUT8K/cKO.Mfx.IRvnH6T3h2qAIzjviJFbgzGVOU.',NULL,NULL,NULL,'2026-04-28 07:54:14','2026-04-28 07:54:14'),(7,'Demo Account','19321083','Sistem Informasi',1,'demo@gmail.com','mahasiswa',NULL,'$2y$12$JxCo1knHfLNPKcjQCdCUe.Ofz4lJUm5aaHQWGpBN1jh7dRkaFBj7u',NULL,'foto_profil/3J5fH3F0uryk306Hsl4ShhfDGYwttlEXzP5T9jYb.png',NULL,'2026-05-03 18:31:01','2026-05-03 18:31:40'),(8,'123@gmail.com','1234144','Manajemen Informasi',1,'123@gmail.com','mahasiswa',NULL,'$2y$12$bUKFR12GyYFyKynXgYBIL.SMwxVO3IgXt8TRf6tNNl616kMEdksCy',NULL,'foto_profil/D35xr4c4etHvfyiFDDgxOWHH11198kz9VmJ2jbpQ.jpg',NULL,'2026-06-08 00:00:18','2026-06-08 00:00:35'),(10,'123awdad',NULL,NULL,0,'1234@stmiksamarinda.ac.id','mahasiswa',NULL,'$2y$12$HXw.nSMjrl92Ta6Ra9Vdgu3eTPuM58FLeGnTYBz/6ZwRo8TGpNJo6',NULL,NULL,NULL,'2026-06-11 09:37:09','2026-06-11 09:37:09'),(14,'Anggara Kurniawan','10221074','Sistem Informasi',1,'narifian50@gmail.com','mahasiswa',NULL,'$2y$12$thzDesbBinPAOuf4rsrM.ORh1.L2g18ZHJCtPuDQA8e6utYYi9Mze','3zmSIPmOmtEvwDNmrkeCCI1vDsNdQOIjeBivISToqocPNEYYSOD2KNpw0LgQ','foto_profil/iHbUWZ2tMTkP5S31vXRgGKJM76cYLkg71oChIjKZ.jpg',NULL,'2026-06-12 06:39:14','2026-06-12 07:35:21');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'lab_management'
--

--
-- Dumping routines for database 'lab_management'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-17 12:09:13
