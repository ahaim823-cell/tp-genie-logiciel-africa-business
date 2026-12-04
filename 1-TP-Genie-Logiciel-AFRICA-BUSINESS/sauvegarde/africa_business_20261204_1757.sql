-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: africa_business
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `categorie`
--

DROP TABLE IF EXISTS `categorie`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorie` (
  `id_categorie` smallint unsigned NOT NULL AUTO_INCREMENT,
  `libelle` varchar(60) NOT NULL,
  PRIMARY KEY (`id_categorie`),
  UNIQUE KEY `uq_categorie_libelle` (`libelle`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorie`
--

LOCK TABLES `categorie` WRITE;
/*!40000 ALTER TABLE `categorie` DISABLE KEYS */;
INSERT INTO `categorie` VALUES (6,'Énergie'),(7,'Fournitures de bureau'),(3,'Impression'),(8,'Mobilier de bureau'),(1,'Ordinateurs'),(2,'Périphériques'),(4,'Réseau'),(5,'Stockage');
/*!40000 ALTER TABLE `categorie` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `client`
--

DROP TABLE IF EXISTS `client`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `client` (
  `id_client` int unsigned NOT NULL AUTO_INCREMENT,
  `code_client` varchar(12) NOT NULL,
  `type_client` enum('PARTICULIER','ENTREPRISE') NOT NULL,
  `nom` varchar(100) NOT NULL COMMENT 'Nom ou raison sociale',
  `prenoms` varchar(80) DEFAULT NULL,
  `telephone` varchar(20) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `adresse` varchar(120) DEFAULT NULL,
  `ifu` char(13) DEFAULT NULL COMMENT 'Identifiant fiscal unique (entreprises)',
  `date_creation` date NOT NULL,
  PRIMARY KEY (`id_client`),
  UNIQUE KEY `uq_client_code` (`code_client`),
  UNIQUE KEY `uq_client_telephone` (`telephone`),
  UNIQUE KEY `uq_client_ifu` (`ifu`),
  KEY `ix_client_nom` (`nom`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='RG4 : le téléphone identifie un client de façon unique (évite les doublons)';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `client`
--

LOCK TABLES `client` WRITE;
/*!40000 ALTER TABLE `client` DISABLE KEYS */;
INSERT INTO `client` VALUES (1,'CL-0001','ENTREPRISE','Cabinet d\'expertise comptable Lokossa Conseil',NULL,'+229 0161100001','contact@lokossaconseil.bj','Cotonou, Ganhi','3201800012345','2024-02-10'),(2,'CL-0002','ENTREPRISE','Cyber Espace Zogbo',NULL,'+229 0161100002','cyberzogbo@mail.bj','Cotonou, Zogbo','3201900023456','2024-03-05'),(3,'CL-0003','ENTREPRISE','Complexe scolaire Les Étoiles de Calavi',NULL,'+229 0161100003','etoiles.calavi@mail.bj','Abomey-Calavi, Tankpè','3202000034567','2024-05-18'),(4,'CL-0004','ENTREPRISE','ONG Mains Unies pour le Développement',NULL,'+229 0161100004','mainsunies@ong.bj','Porto-Novo, Avakpa','3202100045678','2024-06-01'),(5,'CL-0005','ENTREPRISE','Hôtel La Lagune Bleue',NULL,'+229 0161100005','reservation@lagunebleue.bj','Grand-Popo, Avlékété','3202200056789','2024-09-23'),(6,'CL-0006','ENTREPRISE','Clinique Médicale Saint-Gabriel de Bohicon',NULL,'+229 0161100006','clinique.sg@mail.bj','Bohicon, Sodohomè','3202300067890','2025-01-14'),(7,'CL-0007','ENTREPRISE','Imprimerie Graphik Plus',NULL,'+229 0161100007','graphikplus@mail.bj','Cotonou, Dantokpa','3202300078901','2025-04-02'),(8,'CL-0008','PARTICULIER','AHOUANSOU','Ghislain','+229 0161100008','g.ahouansou@mail.bj','Cotonou, Vèdoko',NULL,'2025-02-20'),(9,'CL-0009','PARTICULIER','DJIDONOU','Rachelle','+229 0161100009',NULL,'Abomey-Calavi, Arconville',NULL,'2025-03-11'),(10,'CL-0010','PARTICULIER','HOUNSOU','Prudence','+229 0161100010','p.hounsou@mail.bj','Cotonou, Sainte-Rita',NULL,'2025-05-30'),(11,'CL-0011','PARTICULIER','KOUTON','Bertin','+229 0161100011',NULL,'Ouidah, Tové',NULL,'2025-07-07'),(12,'CL-0012','PARTICULIER','MÈDÉGAN','Josiane','+229 0161100012','j.medegan@mail.bj','Cotonou, Menontin',NULL,'2025-08-19'),(13,'CL-0013','PARTICULIER','ASSOGBA','Fortuné','+229 0161100013',NULL,'Porto-Novo, Djassin',NULL,'2025-10-02'),(14,'CL-0014','ENTREPRISE','Mairie annexe de Godomey (service technique)',NULL,'+229 0161100014','st.godomey@mail.bj','Abomey-Calavi, Godomey','3202500089012','2026-01-12'),(15,'CL-0015','PARTICULIER','TCHIBOZO','Arnaud','+229 0161100015','a.tchibozo@mail.bj','Cotonou, Cocotomey',NULL,'2026-06-25');
/*!40000 ALTER TABLE `client` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_client_ad` AFTER DELETE ON `client` FOR EACH ROW BEGIN
  INSERT INTO journal_audit (utilisateur, action, table_cible, id_cible, detail)
  VALUES (USER(), 'DELETE', 'client', OLD.id_client, CONCAT(OLD.code_client, ' ', OLD.nom));
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `commande_fournisseur`
--

DROP TABLE IF EXISTS `commande_fournisseur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `commande_fournisseur` (
  `id_commande` int unsigned NOT NULL AUTO_INCREMENT,
  `numero` varchar(20) NOT NULL,
  `date_commande` date NOT NULL,
  `date_prevue` date DEFAULT NULL,
  `statut` enum('BROUILLON','APPROUVEE','ENVOYEE','PARTIELLEMENT_RECUE','RECUE','ANNULEE') NOT NULL DEFAULT 'BROUILLON',
  `id_fournisseur` int unsigned NOT NULL,
  `id_employe` int unsigned NOT NULL COMMENT 'Agent des achats émetteur',
  PRIMARY KEY (`id_commande`),
  UNIQUE KEY `uq_commande_numero` (`numero`),
  KEY `fk_commande_fournisseur` (`id_fournisseur`),
  KEY `fk_commande_employe` (`id_employe`),
  CONSTRAINT `fk_commande_employe` FOREIGN KEY (`id_employe`) REFERENCES `employe` (`id_employe`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_commande_fournisseur` FOREIGN KEY (`id_fournisseur`) REFERENCES `fournisseur` (`id_fournisseur`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `commande_fournisseur`
--

LOCK TABLES `commande_fournisseur` WRITE;
/*!40000 ALTER TABLE `commande_fournisseur` DISABLE KEYS */;
INSERT INTO `commande_fournisseur` VALUES (1,'CMD-2026-00001','2026-09-15','2026-09-20','RECUE',1,5),(2,'CMD-2026-00002','2026-10-01','2026-10-16','RECUE',3,5),(3,'CMD-2026-00003','2026-10-20','2026-11-01','PARTIELLEMENT_RECUE',2,5),(4,'CMD-2026-00004','2026-11-25','2026-12-05','ENVOYEE',5,5),(5,'CMD-2026-00005','2026-11-26','2026-12-01','RECUE',1,5),(6,'CMD-2026-00006','2026-11-28','2026-12-05','BROUILLON',6,5);
/*!40000 ALTER TABLE `commande_fournisseur` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_commande_bu` BEFORE UPDATE ON `commande_fournisseur` FOR EACH ROW BEGIN
  IF NEW.statut = 'APPROUVEE' AND OLD.statut <> 'APPROUVEE'
     AND USER() NOT LIKE 'root@%'
     AND NOT EXISTS (SELECT 1 FROM mysql.role_edges
                      WHERE FROM_USER = 'r_direction' AND CONCAT(TO_USER, '@', TO_HOST) = USER()) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Approbation réservée à la Direction générale (H6)';
  END IF;
  IF OLD.statut = 'BROUILLON' AND NEW.statut = 'ENVOYEE'
     AND (SELECT COALESCE(SUM(quantite_commandee * prix_unitaire), 0) FROM ligne_commande
           WHERE id_commande = NEW.id_commande) > 2000000 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Commande > 2 000 000 FCFA : approbation du DG requise (H6)';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `compte_utilisateur`
--

DROP TABLE IF EXISTS `compte_utilisateur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `compte_utilisateur` (
  `id_compte` int unsigned NOT NULL AUTO_INCREMENT,
  `login` varchar(30) NOT NULL,
  `mot_de_passe_hash` char(64) NOT NULL COMMENT 'SHA-256 salé, jamais en clair',
  `sel` char(32) NOT NULL,
  `role` enum('DIRECTEUR','COMMERCIAL','ACHETEUR','MAGASINIER','COMPTABLE','RH','ADMINISTRATEUR') NOT NULL,
  `actif` tinyint(1) NOT NULL DEFAULT '1',
  `echecs_connexion` tinyint unsigned NOT NULL DEFAULT '0',
  `derniere_connexion` datetime DEFAULT NULL,
  `id_employe` int unsigned NOT NULL,
  PRIMARY KEY (`id_compte`),
  UNIQUE KEY `uq_compte_login` (`login`),
  UNIQUE KEY `uq_compte_employe` (`id_employe`),
  CONSTRAINT `fk_compte_employe` FOREIGN KEY (`id_employe`) REFERENCES `employe` (`id_employe`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='RG3 : un employé possède au plus un compte applicatif';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `compte_utilisateur`
--

LOCK TABLES `compte_utilisateur` WRITE;
/*!40000 ALTER TABLE `compte_utilisateur` DISABLE KEYS */;
INSERT INTO `compte_utilisateur` VALUES (1,'r.hounkpatin','a31f42c2bd76523555aac7645962b823584d266181462acb807abe9eed37fd71','f4302e387a71a2a0fcf84936a071448d','DIRECTEUR',1,0,NULL,1),(2,'m.agbossou','79bc2902d502898d9da664f7a50c860d412fc9c7e55d4d0ba3ae3b6be01e836e','9600ecac2e6709f5bc472ad83479c14b','COMMERCIAL',1,0,NULL,2),(3,'f.dossou','c28fed6f163e4e9693a8d89e63544d29474f02fa2496c0642e874b2e44837758','8ce33e90ba204e350f96bb0601d3aa32','COMMERCIAL',1,0,'2026-12-04 17:56:46',3),(4,'n.soglo','73da089f5c592deb4de063b455118a80f7e0d7b7ce964e64832e5a3cb1829b70','5a201033a6d9480b0de10b6ed5ec2840','COMMERCIAL',1,0,NULL,4),(5,'s.adjovi','33652dba46d57a5383c06539db5ab72829bb9594d9bbcdab0b909181b41c090a','68d9ba2c90a6ba73535cf11abbf7be84','ACHETEUR',1,0,NULL,5),(6,'e.kpossou','1c5756d6bf5b9dea35a076b33f428a3751c2b4d2585f7f5230ddd1312bc55858','045d0dd1e48150d19e4e3160d822cb9e','MAGASINIER',1,0,NULL,6),(7,'c.tossou','8f6a1613bc8ff26c29d1befc66755c81b3961a509083c06d25c97778991bcfe7','6b93b86af7aa48af485a4537397a3867','COMPTABLE',1,0,NULL,7),(8,'a.gbaguidi','bd415633c8f2ddd3864e6f977a4e883e431e290617853cdb7ec0ed0d55a469f3','7669938c126efaba9f3b3baf6365e929','RH',1,0,NULL,8),(9,'l.zinsou','f7ea0859a400ac77af127a53aa189b9167787841d942b02079f210a3c7fc4317','e998fbaf76a777d663b00d43e28f87f7','ADMINISTRATEUR',1,0,NULL,9);
/*!40000 ALTER TABLE `compte_utilisateur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employe`
--

DROP TABLE IF EXISTS `employe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employe` (
  `id_employe` int unsigned NOT NULL AUTO_INCREMENT,
  `matricule` varchar(12) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prenoms` varchar(80) NOT NULL,
  `adresse` varchar(120) NOT NULL,
  `telephone` varchar(20) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `fonction` varchar(60) NOT NULL,
  `date_embauche` date NOT NULL,
  `actif` tinyint(1) NOT NULL DEFAULT '1',
  `id_service` smallint unsigned NOT NULL,
  PRIMARY KEY (`id_employe`),
  UNIQUE KEY `uq_employe_matricule` (`matricule`),
  UNIQUE KEY `uq_employe_telephone` (`telephone`),
  KEY `fk_employe_service` (`id_service`),
  CONSTRAINT `fk_employe_service` FOREIGN KEY (`id_service`) REFERENCES `service` (`id_service`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='RG2 : un employé appartient à un et un seul service';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employe`
--

LOCK TABLES `employe` WRITE;
/*!40000 ALTER TABLE `employe` DISABLE KEYS */;
INSERT INTO `employe` VALUES (1,'AB-001','HOUNKPATIN','Romuald Sèna','Cotonou, Haie Vive','+229 0197000101','dg@africabusiness.bj','Directeur général','2018-03-01',1,1),(2,'AB-002','AGBOSSOU','Mireille Ayaba','Cotonou, Fidjrossè','+229 0197000102','m.agbossou@africabusiness.bj','Responsable commerciale','2019-01-15',1,2),(3,'AB-003','DOSSOU-YOVO','Fabrice Koffi','Abomey-Calavi, Godomey','+229 0197000103','f.dossou@africabusiness.bj','Commercial','2021-06-01',1,2),(4,'AB-004','SOGLO','Nadège Houéfa','Cotonou, Akpakpa','+229 0197000104','n.soglo@africabusiness.bj','Commerciale','2022-09-12',1,2),(5,'AB-005','ADJOVI','Serge Mahougnon','Porto-Novo, Ouando','+229 0197000105','s.adjovi@africabusiness.bj','Responsable des achats','2019-05-20',1,3),(6,'AB-006','KPOSSOU','Éric Dossa','Cotonou, Agla','+229 0197000106','e.kpossou@africabusiness.bj','Magasinier','2020-02-03',1,4),(7,'AB-007','TOSSOU','Clarisse Afiavi','Cotonou, Cadjèhoun','+229 0197000107','c.tossou@africabusiness.bj','Comptable','2019-11-04',1,5),(8,'AB-008','GBAGUIDI','Aurore Sika','Abomey-Calavi, Zogbadjè','+229 0197000108','a.gbaguidi@africabusiness.bj','Responsable RH','2020-07-01',1,6),(9,'AB-009','ZINSOU','Landry Codjo','Cotonou, Gbégamey','+229 0197000109','l.zinsou@africabusiness.bj','Administrateur système et BD','2023-01-09',1,1);
/*!40000 ALTER TABLE `employe` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `facture`
--

DROP TABLE IF EXISTS `facture`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `facture` (
  `id_facture` int unsigned NOT NULL AUTO_INCREMENT,
  `numero` varchar(20) NOT NULL,
  `date_facture` datetime NOT NULL,
  `date_echeance` date NOT NULL,
  `montant_ht` decimal(14,2) NOT NULL,
  `taux_tva` decimal(5,2) NOT NULL DEFAULT '18.00',
  `montant_tva` decimal(14,2) NOT NULL,
  `montant_ttc` decimal(14,2) NOT NULL,
  `statut` enum('IMPAYEE','PARTIELLEMENT_PAYEE','PAYEE','ANNULEE') NOT NULL DEFAULT 'IMPAYEE',
  `id_vente` int unsigned NOT NULL,
  PRIMARY KEY (`id_facture`),
  UNIQUE KEY `uq_facture_numero` (`numero`),
  UNIQUE KEY `uq_facture_vente` (`id_vente`),
  KEY `ix_facture_statut` (`statut`),
  CONSTRAINT `fk_facture_vente` FOREIGN KEY (`id_vente`) REFERENCES `vente` (`id_vente`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `ck_facture_montants` CHECK ((`montant_ttc` = (`montant_ht` + `montant_tva`)))
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='RG8 : une vente validée donne lieu à une et une seule facture';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `facture`
--

LOCK TABLES `facture` WRITE;
/*!40000 ALTER TABLE `facture` DISABLE KEYS */;
INSERT INTO `facture` VALUES (1,'FAC-2026-00001','2026-09-03 15:12:00','2026-10-03',73000.00,18.00,13140.00,86140.00,'PAYEE',1),(2,'FAC-2026-00002','2026-09-05 09:55:00','2026-10-05',26600.00,18.00,4788.00,31388.00,'PAYEE',2),(3,'FAC-2026-00003','2026-09-09 15:55:00','2026-10-09',506000.00,18.00,91080.00,597080.00,'PAYEE',3),(4,'FAC-2026-00004','2026-09-10 15:55:00','2026-10-10',316000.00,18.00,56880.00,372880.00,'PAYEE',4),(5,'FAC-2026-00005','2026-09-11 16:20:00','2026-10-11',71000.00,18.00,12780.00,83780.00,'PARTIELLEMENT_PAYEE',5),(6,'FAC-2026-00006','2026-09-13 16:34:00','2026-10-13',880650.00,18.00,158517.00,1039167.00,'PAYEE',6),(7,'FAC-2026-00007','2026-09-14 12:41:00','2026-10-14',98000.00,18.00,17640.00,115640.00,'PAYEE',7),(8,'FAC-2026-00008','2026-09-21 16:55:00','2026-10-21',54000.00,18.00,9720.00,63720.00,'IMPAYEE',8),(9,'FAC-2026-00009','2026-09-24 15:34:00','2026-10-24',726000.00,18.00,130680.00,856680.00,'PARTIELLEMENT_PAYEE',9),(10,'FAC-2026-00010','2026-10-04 14:12:00','2026-11-03',53200.00,18.00,9576.00,62776.00,'PAYEE',10),(11,'FAC-2026-00011','2026-10-07 08:05:00','2026-11-06',300000.00,18.00,54000.00,354000.00,'PARTIELLEMENT_PAYEE',11),(12,'FAC-2026-00012','2026-10-07 12:20:00','2026-11-06',134000.00,18.00,24120.00,158120.00,'PAYEE',12),(13,'FAC-2026-00013','2026-10-09 10:55:00','2026-11-08',303000.00,18.00,54540.00,357540.00,'PARTIELLEMENT_PAYEE',13),(14,'FAC-2026-00014','2026-10-09 11:30:00','2026-11-08',10500.00,18.00,1890.00,12390.00,'ANNULEE',14),(15,'FAC-2026-00015','2026-10-09 17:34:00','2026-11-08',36000.00,18.00,6480.00,42480.00,'PAYEE',15),(16,'FAC-2026-00016','2026-10-10 13:12:00','2026-11-09',1466800.00,18.00,264024.00,1730824.00,'PAYEE',16),(17,'FAC-2026-00017','2026-10-10 16:34:00','2026-11-09',73000.00,18.00,13140.00,86140.00,'PAYEE',17),(18,'FAC-2026-00018','2026-10-13 12:55:00','2026-11-12',548000.00,18.00,98640.00,646640.00,'PARTIELLEMENT_PAYEE',18),(19,'FAC-2026-00019','2026-10-14 15:34:00','2026-11-13',58000.00,18.00,10440.00,68440.00,'PAYEE',19),(20,'FAC-2026-00020','2026-10-14 16:34:00','2026-11-13',2043925.00,18.00,367907.00,2411832.00,'PARTIELLEMENT_PAYEE',20),(21,'FAC-2026-00021','2026-10-16 08:20:00','2026-11-15',543000.00,18.00,97740.00,640740.00,'PARTIELLEMENT_PAYEE',21),(22,'FAC-2026-00022','2026-10-16 14:41:00','2026-11-15',1567500.00,18.00,282150.00,1849650.00,'PARTIELLEMENT_PAYEE',22),(23,'FAC-2026-00023','2026-10-17 13:34:00','2026-11-16',194000.00,18.00,34920.00,228920.00,'IMPAYEE',23),(24,'FAC-2026-00024','2026-10-18 09:34:00','2026-11-17',2408725.00,18.00,433571.00,2842296.00,'PARTIELLEMENT_PAYEE',24),(25,'FAC-2026-00025','2026-10-18 15:12:00','2026-11-17',58000.00,18.00,10440.00,68440.00,'PAYEE',25),(26,'FAC-2026-00026','2026-10-18 16:20:00','2026-11-17',15000.00,18.00,2700.00,17700.00,'PAYEE',26),(27,'FAC-2026-00027','2026-10-19 14:55:00','2026-11-18',15000.00,18.00,2700.00,17700.00,'PAYEE',27),(28,'FAC-2026-00028','2026-10-21 15:05:00','2026-11-20',485000.00,18.00,87300.00,572300.00,'IMPAYEE',28),(29,'FAC-2026-00029','2026-10-22 12:34:00','2026-11-21',1527000.00,18.00,274860.00,1801860.00,'PAYEE',29),(30,'FAC-2026-00030','2026-10-23 13:05:00','2026-11-22',1192250.00,18.00,214605.00,1406855.00,'PAYEE',30),(31,'FAC-2026-00031','2026-10-24 11:55:00','2026-11-23',164000.00,18.00,29520.00,193520.00,'PAYEE',31),(32,'FAC-2026-00032','2026-10-25 14:12:00','2026-11-24',937650.00,18.00,168777.00,1106427.00,'IMPAYEE',32),(33,'FAC-2026-00033','2026-10-27 15:05:00','2026-11-26',42500.00,18.00,7650.00,50150.00,'PAYEE',33),(34,'FAC-2026-00034','2026-11-01 09:05:00','2026-12-01',111000.00,18.00,19980.00,130980.00,'PARTIELLEMENT_PAYEE',34),(35,'FAC-2026-00035','2026-11-04 15:41:00','2026-12-04',227000.00,18.00,40860.00,267860.00,'PAYEE',35),(36,'FAC-2026-00036','2026-11-05 16:05:00','2026-12-05',411000.00,18.00,73980.00,484980.00,'IMPAYEE',36),(37,'FAC-2026-00037','2026-11-08 17:12:00','2026-12-08',60000.00,18.00,10800.00,70800.00,'PAYEE',37),(38,'FAC-2026-00038','2026-11-10 11:05:00','2026-12-10',34500.00,18.00,6210.00,40710.00,'PARTIELLEMENT_PAYEE',38),(39,'FAC-2026-00039','2026-11-13 16:20:00','2026-12-13',15000.00,18.00,2700.00,17700.00,'PAYEE',39),(40,'FAC-2026-00040','2026-11-13 17:05:00','2026-12-13',1188000.00,18.00,213840.00,1401840.00,'PARTIELLEMENT_PAYEE',40),(41,'FAC-2026-00041','2026-11-14 13:12:00','2026-12-14',99000.00,18.00,17820.00,116820.00,'PARTIELLEMENT_PAYEE',41),(42,'FAC-2026-00042','2026-11-17 08:20:00','2026-12-17',21500.00,18.00,3870.00,25370.00,'PARTIELLEMENT_PAYEE',42),(43,'FAC-2026-00043','2026-11-19 15:55:00','2026-12-19',44000.00,18.00,7920.00,51920.00,'IMPAYEE',43),(44,'FAC-2026-00044','2026-11-19 17:41:00','2026-12-19',495000.00,18.00,89100.00,584100.00,'PAYEE',44),(45,'FAC-2026-00045','2026-11-20 10:41:00','2026-12-20',1403150.00,18.00,252567.00,1655717.00,'PARTIELLEMENT_PAYEE',45),(46,'FAC-2026-00046','2026-11-21 11:34:00','2026-12-21',505000.00,18.00,90900.00,595900.00,'IMPAYEE',46),(47,'FAC-2026-00047','2026-11-21 17:12:00','2026-12-21',182000.00,18.00,32760.00,214760.00,'PAYEE',47),(48,'FAC-2026-00048','2026-11-23 17:55:00','2026-12-23',839000.00,18.00,151020.00,990020.00,'PAYEE',48),(49,'FAC-2026-00049','2026-11-24 16:20:00','2026-12-24',170000.00,18.00,30600.00,200600.00,'IMPAYEE',49),(50,'FAC-2026-00050','2026-11-27 09:34:00','2026-12-27',1054500.00,18.00,189810.00,1244310.00,'PARTIELLEMENT_PAYEE',50),(51,'FAC-2026-00051','2026-11-29 10:12:00','2026-12-29',345000.00,18.00,62100.00,407100.00,'IMPAYEE',51),(52,'FAC-2026-00052','2026-12-04 10:15:00','2027-01-03',1470000.00,18.00,264600.00,1734600.00,'IMPAYEE',52);
/*!40000 ALTER TABLE `facture` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fournir`
--

DROP TABLE IF EXISTS `fournir`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fournir` (
  `id_fournisseur` int unsigned NOT NULL,
  `id_produit` int unsigned NOT NULL,
  `prix_fournisseur` decimal(12,2) NOT NULL,
  `delai_livraison_j` tinyint unsigned NOT NULL DEFAULT '7',
  PRIMARY KEY (`id_fournisseur`,`id_produit`),
  KEY `fk_fournir_produit` (`id_produit`),
  CONSTRAINT `fk_fournir_fournisseur` FOREIGN KEY (`id_fournisseur`) REFERENCES `fournisseur` (`id_fournisseur`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_fournir_produit` FOREIGN KEY (`id_produit`) REFERENCES `produit` (`id_produit`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fournir`
--

LOCK TABLES `fournir` WRITE;
/*!40000 ALTER TABLE `fournir` DISABLE KEYS */;
INSERT INTO `fournir` VALUES (1,1,395000.00,5),(1,2,560000.00,5),(1,3,420000.00,5),(1,4,115000.00,5),(1,5,2800.00,5),(1,6,6500.00,5),(1,7,5500.00,5),(1,8,78000.00,5),(1,9,14000.00,5),(1,10,9500.00,5),(1,15,38000.00,5),(1,16,42000.00,5),(1,17,48000.00,5),(1,18,3800.00,5),(1,19,32000.00,5),(1,26,265000.00,5),(2,1,379200.00,12),(2,2,537600.00,12),(2,3,403200.00,12),(2,4,110400.00,12),(2,5,2700.00,12),(2,6,6200.00,12),(2,7,5300.00,12),(2,8,74900.00,12),(2,9,13400.00,12),(2,10,9100.00,12),(2,26,254400.00,12),(3,11,82000.00,15),(3,12,118000.00,15),(3,13,26000.00,15),(3,14,14500.00,15),(3,22,2700.00,15),(3,23,9000.00,15),(4,22,2600.00,3),(4,23,8800.00,3),(5,20,68000.00,10),(5,21,6000.00,10),(6,24,72000.00,7),(6,25,115000.00,7);
/*!40000 ALTER TABLE `fournir` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fournisseur`
--

DROP TABLE IF EXISTS `fournisseur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fournisseur` (
  `id_fournisseur` int unsigned NOT NULL AUTO_INCREMENT,
  `raison_sociale` varchar(100) NOT NULL,
  `contact` varchar(80) NOT NULL,
  `telephone` varchar(20) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `adresse` varchar(120) NOT NULL,
  `pays` varchar(40) NOT NULL DEFAULT 'Bénin',
  PRIMARY KEY (`id_fournisseur`),
  UNIQUE KEY `uq_fournisseur_raison` (`raison_sociale`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fournisseur`
--

LOCK TABLES `fournisseur` WRITE;
/*!40000 ALTER TABLE `fournisseur` DISABLE KEYS */;
INSERT INTO `fournisseur` VALUES (1,'Bénin Informatique Distribution','M. Christian AKPO','+229 0162200001','commandes@bid.bj','Cotonou, Zone industrielle','Bénin'),(2,'Lagos Tech Wholesale Ltd','Mrs Funmi ADEYEMI','+234 8030000002','sales@lagostechws.ng','Lagos, Ikeja Computer Village','Nigeria'),(3,'Office Pro Afrique de l\'Ouest','Mme Awa DIALLO','+221 770000003','contact@officepro-ao.sn','Dakar, Plateau','Sénégal'),(4,'Papeterie Centrale du Golfe','M. Pascal HOUNGBO','+229 0162200004','ventes@papeteriegolfe.bj','Cotonou, Missèbo','Bénin'),(5,'ÉnergieSûre Togo','M. Kodjo AMEGAH','+228 90000005','info@energiesure.tg','Lomé, Bè','Togo'),(6,'Mobilier Moderne SARL','Mme Edwige ALLADAYE','+229 0162200006','mobiliermoderne@mail.bj','Porto-Novo, Tokpota','Bénin');
/*!40000 ALTER TABLE `fournisseur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `journal_audit`
--

DROP TABLE IF EXISTS `journal_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `journal_audit` (
  `id_journal` bigint unsigned NOT NULL AUTO_INCREMENT,
  `date_action` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `utilisateur` varchar(80) NOT NULL,
  `action` enum('INSERT','UPDATE','DELETE') NOT NULL,
  `table_cible` varchar(40) NOT NULL,
  `id_cible` varchar(40) NOT NULL,
  `detail` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_journal`)
) ENGINE=InnoDB AUTO_INCREMENT=112 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Qui a fait quoi, quand (sécurité et non-répudiation)';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `journal_audit`
--

LOCK TABLES `journal_audit` WRITE;
/*!40000 ALTER TABLE `journal_audit` DISABLE KEYS */;
INSERT INTO `journal_audit` VALUES (1,'2026-12-04 17:56:40.221','root@localhost','UPDATE','vente','1','VTE-2026-00001 : EN_COURS -> VALIDEE'),(2,'2026-12-04 17:56:40.289','root@localhost','UPDATE','vente','2','VTE-2026-00002 : EN_COURS -> VALIDEE'),(3,'2026-12-04 17:56:40.312','root@localhost','INSERT','paiement','1','15700.00 FCFA sur facture 2 (VIREMENT)'),(4,'2026-12-04 17:56:40.402','root@localhost','UPDATE','vente','3','VTE-2026-00003 : EN_COURS -> VALIDEE'),(5,'2026-12-04 17:56:40.499','root@localhost','UPDATE','vente','4','VTE-2026-00004 : EN_COURS -> VALIDEE'),(6,'2026-12-04 17:56:40.521','root@localhost','INSERT','paiement','2','186400.00 FCFA sur facture 4 (MOBILE_MONEY)'),(7,'2026-12-04 17:56:40.596','root@localhost','UPDATE','vente','5','VTE-2026-00005 : EN_COURS -> VALIDEE'),(8,'2026-12-04 17:56:40.639','root@localhost','INSERT','paiement','3','43100.00 FCFA sur facture 1 (MOBILE_MONEY)'),(9,'2026-12-04 17:56:40.657','root@localhost','INSERT','paiement','4','33500.00 FCFA sur facture 5 (CARTE)'),(10,'2026-12-04 17:56:40.674','root@localhost','INSERT','paiement','5','298500.00 FCFA sur facture 3 (MOBILE_MONEY)'),(11,'2026-12-04 17:56:40.780','root@localhost','UPDATE','vente','6','VTE-2026-00006 : EN_COURS -> VALIDEE'),(12,'2026-12-04 17:56:40.837','root@localhost','UPDATE','vente','7','VTE-2026-00007 : EN_COURS -> VALIDEE'),(13,'2026-12-04 17:56:40.856','root@localhost','INSERT','paiement','6','57800.00 FCFA sur facture 7 (VIREMENT)'),(14,'2026-12-04 17:56:40.873','root@localhost','INSERT','paiement','7','43040.00 FCFA sur facture 1 (VIREMENT)'),(15,'2026-12-04 17:56:41.014','root@localhost','UPDATE','commande_fournisseur','1','CMD-2026-00001 : BROUILLON -> APPROUVEE (4 710 000 FCFA, H6)'),(16,'2026-12-04 17:56:41.073','root@localhost','INSERT','paiement','8','186480.00 FCFA sur facture 4 (CHEQUE)'),(17,'2026-12-04 17:56:41.096','root@localhost','INSERT','paiement','9','298580.00 FCFA sur facture 3 (MOBILE_MONEY)'),(18,'2026-12-04 17:56:41.115','root@localhost','INSERT','paiement','10','15688.00 FCFA sur facture 2 (MOBILE_MONEY)'),(19,'2026-12-04 17:56:41.232','root@localhost','INSERT','paiement','11','57840.00 FCFA sur facture 7 (ESPECES)'),(20,'2026-12-04 17:56:41.297','root@localhost','UPDATE','vente','8','VTE-2026-00008 : EN_COURS -> VALIDEE'),(21,'2026-12-04 17:56:41.390','root@localhost','UPDATE','vente','9','VTE-2026-00009 : EN_COURS -> VALIDEE'),(22,'2026-12-04 17:56:41.408','root@localhost','INSERT','paiement','12','257000.00 FCFA sur facture 9 (MOBILE_MONEY)'),(23,'2026-12-04 17:56:41.424','root@localhost','INSERT','paiement','13','1039167.00 FCFA sur facture 6 (MOBILE_MONEY)'),(24,'2026-12-04 17:56:41.559','root@localhost','UPDATE','vente','10','VTE-2026-00010 : EN_COURS -> VALIDEE'),(25,'2026-12-04 17:56:41.576','root@localhost','INSERT','paiement','14','31400.00 FCFA sur facture 10 (VIREMENT)'),(26,'2026-12-04 17:56:41.647','root@localhost','UPDATE','vente','11','VTE-2026-00011 : EN_COURS -> VALIDEE'),(27,'2026-12-04 17:56:41.670','root@localhost','INSERT','paiement','15','177000.00 FCFA sur facture 11 (MOBILE_MONEY)'),(28,'2026-12-04 17:56:41.743','root@localhost','UPDATE','vente','12','VTE-2026-00012 : EN_COURS -> VALIDEE'),(29,'2026-12-04 17:56:41.761','root@localhost','INSERT','paiement','16','158120.00 FCFA sur facture 12 (CHEQUE)'),(30,'2026-12-04 17:56:41.848','root@localhost','UPDATE','vente','13','VTE-2026-00013 : EN_COURS -> VALIDEE'),(31,'2026-12-04 17:56:41.915','root@localhost','UPDATE','vente','14','VTE-2026-00014 : EN_COURS -> VALIDEE'),(32,'2026-12-04 17:56:41.954','root@localhost','UPDATE','vente','14','VTE-2026-00014 : VALIDEE -> ANNULEE'),(33,'2026-12-04 17:56:42.031','root@localhost','UPDATE','vente','15','VTE-2026-00015 : EN_COURS -> VALIDEE'),(34,'2026-12-04 17:56:42.123','root@localhost','UPDATE','vente','16','VTE-2026-00016 : EN_COURS -> VALIDEE'),(35,'2026-12-04 17:56:42.220','root@localhost','UPDATE','vente','17','VTE-2026-00017 : EN_COURS -> VALIDEE'),(36,'2026-12-04 17:56:42.240','root@localhost','INSERT','paiement','17','31376.00 FCFA sur facture 10 (ESPECES)'),(37,'2026-12-04 17:56:42.256','root@localhost','INSERT','paiement','18','86140.00 FCFA sur facture 17 (VIREMENT)'),(38,'2026-12-04 17:56:42.271','root@localhost','INSERT','paiement','19','107300.00 FCFA sur facture 13 (ESPECES)'),(39,'2026-12-04 17:56:42.364','root@localhost','UPDATE','vente','18','VTE-2026-00018 : EN_COURS -> VALIDEE'),(40,'2026-12-04 17:56:42.383','root@localhost','INSERT','paiement','20','1730824.00 FCFA sur facture 16 (ESPECES)'),(41,'2026-12-04 17:56:42.403','root@localhost','INSERT','paiement','21','258700.00 FCFA sur facture 18 (CHEQUE)'),(42,'2026-12-04 17:56:42.418','root@localhost','INSERT','paiement','22','21200.00 FCFA sur facture 15 (CARTE)'),(43,'2026-12-04 17:56:42.543','root@localhost','UPDATE','vente','19','VTE-2026-00019 : EN_COURS -> VALIDEE'),(44,'2026-12-04 17:56:42.634','root@localhost','UPDATE','vente','20','VTE-2026-00020 : EN_COURS -> VALIDEE'),(45,'2026-12-04 17:56:42.654','root@localhost','INSERT','paiement','23','68440.00 FCFA sur facture 19 (ESPECES)'),(46,'2026-12-04 17:56:42.671','root@localhost','INSERT','paiement','24','723500.00 FCFA sur facture 20 (MOBILE_MONEY)'),(47,'2026-12-04 17:56:42.748','root@localhost','UPDATE','vente','21','VTE-2026-00021 : EN_COURS -> VALIDEE'),(48,'2026-12-04 17:56:42.767','root@localhost','INSERT','paiement','25','256300.00 FCFA sur facture 21 (CHEQUE)'),(49,'2026-12-04 17:56:42.847','root@localhost','UPDATE','vente','22','VTE-2026-00022 : EN_COURS -> VALIDEE'),(50,'2026-12-04 17:56:42.867','root@localhost','INSERT','paiement','26','739900.00 FCFA sur facture 22 (VIREMENT)'),(51,'2026-12-04 17:56:42.932','root@localhost','UPDATE','vente','23','VTE-2026-00023 : EN_COURS -> VALIDEE'),(52,'2026-12-04 17:56:43.010','root@localhost','UPDATE','vente','24','VTE-2026-00024 : EN_COURS -> VALIDEE'),(53,'2026-12-04 17:56:43.058','root@localhost','UPDATE','vente','25','VTE-2026-00025 : EN_COURS -> VALIDEE'),(54,'2026-12-04 17:56:43.099','root@localhost','UPDATE','vente','26','VTE-2026-00026 : EN_COURS -> VALIDEE'),(55,'2026-12-04 17:56:43.113','root@localhost','INSERT','paiement','27','21280.00 FCFA sur facture 15 (CHEQUE)'),(56,'2026-12-04 17:56:43.159','root@localhost','UPDATE','vente','27','VTE-2026-00027 : EN_COURS -> VALIDEE'),(57,'2026-12-04 17:56:43.171','root@localhost','INSERT','paiement','28','8800.00 FCFA sur facture 27 (MOBILE_MONEY)'),(58,'2026-12-04 17:56:43.231','root@localhost','UPDATE','commande_fournisseur','3','CMD-2026-00003 : BROUILLON -> APPROUVEE (5 769 600 FCFA, H6)'),(59,'2026-12-04 17:56:43.280','root@localhost','UPDATE','vente','28','VTE-2026-00028 : EN_COURS -> VALIDEE'),(60,'2026-12-04 17:56:43.294','root@localhost','INSERT','paiement','29','8800.00 FCFA sur facture 26 (CHEQUE)'),(61,'2026-12-04 17:56:43.363','root@localhost','UPDATE','vente','29','VTE-2026-00029 : EN_COURS -> VALIDEE'),(62,'2026-12-04 17:56:43.447','root@localhost','UPDATE','vente','30','VTE-2026-00030 : EN_COURS -> VALIDEE'),(63,'2026-12-04 17:56:43.461','root@localhost','INSERT','paiement','30','703400.00 FCFA sur facture 30 (CHEQUE)'),(64,'2026-12-04 17:56:43.474','root@localhost','INSERT','paiement','31','8900.00 FCFA sur facture 27 (CHEQUE)'),(65,'2026-12-04 17:56:43.540','root@localhost','UPDATE','vente','31','VTE-2026-00031 : EN_COURS -> VALIDEE'),(66,'2026-12-04 17:56:43.555','root@localhost','INSERT','paiement','32','96800.00 FCFA sur facture 31 (MOBILE_MONEY)'),(67,'2026-12-04 17:56:43.613','root@localhost','UPDATE','vente','32','VTE-2026-00032 : EN_COURS -> VALIDEE'),(68,'2026-12-04 17:56:43.690','root@localhost','UPDATE','vente','33','VTE-2026-00033 : EN_COURS -> VALIDEE'),(69,'2026-12-04 17:56:43.706','root@localhost','INSERT','paiement','33','34200.00 FCFA sur facture 25 (VIREMENT)'),(70,'2026-12-04 17:56:43.722','root@localhost','INSERT','paiement','34','1421100.00 FCFA sur facture 24 (VIREMENT)'),(71,'2026-12-04 17:56:43.736','root@localhost','INSERT','paiement','35','50150.00 FCFA sur facture 33 (CHEQUE)'),(72,'2026-12-04 17:56:43.750','root@localhost','INSERT','paiement','36','8900.00 FCFA sur facture 26 (CARTE)'),(73,'2026-12-04 17:56:43.810','root@localhost','UPDATE','vente','34','VTE-2026-00034 : EN_COURS -> VALIDEE'),(74,'2026-12-04 17:56:43.827','root@localhost','INSERT','paiement','37','39300.00 FCFA sur facture 34 (CARTE)'),(75,'2026-12-04 17:56:43.875','root@localhost','INSERT','paiement','38','703455.00 FCFA sur facture 30 (MOBILE_MONEY)'),(76,'2026-12-04 17:56:43.888','root@localhost','INSERT','paiement','39','34240.00 FCFA sur facture 25 (MOBILE_MONEY)'),(77,'2026-12-04 17:56:43.899','root@localhost','INSERT','paiement','40','1801860.00 FCFA sur facture 29 (MOBILE_MONEY)'),(78,'2026-12-04 17:56:43.982','root@localhost','UPDATE','vente','35','VTE-2026-00035 : EN_COURS -> VALIDEE'),(79,'2026-12-04 17:56:43.996','root@localhost','INSERT','paiement','41','267860.00 FCFA sur facture 35 (CHEQUE)'),(80,'2026-12-04 17:56:44.087','root@localhost','UPDATE','vente','36','VTE-2026-00036 : EN_COURS -> VALIDEE'),(81,'2026-12-04 17:56:44.100','root@localhost','INSERT','paiement','42','96720.00 FCFA sur facture 31 (CARTE)'),(82,'2026-12-04 17:56:44.164','root@localhost','UPDATE','vente','37','VTE-2026-00037 : EN_COURS -> VALIDEE'),(83,'2026-12-04 17:56:44.233','root@localhost','UPDATE','vente','38','VTE-2026-00038 : EN_COURS -> VALIDEE'),(84,'2026-12-04 17:56:44.252','root@localhost','INSERT','paiement','43','70800.00 FCFA sur facture 37 (CARTE)'),(85,'2026-12-04 17:56:44.264','root@localhost','INSERT','paiement','44','12200.00 FCFA sur facture 38 (VIREMENT)'),(86,'2026-12-04 17:56:44.312','root@localhost','UPDATE','vente','39','VTE-2026-00039 : EN_COURS -> VALIDEE'),(87,'2026-12-04 17:56:44.393','root@localhost','UPDATE','vente','40','VTE-2026-00040 : EN_COURS -> VALIDEE'),(88,'2026-12-04 17:56:44.443','root@localhost','UPDATE','vente','41','VTE-2026-00041 : EN_COURS -> VALIDEE'),(89,'2026-12-04 17:56:44.503','root@localhost','UPDATE','vente','42','VTE-2026-00042 : EN_COURS -> VALIDEE'),(90,'2026-12-04 17:56:44.518','root@localhost','INSERT','paiement','45','10100.00 FCFA sur facture 42 (CHEQUE)'),(91,'2026-12-04 17:56:44.531','root@localhost','INSERT','paiement','46','35000.00 FCFA sur facture 41 (MOBILE_MONEY)'),(92,'2026-12-04 17:56:44.612','root@localhost','UPDATE','vente','43','VTE-2026-00043 : EN_COURS -> VALIDEE'),(93,'2026-12-04 17:56:44.681','root@localhost','UPDATE','vente','44','VTE-2026-00044 : EN_COURS -> VALIDEE'),(94,'2026-12-04 17:56:44.746','root@localhost','UPDATE','vente','45','VTE-2026-00045 : EN_COURS -> VALIDEE'),(95,'2026-12-04 17:56:44.806','root@localhost','UPDATE','vente','46','VTE-2026-00046 : EN_COURS -> VALIDEE'),(96,'2026-12-04 17:56:44.876','root@localhost','UPDATE','vente','47','VTE-2026-00047 : EN_COURS -> VALIDEE'),(97,'2026-12-04 17:56:44.936','root@localhost','UPDATE','vente','48','VTE-2026-00048 : EN_COURS -> VALIDEE'),(98,'2026-12-04 17:56:44.951','root@localhost','INSERT','paiement','47','495000.00 FCFA sur facture 48 (ESPECES)'),(99,'2026-12-04 17:56:45.018','root@localhost','UPDATE','vente','49','VTE-2026-00049 : EN_COURS -> VALIDEE'),(100,'2026-12-04 17:56:45.093','root@localhost','INSERT','paiement','48','17700.00 FCFA sur facture 39 (MOBILE_MONEY)'),(101,'2026-12-04 17:56:45.163','root@localhost','UPDATE','commande_fournisseur','5','CMD-2026-00005 : BROUILLON -> APPROUVEE (4 332 000 FCFA, H6)'),(102,'2026-12-04 17:56:45.257','root@localhost','UPDATE','vente','50','VTE-2026-00050 : EN_COURS -> VALIDEE'),(103,'2026-12-04 17:56:45.272','root@localhost','INSERT','paiement','49','497700.00 FCFA sur facture 50 (VIREMENT)'),(104,'2026-12-04 17:56:45.284','root@localhost','INSERT','paiement','50','420600.00 FCFA sur facture 40 (VIREMENT)'),(105,'2026-12-04 17:56:45.298','root@localhost','INSERT','paiement','51','214760.00 FCFA sur facture 47 (ESPECES)'),(106,'2026-12-04 17:56:45.394','root@localhost','UPDATE','vente','51','VTE-2026-00051 : EN_COURS -> VALIDEE'),(107,'2026-12-04 17:56:45.409','root@localhost','INSERT','paiement','52','662300.00 FCFA sur facture 45 (ESPECES)'),(108,'2026-12-04 17:56:45.480','root@localhost','INSERT','paiement','53','584100.00 FCFA sur facture 44 (MOBILE_MONEY)'),(109,'2026-12-04 17:56:45.493','root@localhost','INSERT','paiement','54','495020.00 FCFA sur facture 48 (CARTE)'),(110,'2026-12-04 17:56:46.139','root@localhost','UPDATE','vente','52','VTE-2026-00052 : EN_COURS -> VALIDEE'),(111,'2026-12-04 17:57:27.077','dg_hounkpatin@localhost','UPDATE','commande_fournisseur','7','CMD-2026-00007 : BROUILLON -> APPROUVEE (3 950 000 FCFA, H6)');
/*!40000 ALTER TABLE `journal_audit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ligne_commande`
--

DROP TABLE IF EXISTS `ligne_commande`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ligne_commande` (
  `id_commande` int unsigned NOT NULL,
  `id_produit` int unsigned NOT NULL,
  `quantite_commandee` int unsigned NOT NULL,
  `quantite_recue` int unsigned NOT NULL DEFAULT '0',
  `prix_unitaire` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id_commande`,`id_produit`),
  KEY `fk_lc_produit` (`id_produit`),
  CONSTRAINT `fk_lc_commande` FOREIGN KEY (`id_commande`) REFERENCES `commande_fournisseur` (`id_commande`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_lc_produit` FOREIGN KEY (`id_produit`) REFERENCES `produit` (`id_produit`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `ck_ligne_commande_qte` CHECK (((`quantite_commandee` > 0) and (`quantite_recue` <= `quantite_commandee`)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Composition : une ligne n''existe pas sans sa commande';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ligne_commande`
--

LOCK TABLES `ligne_commande` WRITE;
/*!40000 ALTER TABLE `ligne_commande` DISABLE KEYS */;
INSERT INTO `ligne_commande` VALUES (1,1,10,10,395000.00),(1,5,50,50,2800.00),(1,8,6,6,78000.00),(1,18,40,40,3800.00),(2,13,15,15,26000.00),(2,14,15,15,14500.00),(2,22,100,100,2700.00),(3,2,5,5,537600.00),(3,3,6,3,403200.00),(3,4,6,0,110400.00),(4,20,6,0,68000.00),(4,21,20,0,6000.00),(5,1,10,10,395000.00),(5,16,3,3,42000.00),(5,19,8,8,32000.00),(6,24,4,0,72000.00),(6,25,2,0,115000.00);
/*!40000 ALTER TABLE `ligne_commande` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ligne_vente`
--

DROP TABLE IF EXISTS `ligne_vente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ligne_vente` (
  `id_vente` int unsigned NOT NULL,
  `id_produit` int unsigned NOT NULL,
  `quantite` int unsigned NOT NULL,
  `prix_unitaire` decimal(12,2) NOT NULL COMMENT 'Prix figé au moment de la vente',
  `taux_remise` decimal(5,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id_vente`,`id_produit`),
  KEY `fk_lv_produit` (`id_produit`),
  CONSTRAINT `fk_lv_produit` FOREIGN KEY (`id_produit`) REFERENCES `produit` (`id_produit`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_lv_vente` FOREIGN KEY (`id_vente`) REFERENCES `vente` (`id_vente`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ck_ligne_vente` CHECK (((`quantite` > 0) and (`taux_remise` between 0 and 30)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='RG7 : une vente concerne un ou plusieurs produits';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ligne_vente`
--

LOCK TABLES `ligne_vente` WRITE;
/*!40000 ALTER TABLE `ligne_vente` DISABLE KEYS */;
INSERT INTO `ligne_vente` VALUES (1,10,1,15000.00,0.00),(1,18,2,6500.00,0.00),(1,19,1,45000.00,0.00),(2,22,7,3800.00,0.00),(3,1,1,485000.00,0.00),(3,14,1,21000.00,0.00),(4,5,6,5000.00,0.00),(4,19,2,45000.00,0.00),(4,24,2,98000.00,0.00),(5,7,3,9000.00,0.00),(5,9,2,22000.00,0.00),(6,3,1,520000.00,5.00),(6,8,3,99000.00,5.00),(6,13,2,36000.00,5.00),(6,22,10,3800.00,5.00),(7,24,1,98000.00,0.00),(8,7,6,9000.00,0.00),(9,2,1,690000.00,0.00),(9,6,2,10500.00,0.00),(9,10,1,15000.00,0.00),(10,22,14,3800.00,0.00),(11,15,2,52000.00,0.00),(11,24,2,98000.00,0.00),(12,9,2,22000.00,0.00),(12,19,2,45000.00,0.00),(13,5,2,5000.00,0.00),(13,12,1,149000.00,0.00),(13,13,4,36000.00,0.00),(14,6,1,10500.00,0.00),(15,6,2,10500.00,0.00),(15,10,1,15000.00,0.00),(16,2,2,690000.00,5.00),(16,10,1,15000.00,5.00),(16,12,1,149000.00,5.00),(17,5,5,5000.00,0.00),(17,7,2,9000.00,0.00),(17,10,2,15000.00,0.00),(18,1,1,485000.00,0.00),(18,6,2,10500.00,0.00),(18,14,2,21000.00,0.00),(19,16,1,58000.00,0.00),(20,1,4,485000.00,5.00),(20,8,2,99000.00,5.00),(20,23,1,13500.00,5.00),(21,1,1,485000.00,0.00),(21,16,1,58000.00,0.00),(22,3,3,520000.00,5.00),(22,19,2,45000.00,5.00),(23,4,1,149000.00,0.00),(23,19,1,45000.00,0.00),(24,1,3,485000.00,5.00),(24,3,2,520000.00,5.00),(24,23,3,13500.00,5.00),(25,16,1,58000.00,0.00),(26,10,1,15000.00,0.00),(27,5,3,5000.00,0.00),(28,1,1,485000.00,0.00),(29,1,3,485000.00,0.00),(29,7,5,9000.00,0.00),(29,23,2,13500.00,0.00),(30,1,2,485000.00,5.00),(30,7,4,9000.00,5.00),(30,11,1,105000.00,5.00),(30,13,4,36000.00,5.00),(31,10,1,15000.00,0.00),(31,12,1,149000.00,0.00),(32,2,1,690000.00,5.00),(32,8,3,99000.00,5.00),(33,10,1,15000.00,0.00),(33,14,1,21000.00,0.00),(33,18,1,6500.00,0.00),(34,7,5,9000.00,0.00),(34,9,3,22000.00,0.00),(35,10,1,15000.00,0.00),(35,13,3,36000.00,0.00),(35,15,2,52000.00,0.00),(36,10,1,15000.00,0.00),(36,12,2,149000.00,0.00),(36,16,1,58000.00,0.00),(36,21,4,10000.00,0.00),(37,10,1,15000.00,0.00),(37,19,1,45000.00,0.00),(38,10,1,15000.00,0.00),(38,18,3,6500.00,0.00),(39,10,1,15000.00,0.00),(40,1,1,485000.00,0.00),(40,2,1,690000.00,0.00),(40,18,2,6500.00,0.00),(41,8,1,99000.00,0.00),(42,10,1,15000.00,0.00),(42,18,1,6500.00,0.00),(43,5,2,5000.00,0.00),(43,6,2,10500.00,0.00),(43,18,2,6500.00,0.00),(44,1,1,485000.00,0.00),(44,5,2,5000.00,0.00),(45,1,3,485000.00,5.00),(45,9,1,22000.00,5.00),(46,1,1,485000.00,0.00),(46,5,4,5000.00,0.00),(47,7,2,9000.00,0.00),(47,10,1,15000.00,0.00),(47,12,1,149000.00,0.00),(48,2,1,690000.00,0.00),(48,4,1,149000.00,0.00),(49,4,1,149000.00,0.00),(49,14,1,21000.00,0.00),(50,2,1,690000.00,5.00),(50,8,2,99000.00,5.00),(50,9,2,22000.00,5.00),(50,20,2,89000.00,5.00),(51,11,2,105000.00,0.00),(51,19,3,45000.00,0.00),(52,1,3,485000.00,0.00),(52,5,3,5000.00,0.00);
/*!40000 ALTER TABLE `ligne_vente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mouvement_stock`
--

DROP TABLE IF EXISTS `mouvement_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mouvement_stock` (
  `id_mouvement` bigint unsigned NOT NULL AUTO_INCREMENT,
  `date_mouvement` datetime NOT NULL,
  `type_mouvement` enum('ENTREE','SORTIE','AJUSTEMENT') NOT NULL,
  `quantite` int NOT NULL COMMENT 'Positive en entrée, négative en sortie',
  `stock_apres` int unsigned NOT NULL,
  `motif` varchar(120) NOT NULL,
  `id_produit` int unsigned NOT NULL,
  `id_employe` int unsigned NOT NULL,
  `id_vente` int unsigned DEFAULT NULL,
  `id_commande` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id_mouvement`),
  KEY `fk_ms_employe` (`id_employe`),
  KEY `fk_ms_vente` (`id_vente`),
  KEY `fk_ms_commande` (`id_commande`),
  KEY `ix_ms_produit_date` (`id_produit`,`date_mouvement`),
  CONSTRAINT `fk_ms_commande` FOREIGN KEY (`id_commande`) REFERENCES `commande_fournisseur` (`id_commande`),
  CONSTRAINT `fk_ms_employe` FOREIGN KEY (`id_employe`) REFERENCES `employe` (`id_employe`),
  CONSTRAINT `fk_ms_produit` FOREIGN KEY (`id_produit`) REFERENCES `produit` (`id_produit`),
  CONSTRAINT `fk_ms_vente` FOREIGN KEY (`id_vente`) REFERENCES `vente` (`id_vente`)
) ENGINE=InnoDB AUTO_INCREMENT=155 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='RG10 : toute variation de stock est tracée';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mouvement_stock`
--

LOCK TABLES `mouvement_stock` WRITE;
/*!40000 ALTER TABLE `mouvement_stock` DISABLE KEYS */;
INSERT INTO `mouvement_stock` VALUES (1,'2026-08-31 17:00:00','AJUSTEMENT',12,12,'Inventaire d\'ouverture',1,6,NULL,NULL),(2,'2026-08-31 17:00:00','AJUSTEMENT',6,6,'Inventaire d\'ouverture',2,6,NULL,NULL),(3,'2026-08-31 17:00:00','AJUSTEMENT',7,7,'Inventaire d\'ouverture',3,6,NULL,NULL),(4,'2026-08-31 17:00:00','AJUSTEMENT',8,8,'Inventaire d\'ouverture',4,6,NULL,NULL),(5,'2026-08-31 17:00:00','AJUSTEMENT',70,70,'Inventaire d\'ouverture',5,6,NULL,NULL),(6,'2026-08-31 17:00:00','AJUSTEMENT',45,45,'Inventaire d\'ouverture',6,6,NULL,NULL),(7,'2026-08-31 17:00:00','AJUSTEMENT',45,45,'Inventaire d\'ouverture',7,6,NULL,NULL),(8,'2026-08-31 17:00:00','AJUSTEMENT',10,10,'Inventaire d\'ouverture',8,6,NULL,NULL),(9,'2026-08-31 17:00:00','AJUSTEMENT',15,15,'Inventaire d\'ouverture',9,6,NULL,NULL),(10,'2026-08-31 17:00:00','AJUSTEMENT',18,18,'Inventaire d\'ouverture',10,6,NULL,NULL),(11,'2026-08-31 17:00:00','AJUSTEMENT',6,6,'Inventaire d\'ouverture',11,6,NULL,NULL),(12,'2026-08-31 17:00:00','AJUSTEMENT',6,6,'Inventaire d\'ouverture',12,6,NULL,NULL),(13,'2026-08-31 17:00:00','AJUSTEMENT',20,20,'Inventaire d\'ouverture',13,6,NULL,NULL),(14,'2026-08-31 17:00:00','AJUSTEMENT',20,20,'Inventaire d\'ouverture',14,6,NULL,NULL),(15,'2026-08-31 17:00:00','AJUSTEMENT',8,8,'Inventaire d\'ouverture',15,6,NULL,NULL),(16,'2026-08-31 17:00:00','AJUSTEMENT',4,4,'Inventaire d\'ouverture',16,6,NULL,NULL),(17,'2026-08-31 17:00:00','AJUSTEMENT',3,3,'Inventaire d\'ouverture',17,6,NULL,NULL),(18,'2026-08-31 17:00:00','AJUSTEMENT',60,60,'Inventaire d\'ouverture',18,6,NULL,NULL),(19,'2026-08-31 17:00:00','AJUSTEMENT',12,12,'Inventaire d\'ouverture',19,6,NULL,NULL),(20,'2026-08-31 17:00:00','AJUSTEMENT',8,8,'Inventaire d\'ouverture',20,6,NULL,NULL),(21,'2026-08-31 17:00:00','AJUSTEMENT',30,30,'Inventaire d\'ouverture',21,6,NULL,NULL),(22,'2026-08-31 17:00:00','AJUSTEMENT',150,150,'Inventaire d\'ouverture',22,6,NULL,NULL),(23,'2026-08-31 17:00:00','AJUSTEMENT',25,25,'Inventaire d\'ouverture',23,6,NULL,NULL),(24,'2026-08-31 17:00:00','AJUSTEMENT',5,5,'Inventaire d\'ouverture',24,6,NULL,NULL),(25,'2026-08-31 17:00:00','AJUSTEMENT',2,2,'Inventaire d\'ouverture',25,6,NULL,NULL),(26,'2026-08-31 17:00:00','AJUSTEMENT',2,2,'Inventaire d\'ouverture',26,6,NULL,NULL),(27,'2026-09-03 15:12:00','SORTIE',-1,17,'Vente',10,2,1,NULL),(28,'2026-09-03 15:12:00','SORTIE',-2,58,'Vente',18,2,1,NULL),(29,'2026-09-03 15:12:00','SORTIE',-1,11,'Vente',19,2,1,NULL),(30,'2026-09-05 09:55:00','SORTIE',-7,143,'Vente',22,2,2,NULL),(31,'2026-09-09 15:55:00','SORTIE',-1,11,'Vente',1,2,3,NULL),(32,'2026-09-09 15:55:00','SORTIE',-1,19,'Vente',14,2,3,NULL),(33,'2026-09-10 15:55:00','SORTIE',-6,64,'Vente',5,3,4,NULL),(34,'2026-09-10 15:55:00','SORTIE',-2,9,'Vente',19,3,4,NULL),(35,'2026-09-10 15:55:00','SORTIE',-2,3,'Vente',24,3,4,NULL),(36,'2026-09-11 16:20:00','SORTIE',-3,42,'Vente',7,3,5,NULL),(37,'2026-09-11 16:20:00','SORTIE',-2,13,'Vente',9,3,5,NULL),(38,'2026-09-13 16:34:00','SORTIE',-1,6,'Vente',3,3,6,NULL),(39,'2026-09-13 16:34:00','SORTIE',-3,7,'Vente',8,3,6,NULL),(40,'2026-09-13 16:34:00','SORTIE',-2,18,'Vente',13,3,6,NULL),(41,'2026-09-13 16:34:00','SORTIE',-10,133,'Vente',22,3,6,NULL),(42,'2026-09-14 12:41:00','SORTIE',-1,2,'Vente',24,3,7,NULL),(43,'2026-09-20 10:00:00','ENTREE',10,21,'Réception commande fournisseur',1,6,NULL,1),(44,'2026-09-20 10:00:00','ENTREE',50,114,'Réception commande fournisseur',5,6,NULL,1),(45,'2026-09-20 10:00:00','ENTREE',40,98,'Réception commande fournisseur',18,6,NULL,1),(46,'2026-09-20 10:00:00','ENTREE',6,13,'Réception commande fournisseur',8,6,NULL,1),(47,'2026-09-21 16:55:00','SORTIE',-6,36,'Vente',7,2,8,NULL),(48,'2026-09-24 15:34:00','SORTIE',-1,5,'Vente',2,3,9,NULL),(49,'2026-09-24 15:34:00','SORTIE',-2,43,'Vente',6,3,9,NULL),(50,'2026-09-24 15:34:00','SORTIE',-1,16,'Vente',10,3,9,NULL),(51,'2026-10-04 14:12:00','SORTIE',-14,119,'Vente',22,2,10,NULL),(52,'2026-10-07 08:05:00','SORTIE',-2,6,'Vente',15,2,11,NULL),(53,'2026-10-07 08:05:00','SORTIE',-2,0,'Vente',24,2,11,NULL),(54,'2026-10-07 12:20:00','SORTIE',-2,11,'Vente',9,2,12,NULL),(55,'2026-10-07 12:20:00','SORTIE',-2,7,'Vente',19,2,12,NULL),(56,'2026-10-09 10:55:00','SORTIE',-2,112,'Vente',5,3,13,NULL),(57,'2026-10-09 10:55:00','SORTIE',-1,5,'Vente',12,3,13,NULL),(58,'2026-10-09 10:55:00','SORTIE',-4,14,'Vente',13,3,13,NULL),(59,'2026-10-09 11:30:00','SORTIE',-1,42,'Vente',6,3,14,NULL),(60,'2026-12-04 17:56:41','ENTREE',1,43,'Annulation de vente',6,3,14,NULL),(61,'2026-10-09 17:34:00','SORTIE',-2,41,'Vente',6,4,15,NULL),(62,'2026-10-09 17:34:00','SORTIE',-1,15,'Vente',10,4,15,NULL),(63,'2026-10-10 13:12:00','SORTIE',-2,3,'Vente',2,3,16,NULL),(64,'2026-10-10 13:12:00','SORTIE',-1,14,'Vente',10,3,16,NULL),(65,'2026-10-10 13:12:00','SORTIE',-1,4,'Vente',12,3,16,NULL),(66,'2026-10-10 16:34:00','SORTIE',-5,107,'Vente',5,2,17,NULL),(67,'2026-10-10 16:34:00','SORTIE',-2,34,'Vente',7,2,17,NULL),(68,'2026-10-10 16:34:00','SORTIE',-2,12,'Vente',10,2,17,NULL),(69,'2026-10-13 12:55:00','SORTIE',-1,20,'Vente',1,3,18,NULL),(70,'2026-10-13 12:55:00','SORTIE',-2,39,'Vente',6,3,18,NULL),(71,'2026-10-13 12:55:00','SORTIE',-2,17,'Vente',14,3,18,NULL),(72,'2026-10-14 11:00:00','ENTREE',15,29,'Réception commande fournisseur',13,6,NULL,2),(73,'2026-10-14 11:00:00','ENTREE',15,32,'Réception commande fournisseur',14,6,NULL,2),(74,'2026-10-14 11:00:00','ENTREE',100,219,'Réception commande fournisseur',22,6,NULL,2),(75,'2026-10-14 15:34:00','SORTIE',-1,3,'Vente',16,2,19,NULL),(76,'2026-10-14 16:34:00','SORTIE',-4,16,'Vente',1,2,20,NULL),(77,'2026-10-14 16:34:00','SORTIE',-2,11,'Vente',8,2,20,NULL),(78,'2026-10-14 16:34:00','SORTIE',-1,24,'Vente',23,2,20,NULL),(79,'2026-10-16 08:20:00','SORTIE',-1,15,'Vente',1,3,21,NULL),(80,'2026-10-16 08:20:00','SORTIE',-1,2,'Vente',16,3,21,NULL),(81,'2026-10-16 14:41:00','SORTIE',-3,3,'Vente',3,2,22,NULL),(82,'2026-10-16 14:41:00','SORTIE',-2,5,'Vente',19,2,22,NULL),(83,'2026-10-17 13:34:00','SORTIE',-1,7,'Vente',4,2,23,NULL),(84,'2026-10-17 13:34:00','SORTIE',-1,4,'Vente',19,2,23,NULL),(85,'2026-10-18 09:34:00','SORTIE',-3,12,'Vente',1,2,24,NULL),(86,'2026-10-18 09:34:00','SORTIE',-2,1,'Vente',3,2,24,NULL),(87,'2026-10-18 09:34:00','SORTIE',-3,21,'Vente',23,2,24,NULL),(88,'2026-10-18 15:12:00','SORTIE',-1,1,'Vente',16,2,25,NULL),(89,'2026-10-18 16:20:00','SORTIE',-1,11,'Vente',10,2,26,NULL),(90,'2026-10-19 14:55:00','SORTIE',-3,104,'Vente',5,3,27,NULL),(91,'2026-10-21 15:05:00','SORTIE',-1,11,'Vente',1,3,28,NULL),(92,'2026-10-22 12:34:00','SORTIE',-3,8,'Vente',1,2,29,NULL),(93,'2026-10-22 12:34:00','SORTIE',-5,29,'Vente',7,2,29,NULL),(94,'2026-10-22 12:34:00','SORTIE',-2,19,'Vente',23,2,29,NULL),(95,'2026-10-23 13:05:00','SORTIE',-2,6,'Vente',1,2,30,NULL),(96,'2026-10-23 13:05:00','SORTIE',-4,25,'Vente',7,2,30,NULL),(97,'2026-10-23 13:05:00','SORTIE',-1,5,'Vente',11,2,30,NULL),(98,'2026-10-23 13:05:00','SORTIE',-4,25,'Vente',13,2,30,NULL),(99,'2026-10-24 11:55:00','SORTIE',-1,10,'Vente',10,4,31,NULL),(100,'2026-10-24 11:55:00','SORTIE',-1,3,'Vente',12,4,31,NULL),(101,'2026-10-25 14:12:00','SORTIE',-1,2,'Vente',2,2,32,NULL),(102,'2026-10-25 14:12:00','SORTIE',-3,8,'Vente',8,2,32,NULL),(103,'2026-10-27 15:05:00','SORTIE',-1,9,'Vente',10,3,33,NULL),(104,'2026-10-27 15:05:00','SORTIE',-1,31,'Vente',14,3,33,NULL),(105,'2026-10-27 15:05:00','SORTIE',-1,97,'Vente',18,3,33,NULL),(106,'2026-11-01 09:05:00','SORTIE',-5,20,'Vente',7,3,34,NULL),(107,'2026-11-01 09:05:00','SORTIE',-3,8,'Vente',9,3,34,NULL),(108,'2026-11-02 15:00:00','ENTREE',5,7,'Réception commande fournisseur',2,6,NULL,3),(109,'2026-11-02 15:00:00','ENTREE',3,4,'Réception commande fournisseur',3,6,NULL,3),(110,'2026-11-04 15:41:00','SORTIE',-1,8,'Vente',10,2,35,NULL),(111,'2026-11-04 15:41:00','SORTIE',-3,22,'Vente',13,2,35,NULL),(112,'2026-11-04 15:41:00','SORTIE',-2,4,'Vente',15,2,35,NULL),(113,'2026-11-05 16:05:00','SORTIE',-1,7,'Vente',10,4,36,NULL),(114,'2026-11-05 16:05:00','SORTIE',-2,1,'Vente',12,4,36,NULL),(115,'2026-11-05 16:05:00','SORTIE',-1,0,'Vente',16,4,36,NULL),(116,'2026-11-05 16:05:00','SORTIE',-4,26,'Vente',21,4,36,NULL),(117,'2026-11-08 17:12:00','SORTIE',-1,6,'Vente',10,2,37,NULL),(118,'2026-11-08 17:12:00','SORTIE',-1,3,'Vente',19,2,37,NULL),(119,'2026-11-10 11:05:00','SORTIE',-1,5,'Vente',10,3,38,NULL),(120,'2026-11-10 11:05:00','SORTIE',-3,94,'Vente',18,3,38,NULL),(121,'2026-11-13 16:20:00','SORTIE',-1,4,'Vente',10,4,39,NULL),(122,'2026-11-13 17:05:00','SORTIE',-1,5,'Vente',1,4,40,NULL),(123,'2026-11-13 17:05:00','SORTIE',-1,6,'Vente',2,4,40,NULL),(124,'2026-11-13 17:05:00','SORTIE',-2,92,'Vente',18,4,40,NULL),(125,'2026-11-14 13:12:00','SORTIE',-1,7,'Vente',8,3,41,NULL),(126,'2026-11-17 08:20:00','SORTIE',-1,3,'Vente',10,3,42,NULL),(127,'2026-11-17 08:20:00','SORTIE',-1,91,'Vente',18,3,42,NULL),(128,'2026-11-19 15:55:00','SORTIE',-2,102,'Vente',5,2,43,NULL),(129,'2026-11-19 15:55:00','SORTIE',-2,37,'Vente',6,2,43,NULL),(130,'2026-11-19 15:55:00','SORTIE',-2,89,'Vente',18,2,43,NULL),(131,'2026-11-19 17:41:00','SORTIE',-1,4,'Vente',1,2,44,NULL),(132,'2026-11-19 17:41:00','SORTIE',-2,100,'Vente',5,2,44,NULL),(133,'2026-11-20 10:41:00','SORTIE',-3,1,'Vente',1,3,45,NULL),(134,'2026-11-20 10:41:00','SORTIE',-1,7,'Vente',9,3,45,NULL),(135,'2026-11-21 11:34:00','SORTIE',-1,0,'Vente',1,2,46,NULL),(136,'2026-11-21 11:34:00','SORTIE',-4,96,'Vente',5,2,46,NULL),(137,'2026-11-21 17:12:00','SORTIE',-2,18,'Vente',7,4,47,NULL),(138,'2026-11-21 17:12:00','SORTIE',-1,2,'Vente',10,4,47,NULL),(139,'2026-11-21 17:12:00','SORTIE',-1,0,'Vente',12,4,47,NULL),(140,'2026-11-23 17:55:00','SORTIE',-1,5,'Vente',2,3,48,NULL),(141,'2026-11-23 17:55:00','SORTIE',-1,6,'Vente',4,3,48,NULL),(142,'2026-11-24 16:20:00','SORTIE',-1,5,'Vente',4,4,49,NULL),(143,'2026-11-24 16:20:00','SORTIE',-1,30,'Vente',14,4,49,NULL),(144,'2026-11-27 09:34:00','SORTIE',-1,4,'Vente',2,4,50,NULL),(145,'2026-11-27 09:34:00','SORTIE',-2,5,'Vente',8,4,50,NULL),(146,'2026-11-27 09:34:00','SORTIE',-2,5,'Vente',9,4,50,NULL),(147,'2026-11-27 09:34:00','SORTIE',-2,6,'Vente',20,4,50,NULL),(148,'2026-11-29 10:12:00','SORTIE',-2,3,'Vente',11,3,51,NULL),(149,'2026-11-29 10:12:00','SORTIE',-3,0,'Vente',19,3,51,NULL),(150,'2026-12-01 10:00:00','ENTREE',10,10,'Réception commande fournisseur',1,6,NULL,5),(151,'2026-12-01 10:00:00','ENTREE',8,8,'Réception commande fournisseur',19,6,NULL,5),(152,'2026-12-01 10:00:00','ENTREE',3,3,'Réception commande fournisseur',16,6,NULL,5),(153,'2026-12-04 10:15:00','SORTIE',-3,7,'Vente',1,3,52,NULL),(154,'2026-12-04 10:15:00','SORTIE',-3,93,'Vente',5,3,52,NULL);
/*!40000 ALTER TABLE `mouvement_stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `paiement`
--

DROP TABLE IF EXISTS `paiement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `paiement` (
  `id_paiement` int unsigned NOT NULL AUTO_INCREMENT,
  `date_paiement` datetime NOT NULL,
  `montant` decimal(14,2) NOT NULL,
  `mode_paiement` enum('ESPECES','MOBILE_MONEY','CHEQUE','VIREMENT','CARTE') NOT NULL,
  `reference` varchar(40) DEFAULT NULL COMMENT 'N° de transaction, de chèque…',
  `id_facture` int unsigned NOT NULL,
  `id_employe` int unsigned NOT NULL COMMENT 'Comptable ayant encaissé',
  PRIMARY KEY (`id_paiement`),
  KEY `fk_paiement_facture` (`id_facture`),
  KEY `fk_paiement_employe` (`id_employe`),
  KEY `ix_paiement_date` (`date_paiement`),
  CONSTRAINT `fk_paiement_employe` FOREIGN KEY (`id_employe`) REFERENCES `employe` (`id_employe`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_paiement_facture` FOREIGN KEY (`id_facture`) REFERENCES `facture` (`id_facture`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `ck_paiement_montant` CHECK ((`montant` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='RG9 : une facture peut être réglée en plusieurs paiements';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `paiement`
--

LOCK TABLES `paiement` WRITE;
/*!40000 ALTER TABLE `paiement` DISABLE KEYS */;
INSERT INTO `paiement` VALUES (1,'2026-09-05 11:55:00',15700.00,'VIREMENT','VIR-0020',2,7),(2,'2026-09-10 17:55:00',186400.00,'MOBILE_MONEY','MOB-0040',4,7),(3,'2026-09-11 18:12:00',43100.00,'MOBILE_MONEY','MOB-0010',1,7),(4,'2026-09-11 19:20:00',33500.00,'CARTE','CAR-0050',5,7),(5,'2026-09-12 18:55:00',298500.00,'MOBILE_MONEY','MOB-0030',3,7),(6,'2026-09-14 13:41:00',57800.00,'VIREMENT','VIR-0070',7,7),(7,'2026-09-14 19:12:00',43040.00,'VIREMENT','VIR-0011',1,7),(8,'2026-09-16 18:55:00',186480.00,'CHEQUE','CHE-0041',4,7),(9,'2026-09-18 18:55:00',298580.00,'MOBILE_MONEY','MOB-0031',3,7),(10,'2026-09-19 14:55:00',15688.00,'MOBILE_MONEY','MOB-0021',2,7),(11,'2026-09-20 15:41:00',57840.00,'ESPECES',NULL,7,7),(12,'2026-09-24 17:34:00',257000.00,'MOBILE_MONEY','MOB-0090',9,7),(13,'2026-09-24 19:34:00',1039167.00,'MOBILE_MONEY','MOB-0060',6,7),(14,'2026-10-04 17:12:00',31400.00,'VIREMENT','VIR-0100',10,7),(15,'2026-10-07 10:05:00',177000.00,'MOBILE_MONEY','MOB-0110',11,7),(16,'2026-10-07 14:20:00',158120.00,'CHEQUE','CHE-0120',12,7),(17,'2026-10-10 17:12:00',31376.00,'ESPECES',NULL,10,7),(18,'2026-10-10 17:34:00',86140.00,'VIREMENT','VIR-0160',17,7),(19,'2026-10-13 10:55:00',107300.00,'ESPECES',NULL,13,7),(20,'2026-10-13 13:12:00',1730824.00,'ESPECES',NULL,16,7),(21,'2026-10-13 14:55:00',258700.00,'CHEQUE','CHE-0170',18,7),(22,'2026-10-13 18:34:00',21200.00,'CARTE','CAR-0140',15,7),(23,'2026-10-14 17:34:00',68440.00,'ESPECES',NULL,19,7),(24,'2026-10-14 18:34:00',723500.00,'MOBILE_MONEY','MOB-0190',20,7),(25,'2026-10-16 10:20:00',256300.00,'CHEQUE','CHE-0200',21,7),(26,'2026-10-16 14:41:00',739900.00,'VIREMENT','VIR-0210',22,7),(27,'2026-10-18 18:34:00',21280.00,'CHEQUE','CHE-0141',15,7),(28,'2026-10-19 17:55:00',8800.00,'MOBILE_MONEY','MOB-0260',27,7),(29,'2026-10-21 18:20:00',8800.00,'CHEQUE','CHE-0250',26,7),(30,'2026-10-23 16:05:00',703400.00,'CHEQUE','CHE-0290',30,7),(31,'2026-10-23 20:55:00',8900.00,'CHEQUE','CHE-0261',27,7),(32,'2026-10-24 12:55:00',96800.00,'MOBILE_MONEY','MOB-0300',31,7),(33,'2026-10-28 17:12:00',34200.00,'VIREMENT','VIR-0240',25,7),(34,'2026-10-29 11:34:00',1421100.00,'VIREMENT','VIR-0230',24,7),(35,'2026-10-30 17:05:00',50150.00,'CHEQUE','CHE-0320',33,7),(36,'2026-10-30 21:20:00',8900.00,'CARTE','CAR-0251',26,7),(37,'2026-11-01 10:05:00',39300.00,'CARTE','CAR-0330',34,7),(38,'2026-11-02 17:05:00',703455.00,'MOBILE_MONEY','MOB-0291',30,7),(39,'2026-11-03 19:12:00',34240.00,'MOBILE_MONEY','MOB-0241',25,7),(40,'2026-11-04 15:34:00',1801860.00,'MOBILE_MONEY','MOB-0280',29,7),(41,'2026-11-04 18:41:00',267860.00,'CHEQUE','CHE-0340',35,7),(42,'2026-11-06 12:55:00',96720.00,'CARTE','CAR-0301',31,7),(43,'2026-11-10 20:12:00',70800.00,'CARTE','CAR-0360',37,7),(44,'2026-11-13 11:05:00',12200.00,'VIREMENT','VIR-0370',38,7),(45,'2026-11-17 09:20:00',10100.00,'CHEQUE','CHE-0410',42,7),(46,'2026-11-17 14:12:00',35000.00,'MOBILE_MONEY','MOB-0400',41,7),(47,'2026-11-23 20:55:00',495000.00,'ESPECES',NULL,48,7),(48,'2026-11-25 18:20:00',17700.00,'MOBILE_MONEY','MOB-0380',39,7),(49,'2026-11-27 11:34:00',497700.00,'VIREMENT','VIR-0490',50,7),(50,'2026-11-27 17:05:00',420600.00,'VIREMENT','VIR-0390',40,7),(51,'2026-11-27 18:12:00',214760.00,'ESPECES',NULL,47,7),(52,'2026-11-29 13:41:00',662300.00,'ESPECES',NULL,45,7),(53,'2026-12-01 18:41:00',584100.00,'MOBILE_MONEY','MOB-0430',44,7),(54,'2026-12-02 21:55:00',495020.00,'CARTE','CAR-0471',48,7);
/*!40000 ALTER TABLE `paiement` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_paiement_bi` BEFORE INSERT ON `paiement` FOR EACH ROW BEGIN
  DECLARE v_ttc DECIMAL(14,2);
  DECLARE v_paye DECIMAL(14,2);
  DECLARE v_statut VARCHAR(30);
  DECLARE v_msg VARCHAR(128);
  SELECT montant_ttc, statut INTO v_ttc, v_statut FROM facture WHERE id_facture = NEW.id_facture;
  IF v_statut = 'ANNULEE' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Paiement refusé : facture annulée';
  END IF;
  SELECT COALESCE(SUM(montant), 0) INTO v_paye FROM paiement WHERE id_facture = NEW.id_facture;
  IF v_paye + NEW.montant > v_ttc THEN
    SET v_msg = CONCAT('Paiement refusé : reste dû = ', v_ttc - v_paye, ' FCFA');
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_paiement_ai` AFTER INSERT ON `paiement` FOR EACH ROW BEGIN
  UPDATE facture f
     SET f.statut = IF((SELECT SUM(montant) FROM paiement WHERE id_facture = NEW.id_facture) >= f.montant_ttc,
                       'PAYEE', 'PARTIELLEMENT_PAYEE')
   WHERE f.id_facture = NEW.id_facture;
  INSERT INTO journal_audit (utilisateur, action, table_cible, id_cible, detail)
  VALUES (USER(), 'INSERT', 'paiement', NEW.id_paiement,
          CONCAT(NEW.montant, ' FCFA sur facture ', NEW.id_facture, ' (', NEW.mode_paiement, ')'));
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_paiement_bu` BEFORE UPDATE ON `paiement` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Paiement non modifiable : passer une écriture de correction';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_paiement_bd` BEFORE DELETE ON `paiement` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Paiement non supprimable : passer une écriture de correction';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `produit`
--

DROP TABLE IF EXISTS `produit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produit` (
  `id_produit` int unsigned NOT NULL AUTO_INCREMENT,
  `reference` varchar(20) NOT NULL,
  `designation` varchar(120) NOT NULL,
  `prix_achat` decimal(12,2) NOT NULL,
  `prix_vente` decimal(12,2) NOT NULL,
  `quantite_stock` int unsigned NOT NULL DEFAULT '0',
  `seuil_alerte` int unsigned NOT NULL DEFAULT '5',
  `actif` tinyint(1) NOT NULL DEFAULT '1',
  `id_categorie` smallint unsigned NOT NULL,
  PRIMARY KEY (`id_produit`),
  UNIQUE KEY `uq_produit_reference` (`reference`),
  KEY `fk_produit_categorie` (`id_categorie`),
  KEY `ix_produit_designation` (`designation`),
  CONSTRAINT `fk_produit_categorie` FOREIGN KEY (`id_categorie`) REFERENCES `categorie` (`id_categorie`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `ck_produit_prix` CHECK (((`prix_achat` > 0) and (`prix_vente` >= `prix_achat`)))
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='RG5 : stock jamais négatif (UNSIGNED) ; RG6 : prix de vente >= prix d''achat';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produit`
--

LOCK TABLES `produit` WRITE;
/*!40000 ALTER TABLE `produit` DISABLE KEYS */;
INSERT INTO `produit` VALUES (1,'ORD-PORT-01','Ordinateur portable HP ProBook 450 (Core i5, 8 Go, SSD 512 Go)',395000.00,485000.00,7,4,1,1),(2,'ORD-PORT-02','Ordinateur portable Lenovo ThinkPad E14 (Core i7, 16 Go)',560000.00,690000.00,4,3,1,1),(3,'ORD-BUR-01','Ordinateur de bureau Dell OptiPlex (Core i5) avec écran 22\"',420000.00,520000.00,4,3,1,1),(4,'ORD-TAB-01','Tablette Samsung Galaxy Tab A9 64 Go',115000.00,149000.00,5,3,1,1),(5,'PER-SOU-01','Souris optique USB Logitech B100',2800.00,5000.00,93,20,1,2),(6,'PER-SOU-02','Souris sans fil Logitech M185',6500.00,10500.00,37,15,1,2),(7,'PER-CLA-01','Clavier USB AZERTY Logitech K120',5500.00,9000.00,18,15,1,2),(8,'PER-ECR-01','Écran 24\" Full HD Samsung',78000.00,99000.00,5,4,1,2),(9,'PER-WEB-01','Webcam HD 1080p avec micro',14000.00,22000.00,5,5,1,2),(10,'PER-CAS-01','Casque micro USB pour visioconférence',9500.00,15000.00,2,5,1,2),(11,'IMP-LAS-01','Imprimante laser HP LaserJet M111w',82000.00,105000.00,3,3,1,3),(12,'IMP-MFP-01','Imprimante multifonction Epson EcoTank L3250',118000.00,149000.00,0,3,1,3),(13,'IMP-TON-01','Toner HP 150A noir',26000.00,36000.00,22,8,1,3),(14,'IMP-ENC-01','Lot 4 bouteilles d\'encre Epson 103',14500.00,21000.00,30,8,1,3),(15,'RES-ROU-01','Routeur Wi-Fi 6 TP-Link Archer AX23',38000.00,52000.00,4,3,1,4),(16,'RES-SWI-01','Switch 16 ports Gigabit',42000.00,58000.00,3,2,1,4),(17,'RES-CAB-01','Câble réseau RJ45 Cat6 (rouleau 305 m)',48000.00,65000.00,3,2,1,4),(18,'STO-CLE-01','Clé USB 64 Go SanDisk',3800.00,6500.00,89,25,1,5),(19,'STO-DD-01','Disque dur externe 1 To Seagate',32000.00,45000.00,8,5,1,5),(20,'ENE-OND-01','Onduleur 1200 VA APC',68000.00,89000.00,6,3,1,6),(21,'ENE-MUL-01','Multiprise parafoudre 6 prises',6000.00,10000.00,26,10,1,6),(22,'FOU-RAM-01','Rame de papier A4 80 g (500 feuilles)',2700.00,3800.00,219,50,1,7),(23,'FOU-CLA-01','Classeur à levier (lot de 10)',9000.00,13500.00,19,10,1,7),(24,'MOB-FAU-01','Fauteuil de bureau ergonomique',72000.00,98000.00,0,2,1,8),(25,'MOB-BUR-01','Bureau d\'angle 160 cm',115000.00,155000.00,2,1,1,8),(26,'PER-PRO-01','Vidéoprojecteur Epson EB-E01',265000.00,330000.00,2,1,1,2);
/*!40000 ALTER TABLE `produit` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_produit_au` AFTER UPDATE ON `produit` FOR EACH ROW BEGIN
  IF NEW.prix_vente <> OLD.prix_vente OR NEW.prix_achat <> OLD.prix_achat THEN
    INSERT INTO journal_audit (utilisateur, action, table_cible, id_cible, detail)
    VALUES (USER(), 'UPDATE', 'produit', NEW.id_produit,
            CONCAT('Prix achat ', OLD.prix_achat, ' -> ', NEW.prix_achat,
                   ' ; prix vente ', OLD.prix_vente, ' -> ', NEW.prix_vente));
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sequence_document`
--

DROP TABLE IF EXISTS `sequence_document`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sequence_document` (
  `code_document` char(3) NOT NULL,
  `annee` smallint NOT NULL,
  `dernier_numero` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`code_document`,`annee`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='RG11 : les factures sont numérotées sans rupture par année';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sequence_document`
--

LOCK TABLES `sequence_document` WRITE;
/*!40000 ALTER TABLE `sequence_document` DISABLE KEYS */;
INSERT INTO `sequence_document` VALUES ('CMD',2026,7),('FAC',2026,52),('VTE',2026,54);
/*!40000 ALTER TABLE `sequence_document` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service`
--

DROP TABLE IF EXISTS `service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service` (
  `id_service` smallint unsigned NOT NULL AUTO_INCREMENT,
  `code_service` varchar(10) NOT NULL,
  `libelle` varchar(60) NOT NULL,
  `responsabilites` varchar(150) NOT NULL,
  PRIMARY KEY (`id_service`),
  UNIQUE KEY `uq_service_code` (`code_service`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='RG1 : six services de l''entreprise';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service`
--

LOCK TABLES `service` WRITE;
/*!40000 ALTER TABLE `service` DISABLE KEYS */;
INSERT INTO `service` VALUES (1,'DG','Direction Générale','Supervise l\'entreprise'),(2,'COM','Commercial','Gestion des clients et des ventes'),(3,'ACH','Achats','Approvisionnement en marchandises'),(4,'MAG','Magasin','Gestion des produits et des stocks'),(5,'CPT','Comptabilité','Gestion des paiements et des recettes'),(6,'RH','Ressources humaines','Gestion des employés');
/*!40000 ALTER TABLE `service` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_catalogue_vente`
--

DROP TABLE IF EXISTS `v_catalogue_vente`;
/*!50001 DROP VIEW IF EXISTS `v_catalogue_vente`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_catalogue_vente` AS SELECT 
 1 AS `id_produit`,
 1 AS `reference`,
 1 AS `designation`,
 1 AS `categorie`,
 1 AS `prix_vente`,
 1 AS `quantite_stock`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_etat_stock`
--

DROP TABLE IF EXISTS `v_etat_stock`;
/*!50001 DROP VIEW IF EXISTS `v_etat_stock`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_etat_stock` AS SELECT 
 1 AS `id_produit`,
 1 AS `reference`,
 1 AS `designation`,
 1 AS `categorie`,
 1 AS `quantite_stock`,
 1 AS `seuil_alerte`,
 1 AS `valeur_stock_achat`,
 1 AS `alerte`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_facture_solde`
--

DROP TABLE IF EXISTS `v_facture_solde`;
/*!50001 DROP VIEW IF EXISTS `v_facture_solde`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_facture_solde` AS SELECT 
 1 AS `id_facture`,
 1 AS `numero`,
 1 AS `date_facture`,
 1 AS `date_echeance`,
 1 AS `id_vente`,
 1 AS `id_client`,
 1 AS `id_employe`,
 1 AS `montant_ttc`,
 1 AS `montant_paye`,
 1 AS `reste_du`,
 1 AS `statut`,
 1 AS `jours_retard`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_recettes_journalieres`
--

DROP TABLE IF EXISTS `v_recettes_journalieres`;
/*!50001 DROP VIEW IF EXISTS `v_recettes_journalieres`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_recettes_journalieres` AS SELECT 
 1 AS `jour`,
 1 AS `nb_paiements`,
 1 AS `recette`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_recettes_mensuelles`
--

DROP TABLE IF EXISTS `v_recettes_mensuelles`;
/*!50001 DROP VIEW IF EXISTS `v_recettes_mensuelles`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_recettes_mensuelles` AS SELECT 
 1 AS `mois`,
 1 AS `nb_paiements`,
 1 AS `recette`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_situation_financiere`
--

DROP TABLE IF EXISTS `v_situation_financiere`;
/*!50001 DROP VIEW IF EXISTS `v_situation_financiere`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_situation_financiere` AS SELECT 
 1 AS `chiffre_affaires_ht`,
 1 AS `total_facture_ttc`,
 1 AS `total_encaisse`,
 1 AS `creances_clients`,
 1 AS `marge_brute`,
 1 AS `valeur_stock`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `vente`
--

DROP TABLE IF EXISTS `vente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vente` (
  `id_vente` int unsigned NOT NULL AUTO_INCREMENT,
  `numero` varchar(20) NOT NULL,
  `date_vente` datetime NOT NULL,
  `statut` enum('EN_COURS','VALIDEE','ANNULEE') NOT NULL DEFAULT 'EN_COURS',
  `id_client` int unsigned NOT NULL,
  `id_employe` int unsigned NOT NULL COMMENT 'Commercial ayant réalisé la vente',
  PRIMARY KEY (`id_vente`),
  UNIQUE KEY `uq_vente_numero` (`numero`),
  KEY `fk_vente_client` (`id_client`),
  KEY `fk_vente_employe` (`id_employe`),
  KEY `ix_vente_date` (`date_vente`),
  KEY `ix_vente_statut_date` (`statut`,`date_vente`),
  CONSTRAINT `fk_vente_client` FOREIGN KEY (`id_client`) REFERENCES `client` (`id_client`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_vente_employe` FOREIGN KEY (`id_employe`) REFERENCES `employe` (`id_employe`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vente`
--

LOCK TABLES `vente` WRITE;
/*!40000 ALTER TABLE `vente` DISABLE KEYS */;
INSERT INTO `vente` VALUES (1,'VTE-2026-00001','2026-09-03 15:12:00','VALIDEE',12,2),(2,'VTE-2026-00002','2026-09-05 09:55:00','VALIDEE',6,2),(3,'VTE-2026-00003','2026-09-09 15:55:00','VALIDEE',8,2),(4,'VTE-2026-00004','2026-09-10 15:55:00','VALIDEE',7,3),(5,'VTE-2026-00005','2026-09-11 16:20:00','VALIDEE',6,3),(6,'VTE-2026-00006','2026-09-13 16:34:00','VALIDEE',4,3),(7,'VTE-2026-00007','2026-09-14 12:41:00','VALIDEE',5,3),(8,'VTE-2026-00008','2026-09-21 16:55:00','VALIDEE',14,2),(9,'VTE-2026-00009','2026-09-24 15:34:00','VALIDEE',8,3),(10,'VTE-2026-00010','2026-10-04 14:12:00','VALIDEE',2,2),(11,'VTE-2026-00011','2026-10-07 08:05:00','VALIDEE',7,2),(12,'VTE-2026-00012','2026-10-07 12:20:00','VALIDEE',5,2),(13,'VTE-2026-00013','2026-10-09 10:55:00','VALIDEE',1,3),(14,'VTE-2026-00014','2026-10-09 11:30:00','ANNULEE',8,3),(15,'VTE-2026-00015','2026-10-09 17:34:00','VALIDEE',11,4),(16,'VTE-2026-00016','2026-10-10 13:12:00','VALIDEE',5,3),(17,'VTE-2026-00017','2026-10-10 16:34:00','VALIDEE',1,2),(18,'VTE-2026-00018','2026-10-13 12:55:00','VALIDEE',13,3),(19,'VTE-2026-00019','2026-10-14 15:34:00','VALIDEE',5,2),(20,'VTE-2026-00020','2026-10-14 16:34:00','VALIDEE',3,2),(21,'VTE-2026-00021','2026-10-16 08:20:00','VALIDEE',3,3),(22,'VTE-2026-00022','2026-10-16 14:41:00','VALIDEE',4,2),(23,'VTE-2026-00023','2026-10-17 13:34:00','VALIDEE',9,2),(24,'VTE-2026-00024','2026-10-18 09:34:00','VALIDEE',3,2),(25,'VTE-2026-00025','2026-10-18 15:12:00','VALIDEE',7,2),(26,'VTE-2026-00026','2026-10-18 16:20:00','VALIDEE',10,2),(27,'VTE-2026-00027','2026-10-19 14:55:00','VALIDEE',6,3),(28,'VTE-2026-00028','2026-10-21 15:05:00','VALIDEE',10,3),(29,'VTE-2026-00029','2026-10-22 12:34:00','VALIDEE',14,2),(30,'VTE-2026-00030','2026-10-23 13:05:00','VALIDEE',1,2),(31,'VTE-2026-00031','2026-10-24 11:55:00','VALIDEE',9,4),(32,'VTE-2026-00032','2026-10-25 14:12:00','VALIDEE',3,2),(33,'VTE-2026-00033','2026-10-27 15:05:00','VALIDEE',15,3),(34,'VTE-2026-00034','2026-11-01 09:05:00','VALIDEE',2,3),(35,'VTE-2026-00035','2026-11-04 15:41:00','VALIDEE',1,2),(36,'VTE-2026-00036','2026-11-05 16:05:00','VALIDEE',4,4),(37,'VTE-2026-00037','2026-11-08 17:12:00','VALIDEE',8,2),(38,'VTE-2026-00038','2026-11-10 11:05:00','VALIDEE',8,3),(39,'VTE-2026-00039','2026-11-13 16:20:00','VALIDEE',14,4),(40,'VTE-2026-00040','2026-11-13 17:05:00','VALIDEE',12,4),(41,'VTE-2026-00041','2026-11-14 13:12:00','VALIDEE',7,3),(42,'VTE-2026-00042','2026-11-17 08:20:00','VALIDEE',10,3),(43,'VTE-2026-00043','2026-11-19 15:55:00','VALIDEE',12,2),(44,'VTE-2026-00044','2026-11-19 17:41:00','VALIDEE',12,2),(45,'VTE-2026-00045','2026-11-20 10:41:00','VALIDEE',4,3),(46,'VTE-2026-00046','2026-11-21 11:34:00','VALIDEE',2,2),(47,'VTE-2026-00047','2026-11-21 17:12:00','VALIDEE',14,4),(48,'VTE-2026-00048','2026-11-23 17:55:00','VALIDEE',13,3),(49,'VTE-2026-00049','2026-11-24 16:20:00','VALIDEE',10,4),(50,'VTE-2026-00050','2026-11-27 09:34:00','VALIDEE',6,4),(51,'VTE-2026-00051','2026-11-29 10:12:00','VALIDEE',2,3),(52,'VTE-2026-00052','2026-12-04 10:15:00','VALIDEE',3,3);
/*!40000 ALTER TABLE `vente` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_vente_au` AFTER UPDATE ON `vente` FOR EACH ROW BEGIN
  IF NEW.statut <> OLD.statut THEN
    INSERT INTO journal_audit (utilisateur, action, table_cible, id_cible, detail)
    VALUES (USER(), 'UPDATE', 'vente', NEW.id_vente, CONCAT(NEW.numero, ' : ', OLD.statut, ' -> ', NEW.statut));
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Dumping events for database 'africa_business'
--

--
-- Dumping routines for database 'africa_business'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_ajouter_ligne_commande` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ajouter_ligne_commande`(IN p_id_commande INT UNSIGNED, IN p_id_produit INT UNSIGNED,
                                           IN p_quantite INT UNSIGNED)
BEGIN
  DECLARE v_prix DECIMAL(12,2);
  SELECT f.prix_fournisseur INTO v_prix
    FROM fournir f JOIN commande_fournisseur c USING (id_fournisseur)
   WHERE c.id_commande = p_id_commande AND f.id_produit = p_id_produit;
  IF v_prix IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ce fournisseur ne propose pas ce produit';
  END IF;
  INSERT INTO ligne_commande (id_commande, id_produit, quantite_commandee, prix_unitaire)
  VALUES (p_id_commande, p_id_produit, p_quantite, v_prix)
  ON DUPLICATE KEY UPDATE quantite_commandee = quantite_commandee + VALUES(quantite_commandee);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ajouter_ligne_vente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ajouter_ligne_vente`(IN p_id_vente INT UNSIGNED, IN p_id_produit INT UNSIGNED,
                                        IN p_quantite INT UNSIGNED, IN p_remise DECIMAL(5,2))
BEGIN
  DECLARE v_stock INT UNSIGNED;
  DECLARE v_deja INT UNSIGNED DEFAULT 0;
  DECLARE v_prix DECIMAL(12,2);
  DECLARE v_msg VARCHAR(128);
  IF p_quantite IS NULL OR p_quantite = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Quantité invalide : elle doit être supérieure à 0';
  END IF;
  IF (SELECT statut FROM vente WHERE id_vente = p_id_vente) <> 'EN_COURS' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Vente déjà validée ou annulée';
  END IF;
  SELECT quantite_stock, prix_vente INTO v_stock, v_prix
    FROM produit WHERE id_produit = p_id_produit AND actif;
  IF v_prix IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Produit inconnu ou retiré du catalogue';
  END IF;
  SELECT COALESCE(SUM(quantite), 0) INTO v_deja
    FROM ligne_vente WHERE id_vente = p_id_vente AND id_produit = p_id_produit;
  IF v_deja + p_quantite > v_stock THEN
    SET v_msg = CONCAT('Stock insuffisant : ', v_stock, ' disponible(s), ', v_deja + p_quantite, ' demandé(s)');
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
  END IF;
  INSERT INTO ligne_vente (id_vente, id_produit, quantite, prix_unitaire, taux_remise)
  VALUES (p_id_vente, p_id_produit, p_quantite, v_prix, COALESCE(p_remise, 0))
  ON DUPLICATE KEY UPDATE quantite = quantite + VALUES(quantite);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_annuler_vente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_annuler_vente`(IN p_id_vente INT UNSIGNED, IN p_id_employe INT UNSIGNED)
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
  START TRANSACTION;
  IF EXISTS (SELECT 1 FROM paiement p JOIN facture f USING (id_facture) WHERE f.id_vente = p_id_vente) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Vente déjà réglée en partie : établir un avoir';
  END IF;
  IF (SELECT statut FROM vente WHERE id_vente = p_id_vente FOR UPDATE) = 'VALIDEE' THEN
    UPDATE produit p JOIN ligne_vente l USING (id_produit)
       SET p.quantite_stock = p.quantite_stock + l.quantite
     WHERE l.id_vente = p_id_vente;
    INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif,
                                 id_produit, id_employe, id_vente)
    SELECT NOW(), 'ENTREE', l.quantite, p.quantite_stock, 'Annulation de vente',
           l.id_produit, p_id_employe, p_id_vente
      FROM ligne_vente l JOIN produit p USING (id_produit) WHERE l.id_vente = p_id_vente;
    UPDATE facture SET statut = 'ANNULEE' WHERE id_vente = p_id_vente;
  END IF;
  UPDATE vente SET statut = 'ANNULEE' WHERE id_vente = p_id_vente;
  COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_approuver_commande` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_approuver_commande`(IN p_id_commande INT UNSIGNED)
BEGIN
  DECLARE v_statut VARCHAR(30);
  DECLARE v_numero VARCHAR(20);
  DECLARE v_montant DECIMAL(14,2);
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
  START TRANSACTION;
  SELECT statut, numero INTO v_statut, v_numero
    FROM commande_fournisseur WHERE id_commande = p_id_commande FOR UPDATE;
  IF v_statut IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Commande inconnue';
  END IF;
  IF v_statut <> 'BROUILLON' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Seule une commande en brouillon peut être approuvée';
  END IF;
  SELECT COALESCE(SUM(quantite_commandee * prix_unitaire), 0) INTO v_montant
    FROM ligne_commande WHERE id_commande = p_id_commande;
  IF v_montant <= 2000000 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Approbation inutile : montant inférieur ou égal à 2 000 000 FCFA (H6)';
  END IF;
  UPDATE commande_fournisseur SET statut = 'APPROUVEE' WHERE id_commande = p_id_commande;
  INSERT INTO journal_audit (utilisateur, action, table_cible, id_cible, detail)
  VALUES (USER(), 'UPDATE', 'commande_fournisseur', p_id_commande,
          CONCAT(v_numero, ' : BROUILLON -> APPROUVEE (', REPLACE(FORMAT(v_montant, 0), ',', ' '), ' FCFA, H6)'));
  COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_connexion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_connexion`(IN p_login VARCHAR(30), IN p_mot_de_passe VARCHAR(100),
                              OUT p_id_employe INT UNSIGNED, OUT p_role VARCHAR(20))
BEGIN
  DECLARE v_id INT UNSIGNED;
  DECLARE v_actif BOOLEAN;
  DECLARE v_ok BOOLEAN;
  SET p_id_employe = NULL, p_role = NULL;
  SELECT id_compte, actif, SHA2(CONCAT(sel, p_mot_de_passe), 256) = mot_de_passe_hash
    INTO v_id, v_actif, v_ok
    FROM compte_utilisateur WHERE login = p_login;
  IF v_id IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Identifiant ou mot de passe incorrect';
  ELSEIF NOT v_actif THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Compte bloqué : contacter l''administrateur';
  ELSEIF v_ok THEN
    UPDATE compte_utilisateur SET echecs_connexion = 0, derniere_connexion = NOW() WHERE id_compte = v_id;
    SELECT id_employe, role INTO p_id_employe, p_role FROM compte_utilisateur WHERE id_compte = v_id;
  ELSE
    UPDATE compte_utilisateur SET echecs_connexion = echecs_connexion + 1,
                                  actif = (echecs_connexion < 3)  
     WHERE id_compte = v_id;
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_creer_commande` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_creer_commande`(IN p_id_fournisseur INT UNSIGNED, IN p_id_employe INT UNSIGNED,
                                   IN p_date DATE, OUT p_id_commande INT UNSIGNED)
BEGIN
  DECLARE v_num VARCHAR(20);
  DECLARE v_delai TINYINT UNSIGNED;
  SELECT COALESCE(MAX(delai_livraison_j), 7) INTO v_delai FROM fournir WHERE id_fournisseur = p_id_fournisseur;
  CALL sp_prochain_numero('CMD', p_date, v_num);
  INSERT INTO commande_fournisseur (numero, date_commande, date_prevue, statut, id_fournisseur, id_employe)
  VALUES (v_num, p_date, DATE_ADD(p_date, INTERVAL v_delai DAY), 'BROUILLON', p_id_fournisseur, p_id_employe);
  SET p_id_commande = LAST_INSERT_ID();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_creer_vente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_creer_vente`(IN p_id_client INT UNSIGNED, IN p_id_employe INT UNSIGNED,
                                IN p_date DATETIME, OUT p_id_vente INT UNSIGNED)
BEGIN
  DECLARE v_numero VARCHAR(20);
  DECLARE v_date DATETIME DEFAULT COALESCE(p_date, NOW());
  IF NOT EXISTS (SELECT 1 FROM client WHERE id_client = p_id_client) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Client inconnu : rechercher ou créer le client';
  END IF;
  CALL sp_prochain_numero('VTE', v_date, v_numero);
  INSERT INTO vente (numero, date_vente, statut, id_client, id_employe)
  VALUES (v_numero, v_date, 'EN_COURS', p_id_client, p_id_employe);
  SET p_id_vente = LAST_INSERT_ID();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_enregistrer_paiement` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_enregistrer_paiement`(IN p_id_facture INT UNSIGNED, IN p_montant DECIMAL(14,2),
    IN p_mode VARCHAR(20), IN p_reference VARCHAR(40), IN p_id_employe INT UNSIGNED, IN p_date DATETIME)
BEGIN
  INSERT INTO paiement (date_paiement, montant, mode_paiement, reference, id_facture, id_employe)
  VALUES (COALESCE(p_date, NOW()), p_montant, p_mode, p_reference, p_id_facture, p_id_employe);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_prochain_numero` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_prochain_numero`(IN p_code CHAR(3), IN p_date DATETIME, OUT p_numero VARCHAR(20))
BEGIN
  DECLARE v_annee SMALLINT DEFAULT YEAR(p_date);
  DECLARE v_num INT UNSIGNED;
  INSERT IGNORE INTO sequence_document (code_document, annee, dernier_numero) VALUES (p_code, v_annee, 0);
  SELECT dernier_numero + 1 INTO v_num FROM sequence_document
   WHERE code_document = p_code AND annee = v_annee FOR UPDATE;
  UPDATE sequence_document SET dernier_numero = v_num
   WHERE code_document = p_code AND annee = v_annee;
  SET p_numero = CONCAT(p_code, '-', v_annee, '-', LPAD(v_num, 5, '0'));
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_receptionner` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_receptionner`(IN p_id_commande INT UNSIGNED, IN p_id_produit INT UNSIGNED,
                                 IN p_quantite INT UNSIGNED, IN p_id_employe INT UNSIGNED, IN p_date DATETIME)
BEGIN
  DECLARE v_reste INT;
  DECLARE v_stock INT UNSIGNED;
  DECLARE v_statut VARCHAR(30);
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
  START TRANSACTION;
  SELECT statut INTO v_statut FROM commande_fournisseur WHERE id_commande = p_id_commande FOR UPDATE;
  IF v_statut NOT IN ('ENVOYEE', 'PARTIELLEMENT_RECUE') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Commande non envoyée, déjà reçue ou annulée';
  END IF;
  SELECT quantite_commandee - quantite_recue INTO v_reste FROM ligne_commande
   WHERE id_commande = p_id_commande AND id_produit = p_id_produit FOR UPDATE;
  IF v_reste IS NULL OR p_quantite > v_reste THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Quantité reçue supérieure à la quantité commandée';
  END IF;
  UPDATE ligne_commande SET quantite_recue = quantite_recue + p_quantite
   WHERE id_commande = p_id_commande AND id_produit = p_id_produit;
  UPDATE produit SET quantite_stock = quantite_stock + p_quantite WHERE id_produit = p_id_produit;
  SELECT quantite_stock INTO v_stock FROM produit WHERE id_produit = p_id_produit;
  INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif,
                               id_produit, id_employe, id_commande)
  VALUES (COALESCE(p_date, NOW()), 'ENTREE', p_quantite, v_stock, 'Réception commande fournisseur',
          p_id_produit, p_id_employe, p_id_commande);
  UPDATE commande_fournisseur
     SET statut = IF((SELECT SUM(quantite_commandee - quantite_recue) FROM ligne_commande
                       WHERE id_commande = p_id_commande) = 0, 'RECUE', 'PARTIELLEMENT_RECUE')
   WHERE id_commande = p_id_commande;
  COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_valider_vente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_valider_vente`(IN p_id_vente INT UNSIGNED, OUT p_id_facture INT UNSIGNED)
BEGIN
  DECLARE v_fin BOOLEAN DEFAULT FALSE;
  DECLARE v_prod INT UNSIGNED;
  DECLARE v_qte INT UNSIGNED;
  DECLARE v_stock INT UNSIGNED;
  DECLARE v_emp INT UNSIGNED;
  DECLARE v_date DATETIME;
  DECLARE v_ht DECIMAL(14,2);
  DECLARE v_tva DECIMAL(14,2);
  DECLARE v_num VARCHAR(20);
  DECLARE v_msg VARCHAR(128);
  DECLARE c_lignes CURSOR FOR
    SELECT id_produit, quantite FROM ligne_vente WHERE id_vente = p_id_vente ORDER BY id_produit;
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_fin = TRUE;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  START TRANSACTION;
  SELECT id_employe, date_vente INTO v_emp, v_date FROM vente
   WHERE id_vente = p_id_vente AND statut = 'EN_COURS' FOR UPDATE;
  IF v_emp IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Vente introuvable ou déjà traitée';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM ligne_vente WHERE id_vente = p_id_vente) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Vente vide : sélectionner au moins un produit';
  END IF;

  OPEN c_lignes;
  boucle: LOOP
    FETCH c_lignes INTO v_prod, v_qte;
    IF v_fin THEN LEAVE boucle; END IF;
    
    SELECT quantite_stock INTO v_stock FROM produit WHERE id_produit = v_prod FOR UPDATE;
    IF v_stock < v_qte THEN
      SET v_msg = CONCAT('Stock insuffisant pour le produit ', v_prod, ' (', v_stock, ' disponible(s))');
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
    END IF;
    UPDATE produit SET quantite_stock = quantite_stock - v_qte WHERE id_produit = v_prod;
    INSERT INTO mouvement_stock (date_mouvement, type_mouvement, quantite, stock_apres, motif,
                                 id_produit, id_employe, id_vente)
    VALUES (v_date, 'SORTIE', -v_qte, v_stock - v_qte, 'Vente', v_prod, v_emp, p_id_vente);
  END LOOP;
  CLOSE c_lignes;

  UPDATE vente SET statut = 'VALIDEE' WHERE id_vente = p_id_vente;

  SELECT ROUND(SUM(quantite * prix_unitaire * (1 - taux_remise / 100)), 0) INTO v_ht
    FROM ligne_vente WHERE id_vente = p_id_vente;
  SET v_tva = ROUND(v_ht * 0.18, 0);
  CALL sp_prochain_numero('FAC', v_date, v_num);
  INSERT INTO facture (numero, date_facture, date_echeance, montant_ht, taux_tva, montant_tva,
                       montant_ttc, statut, id_vente)
  VALUES (v_num, v_date, DATE_ADD(DATE(v_date), INTERVAL 30 DAY), v_ht, 18.00, v_tva,
          v_ht + v_tva, 'IMPAYEE', p_id_vente);
  SET p_id_facture = LAST_INSERT_ID();
  COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `v_catalogue_vente`
--

/*!50001 DROP VIEW IF EXISTS `v_catalogue_vente`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_catalogue_vente` AS select `p`.`id_produit` AS `id_produit`,`p`.`reference` AS `reference`,`p`.`designation` AS `designation`,`c`.`libelle` AS `categorie`,`p`.`prix_vente` AS `prix_vente`,`p`.`quantite_stock` AS `quantite_stock` from (`produit` `p` join `categorie` `c` on((`p`.`id_categorie` = `c`.`id_categorie`))) where (0 <> `p`.`actif`) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_etat_stock`
--

/*!50001 DROP VIEW IF EXISTS `v_etat_stock`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_etat_stock` AS select `p`.`id_produit` AS `id_produit`,`p`.`reference` AS `reference`,`p`.`designation` AS `designation`,`c`.`libelle` AS `categorie`,`p`.`quantite_stock` AS `quantite_stock`,`p`.`seuil_alerte` AS `seuil_alerte`,(`p`.`quantite_stock` * `p`.`prix_achat`) AS `valeur_stock_achat`,(case when (`p`.`quantite_stock` = 0) then 'RUPTURE' when (`p`.`quantite_stock` <= `p`.`seuil_alerte`) then 'A_COMMANDER' else 'OK' end) AS `alerte` from (`produit` `p` join `categorie` `c` on((`p`.`id_categorie` = `c`.`id_categorie`))) where (0 <> `p`.`actif`) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_facture_solde`
--

/*!50001 DROP VIEW IF EXISTS `v_facture_solde`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_facture_solde` AS select `f`.`id_facture` AS `id_facture`,`f`.`numero` AS `numero`,`f`.`date_facture` AS `date_facture`,`f`.`date_echeance` AS `date_echeance`,`v`.`id_vente` AS `id_vente`,`v`.`id_client` AS `id_client`,`v`.`id_employe` AS `id_employe`,`f`.`montant_ttc` AS `montant_ttc`,coalesce(sum(`p`.`montant`),0) AS `montant_paye`,(`f`.`montant_ttc` - coalesce(sum(`p`.`montant`),0)) AS `reste_du`,`f`.`statut` AS `statut`,greatest((to_days(curdate()) - to_days(`f`.`date_echeance`)),0) AS `jours_retard` from ((`facture` `f` join `vente` `v` on((`v`.`id_vente` = `f`.`id_vente`))) left join `paiement` `p` on((`p`.`id_facture` = `f`.`id_facture`))) group by `f`.`id_facture` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_recettes_journalieres`
--

/*!50001 DROP VIEW IF EXISTS `v_recettes_journalieres`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_recettes_journalieres` AS select cast(`paiement`.`date_paiement` as date) AS `jour`,count(0) AS `nb_paiements`,sum(`paiement`.`montant`) AS `recette` from `paiement` group by cast(`paiement`.`date_paiement` as date) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_recettes_mensuelles`
--

/*!50001 DROP VIEW IF EXISTS `v_recettes_mensuelles`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_recettes_mensuelles` AS select date_format(`paiement`.`date_paiement`,'%Y-%m') AS `mois`,count(0) AS `nb_paiements`,sum(`paiement`.`montant`) AS `recette` from `paiement` group by date_format(`paiement`.`date_paiement`,'%Y-%m') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_situation_financiere`
--

/*!50001 DROP VIEW IF EXISTS `v_situation_financiere`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_situation_financiere` AS select (select coalesce(sum(`facture`.`montant_ht`),0) from `facture` where (`facture`.`statut` <> 'ANNULEE')) AS `chiffre_affaires_ht`,(select coalesce(sum(`facture`.`montant_ttc`),0) from `facture` where (`facture`.`statut` <> 'ANNULEE')) AS `total_facture_ttc`,(select coalesce(sum(`paiement`.`montant`),0) from `paiement`) AS `total_encaisse`,(select coalesce(sum(`v_facture_solde`.`reste_du`),0) from `v_facture_solde` where (`v_facture_solde`.`statut` <> 'ANNULEE')) AS `creances_clients`,(select round(coalesce(sum((`l`.`quantite` * ((`l`.`prix_unitaire` * (1 - (`l`.`taux_remise` / 100))) - `p`.`prix_achat`))),0),0) from ((`ligne_vente` `l` join `vente` `v` on((`l`.`id_vente` = `v`.`id_vente`))) join `produit` `p` on((`l`.`id_produit` = `p`.`id_produit`))) where (`v`.`statut` = 'VALIDEE')) AS `marge_brute`,(select coalesce(sum(`v_etat_stock`.`valeur_stock_achat`),0) from `v_etat_stock`) AS `valeur_stock` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-04 17:57:44
