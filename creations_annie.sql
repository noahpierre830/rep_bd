-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: May 25, 2026 at 03:16 PM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `creations_annie`
--

-- --------------------------------------------------------

--
-- Table structure for table `client`
--

DROP TABLE IF EXISTS `client`;
CREATE TABLE IF NOT EXISTS `client` (
  `id_client` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `prenom` varchar(100) NOT NULL,
  `adresse` varchar(100) NOT NULL,
  `telephone` varchar(100) NOT NULL,
  `ville` varchar(150) NOT NULL DEFAULT 'Cayes',
  PRIMARY KEY (`id_client`),
  UNIQUE KEY `telephone` (`telephone`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `client`
--

INSERT INTO `client` (`id_client`, `nom`, `prenom`, `adresse`, `telephone`, `ville`) VALUES
(1, 'Jacques', 'Denise', 'Simon', '(+509)4356-8778', 'Cayes'),
(3, 'Jean', 'Robert', 'Dexia 4', '(+509)5567-7867', 'Cayes'),
(5, 'Alabre\r\n', 'Gabriela', 'Vernet ', '(+509)4323-9009', 'Cayes'),
(6, 'Sylvain', 'Smeralda', 'Dexia 6', '(+509)4874-5665', 'Cayes'),
(11, 'Gabriel', 'Julbens', 'Charpentier', '(+509)3324-7887', 'Cayes'),
(12, 'Jerome', 'Denis', 'Avenue Cartagena', '(+509)3128-8123', 'Cayes'),
(15, 'Bernard', 'Louise', 'Lagaudray', '(+509)3610-3223', 'Cayes');

-- --------------------------------------------------------

--
-- Table structure for table `commande`
--

DROP TABLE IF EXISTS `commande`;
CREATE TABLE IF NOT EXISTS `commande` (
  `id_commande` int NOT NULL AUTO_INCREMENT,
  `id_client` int NOT NULL,
  `id_employe` int NOT NULL,
  `date_commande` varchar(100) NOT NULL,
  `statut` varchar(100) NOT NULL,
  PRIMARY KEY (`id_commande`),
  KEY `id_client` (`id_client`),
  KEY `id_employe` (`id_employe`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `commande`
--

INSERT INTO `commande` (`id_commande`, `id_client`, `id_employe`, `date_commande`, `statut`) VALUES
(1, 1, 7, '2025-05-12', 'Livre'),
(2, 3, 8, '2025-06-01', 'Annule'),
(5, 6, 6, '2025-05-31', 'En cours'),
(6, 11, 13, '2026-04-29', 'Livre'),
(7, 15, 10, '2026-06-02', 'En cours'),
(8, 11, 13, '2026-04-29', 'Livre'),
(9, 15, 10, '2026-06-02', 'En cours');

-- --------------------------------------------------------

--
-- Table structure for table `employe`
--

DROP TABLE IF EXISTS `employe`;
CREATE TABLE IF NOT EXISTS `employe` (
  `id_employe` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `prenom` varchar(100) NOT NULL,
  `poste` varchar(150) NOT NULL,
  `adresse` varchar(150) NOT NULL DEFAULT 'Cayes',
  PRIMARY KEY (`id_employe`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `employe`
--

INSERT INTO `employe` (`id_employe`, `nom`, `prenom`, `poste`, `adresse`) VALUES
(1, 'Jean', 'Samantha', 'Serveuse', 'Cayes'),
(2, 'Louis', 'Amanda', 'Patissiere', 'Cayes'),
(6, 'Charles', 'Ismael', 'Administrateur', 'Cayes'),
(7, 'Guillaume', 'Jacqueline', 'Patissiere', 'Cayes'),
(8, 'Charles', 'Ismael', 'Administrateur', 'Cayes'),
(9, 'Jean', 'Sarah', 'Assistante', 'Cayes'),
(10, 'Louis', 'Linedgie', 'Caissiere', 'Cayes'),
(13, 'Robert', 'Isaac', 'Livreur', 'Cayes');

-- --------------------------------------------------------

--
-- Table structure for table `paiement`
--

DROP TABLE IF EXISTS `paiement`;
CREATE TABLE IF NOT EXISTS `paiement` (
  `id_paiement` int NOT NULL AUTO_INCREMENT,
  `id_commande` int NOT NULL,
  `montant` int NOT NULL,
  `mode_paiement` varchar(150) NOT NULL,
  PRIMARY KEY (`id_paiement`),
  KEY `id_commande` (`id_commande`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `paiement`
--

INSERT INTO `paiement` (`id_paiement`, `id_commande`, `montant`, `mode_paiement`) VALUES
(1, 1, 2000, 'Moncash'),
(2, 2, 1000, 'cash'),
(5, 5, 1000, 'Cash'),
(6, 6, 3000, 'Carte'),
(9, 7, 500, 'Cash'),
(10, 8, 4000, 'Carte'),
(13, 9, 1500, 'cash');

--
-- Constraints for dumped tables
--

--
-- Constraints for table `commande`
--
ALTER TABLE `commande`
  ADD CONSTRAINT `commande_ibfk_1` FOREIGN KEY (`id_client`) REFERENCES `client` (`id_client`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `commande_ibfk_2` FOREIGN KEY (`id_employe`) REFERENCES `employe` (`id_employe`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Constraints for table `paiement`
--
ALTER TABLE `paiement`
  ADD CONSTRAINT `paiement_ibfk_1` FOREIGN KEY (`id_commande`) REFERENCES `commande` (`id_commande`) ON DELETE RESTRICT ON UPDATE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
