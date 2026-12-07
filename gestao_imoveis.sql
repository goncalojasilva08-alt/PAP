CREATE DATABASE  IF NOT EXISTS `gestao_imoveis` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `gestao_imoveis`;
-- MySQL dump 10.13  Distrib 8.0.29, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: gestao_imoveis
-- ------------------------------------------------------
-- Server version	8.0.39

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
-- Table structure for table `imagem`
--

DROP TABLE IF EXISTS `imagem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `imagem` (
  `id` int NOT NULL AUTO_INCREMENT,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `principal` tinyint(1) DEFAULT '0',
  `id_imovel` int NOT NULL,
  `ordem` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `fk_imagem_imovel` (`id_imovel`),
  CONSTRAINT `fk_imagem_imovel` FOREIGN KEY (`id_imovel`) REFERENCES `imovel` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `imagem`
--

LOCK TABLES `imagem` WRITE;
/*!40000 ALTER TABLE `imagem` DISABLE KEYS */;
INSERT INTO `imagem` VALUES (1,'/uploads/imoveis/1-1.jpg',1,1,1),(2,'/uploads/imoveis/1-2.jpg',0,1,2),(3,'/uploads/imoveis/2-1.jpg',1,2,1),(4,'/uploads/imoveis/2-2.jpg',0,2,2),(5,'/uploads/imoveis/3-1.jpg',1,3,1),(6,'/uploads/imoveis/4-1.jpg',1,4,1),(7,'/uploads/imoveis/5-1.jpg',1,5,1),(8,'/uploads/imoveis/6-1.jpg',1,6,1),(9,'/uploads/imoveis/6-2.jpg',0,6,2),(10,'/uploads/imoveis/7-1.jpg',1,7,1),(11,'/uploads/imoveis/8-1.jpg',1,8,1);
/*!40000 ALTER TABLE `imagem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `imovel`
--

DROP TABLE IF EXISTS `imovel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `imovel` (
  `id` int NOT NULL AUTO_INCREMENT,
  `titulo` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao` text COLLATE utf8mb4_unicode_ci,
  `preco` decimal(12,2) NOT NULL,
  `morada` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `area_m2` decimal(8,2) DEFAULT NULL,
  `quartos` int DEFAULT NULL,
  `casas_banho` int DEFAULT NULL,
  `estado` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `publicado_em` datetime DEFAULT CURRENT_TIMESTAMP,
  `id_utilizador` int NOT NULL,
  `id_localidade` int NOT NULL,
  `id_tipologia` int NOT NULL,
  `id_transacao` int DEFAULT NULL,
  `atualizado_em` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `aprovado` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `fk_imovel_utilizador` (`id_utilizador`),
  KEY `fk_imovel_localidade` (`id_localidade`),
  KEY `fk_imovel_tipologia` (`id_tipologia`),
  KEY `fk_imovel_transacao` (`id_transacao`),
  CONSTRAINT `fk_imovel_localidade` FOREIGN KEY (`id_localidade`) REFERENCES `localidade` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_imovel_tipologia` FOREIGN KEY (`id_tipologia`) REFERENCES `tipologia` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_imovel_transacao` FOREIGN KEY (`id_transacao`) REFERENCES `transacao` (`id`),
  CONSTRAINT `fk_imovel_utilizador` FOREIGN KEY (`id_utilizador`) REFERENCES `utilizador` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `imovel`
--

LOCK TABLES `imovel` WRITE;
/*!40000 ALTER TABLE `imovel` DISABLE KEYS */;
INSERT INTO `imovel` VALUES (1,'Apartamento T2 com vista mar','Apartamento luminoso com varanda e vista para o oceano, perto do centro.',285000.00,'Rua das Hortênsias 12',92.50,2,2,'disponivel','2026-11-30 10:23:30',2,1,3,1,'2026-11-30 10:23:30',1),(2,'Moradia T3 com jardim','Moradia com jardim, garagem e zona de churrasco.',420000.00,'Caminho do Pomar 45',210.00,3,3,'disponivel','2026-11-30 10:23:30',3,2,5,1,'2026-11-30 10:23:30',1),(3,'Estúdio T0 mobilado','Estúdio totalmente equipado, ideal para uma pessoa.',650.00,'Avenida do Mar 88',35.00,0,1,'disponivel','2026-11-30 10:23:30',2,1,1,2,'2026-11-30 10:23:30',1),(4,'Apartamento T1 renovado','T1 recentemente renovado, com cozinha equipada.',195000.00,'Rua da Praia 7',55.00,1,1,'disponivel','2026-11-30 10:23:30',4,3,2,1,'2026-11-30 10:23:30',1),(5,'T3 para arrendar perto da escola','Apartamento espaçoso, com arrecadação e lugar de estacionamento.',1100.00,'Rua do Colégio 20',118.00,3,2,'disponivel','2026-11-30 10:23:30',3,4,4,2,'2026-11-30 10:23:30',1),(6,'Moradia de férias na Calheta','Moradia com piscina, disponível para estadias curtas.',180.00,'Estrada do Mar 3',150.00,3,2,'disponivel','2026-11-30 10:23:30',4,6,5,3,'2026-11-30 10:23:30',1),(7,'T2 em Ponta do Sol','Apartamento tranquilo com varanda virada a sul.',235000.00,'Rua do Sol 15',80.00,2,1,'vendido','2026-11-30 10:23:30',2,5,3,1,'2026-11-30 10:23:30',1),(8,'T1 aguarda aprovação','Anúncio submetido por cliente, ainda por validar pelo administrador.',160000.00,'Rua Nova 9',48.00,1,1,'disponivel','2026-11-30 10:23:30',3,1,2,1,'2026-11-30 10:23:30',0);
/*!40000 ALTER TABLE `imovel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `localidade`
--

DROP TABLE IF EXISTS `localidade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `localidade` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `localidade`
--

LOCK TABLES `localidade` WRITE;
/*!40000 ALTER TABLE `localidade` DISABLE KEYS */;
INSERT INTO `localidade` VALUES (1,'Funchal'),(2,'Câmara de Lobos'),(3,'Machico'),(4,'Santa Cruz'),(5,'Ponta do Sol'),(6,'Calheta');
/*!40000 ALTER TABLE `localidade` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipologia`
--

DROP TABLE IF EXISTS `tipologia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipologia` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipologia`
--

LOCK TABLES `tipologia` WRITE;
/*!40000 ALTER TABLE `tipologia` DISABLE KEYS */;
INSERT INTO `tipologia` VALUES (1,'T0'),(2,'T1'),(3,'T2'),(4,'T3'),(5,'Moradia');
/*!40000 ALTER TABLE `tipologia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transacao`
--

DROP TABLE IF EXISTS `transacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transacao` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tipo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transacao`
--

LOCK TABLES `transacao` WRITE;
/*!40000 ALTER TABLE `transacao` DISABLE KEYS */;
INSERT INTO `transacao` VALUES (1,'Venda'),(2,'Arrendamento'),(3,'Arrendamento temporário');
/*!40000 ALTER TABLE `transacao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `utilizador`
--

DROP TABLE IF EXISTS `utilizador`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `utilizador` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `criado_em` datetime DEFAULT CURRENT_TIMESTAMP,
  `papel` enum('cliente','admin') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'cliente',
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `utilizador`
--

LOCK TABLES `utilizador` WRITE;
/*!40000 ALTER TABLE `utilizador` DISABLE KEYS */;
INSERT INTO `utilizador` VALUES (1,'Administrador','admin@imoveis.pt','$2b$10$HASH_ADMIN_SUBSTITUIR','912000001','2026-11-30 10:22:49','admin'),(2,'Marta Freitas','marta.freitas@email.pt','$2b$10$HASH_MARTA_SUBSTITUIR','912000002','2026-11-30 10:22:49','cliente'),(3,'Rui Gouveia','rui.gouveia@email.pt','$2b$10$HASH_RUI_SUBSTITUIR','912000003','2026-11-30 10:22:49','cliente'),(4,'Inês Camacho','ines.camacho@email.pt','$2b$10$HASH_INES_SUBSTITUIR','912000004','2026-11-30 10:22:49','cliente');
/*!40000 ALTER TABLE `utilizador` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-07 11:02:05
