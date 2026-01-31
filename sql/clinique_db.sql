-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : dim. 25 jan. 2026 à 20:16
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `clinique_db`
--

-- --------------------------------------------------------

--
-- Structure de la table `medecin`
--

CREATE TABLE `medecin` (
  `id` int(11) NOT NULL,
  `specialite_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `medecin`
--

INSERT INTO `medecin` (`id`, `specialite_id`) VALUES
(2, 1),
(5, 1),
(8, 3),
(9, 6);

-- --------------------------------------------------------

--
-- Structure de la table `notification`
--

CREATE TABLE `notification` (
  `idNotif` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `dateNotif` datetime DEFAULT current_timestamp(),
  `etat` enum('ENVOYEE','LUE') DEFAULT 'ENVOYEE'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `patient`
--

CREATE TABLE `patient` (
  `id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `patient`
--

INSERT INTO `patient` (`id`) VALUES
(1),
(4),
(7);

-- --------------------------------------------------------

--
-- Structure de la table `rapportmedical`
--

CREATE TABLE `rapportmedical` (
  `id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `medecin_id` int(11) NOT NULL,
  `date_rapport` date NOT NULL,
  `description` text NOT NULL,
  `pdf_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `rapportmedical`
--

INSERT INTO `rapportmedical` (`id`, `patient_id`, `medecin_id`, `date_rapport`, `description`, `pdf_path`, `created_at`, `updated_at`) VALUES
(1, 1, 2, '2025-12-19', 'test', NULL, '2025-12-17 19:24:12', '2025-12-17 19:24:12'),
(2, 1, 2, '2025-12-16', 'Motif de consultation : Douleurs abdominales depuis 3 jours.\r\nAntécédents : Aucun.\r\nExamen clinique : Abdomen souple, douleur à la palpation fosse iliaque droite.\r\nDiagnostic : Suspicion d\'appendicite aiguë.\r\nTraitement prescrit : Hospitalisation urgente, bilan sanguin et échographie abdominale.\r\nRecommandations : Jeûne, surveillance en urgence chirurgicale.', NULL, '2025-12-18 08:59:10', '2025-12-18 08:59:10');

-- --------------------------------------------------------

--
-- Structure de la table `rendezvous`
--

CREATE TABLE `rendezvous` (
  `idRdv` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `medecin_id` int(11) NOT NULL,
  `dateRdv` date NOT NULL,
  `heureRdv` time NOT NULL,
  `etat` enum('EN_ATTENTE','CONFIRME','ANNULE','TERMINE') DEFAULT 'EN_ATTENTE',
  `numRdv` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `rendezvous`
--

INSERT INTO `rendezvous` (`idRdv`, `patient_id`, `medecin_id`, `dateRdv`, `heureRdv`, `etat`, `numRdv`) VALUES
(1, 1, 5, '2025-12-19', '12:00:00', 'CONFIRME', NULL),
(2, 1, 8, '2025-12-17', '09:00:00', 'EN_ATTENTE', NULL),
(3, 1, 9, '2025-12-17', '13:00:00', 'TERMINE', NULL),
(4, 1, 2, '2025-12-19', '13:30:00', 'CONFIRME', NULL),
(5, 4, 2, '2025-12-17', '11:30:00', 'EN_ATTENTE', NULL),
(6, 7, 2, '2025-12-26', '11:00:00', 'TERMINE', NULL),
(7, 1, 2, '2025-12-28', '09:30:00', 'EN_ATTENTE', NULL),
(8, 1, 2, '2025-12-18', '14:00:00', 'EN_ATTENTE', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `secretaire`
--

CREATE TABLE `secretaire` (
  `id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `secretaire`
--

INSERT INTO `secretaire` (`id`) VALUES
(3);

-- --------------------------------------------------------

--
-- Structure de la table `specialite`
--

CREATE TABLE `specialite` (
  `idSpecialite` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `specialite`
--

INSERT INTO `specialite` (`idSpecialite`, `nom`) VALUES
(1, 'Cardiologie'),
(2, 'Pédiatrie'),
(3, 'Dermatologie'),
(4, 'Gynécologie'),
(5, 'Neurologie'),
(6, 'Gastro-entérologie'),
(8, 'test test');

-- --------------------------------------------------------

--
-- Structure de la table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `tel` varchar(20) DEFAULT NULL,
  `adresse` varchar(255) DEFAULT NULL,
  `login` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `role` enum('PATIENT','MEDECIN','SECRETAIRE') NOT NULL,
  `date_de_naissance` date DEFAULT NULL,
  `cin` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `user`
--

INSERT INTO `user` (`id`, `nom`, `prenom`, `email`, `tel`, `adresse`, `login`, `password`, `role`, `date_de_naissance`, `cin`) VALUES
(1, 'Elbiach', 'Meryem', 'meryemelbiach@gmail.com', '0834567876', 'rabat', 'MeryElbiach', '123456789', 'PATIENT', '2004-02-15', 'CD612890'),
(2, 'Hassan', 'Alami', 'medecin@gmail.com', '0834567876', 'rabat', 'medecin', '123456789', 'MEDECIN', '1997-02-15', 'CD123454'),
(3, 'Allali', 'Marie', 'marie@clinique.com', '0123456789', 'rabat', 'secretaire1', '123456789', 'SECRETAIRE', '1985-06-15', 'AB123456'),
(4, 'Bousalem', 'Yasser', 'yasser@gmail.com', '0834567876', 'rabat', 'Yasser', '123456789', 'PATIENT', '2004-10-16', 'CD612890'),
(5, 'Karim', 'Samira', 'medecin2@gmail.com', '0834567876', 'rabat', 'Samir', '123456789', 'MEDECIN', '2025-12-16', 'CD123454'),
(7, 'ElAllami', 'Kaoutar', 'Kaoutar@gmail.com', '082345876', 'rabat', 'Kaoutar', '123456789', 'PATIENT', '2002-06-16', 'CD123454'),
(8, 'Lamrabt', 'salma', 'medecin3@gmail.com', '0678567876', 'rabat', 'Salma', '123456789', 'MEDECIN', '2002-06-24', 'CD612890'),
(9, 'Loukili', 'Khadija', 'medecin4@gmail.com', '0678567876', 'rabat', 'Kadija', '123456789', 'MEDECIN', '1990-02-24', 'CD612890');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `medecin`
--
ALTER TABLE `medecin`
  ADD PRIMARY KEY (`id`),
  ADD KEY `specialite_id` (`specialite_id`);

--
-- Index pour la table `notification`
--
ALTER TABLE `notification`
  ADD PRIMARY KEY (`idNotif`),
  ADD KEY `patient_id` (`patient_id`);

--
-- Index pour la table `patient`
--
ALTER TABLE `patient`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `rapportmedical`
--
ALTER TABLE `rapportmedical`
  ADD PRIMARY KEY (`id`),
  ADD KEY `patient_id` (`patient_id`),
  ADD KEY `medecin_id` (`medecin_id`);

--
-- Index pour la table `rendezvous`
--
ALTER TABLE `rendezvous`
  ADD PRIMARY KEY (`idRdv`),
  ADD KEY `patient_id` (`patient_id`),
  ADD KEY `medecin_id` (`medecin_id`);

--
-- Index pour la table `secretaire`
--
ALTER TABLE `secretaire`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `specialite`
--
ALTER TABLE `specialite`
  ADD PRIMARY KEY (`idSpecialite`);

--
-- Index pour la table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `login` (`login`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `notification`
--
ALTER TABLE `notification`
  MODIFY `idNotif` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `rapportmedical`
--
ALTER TABLE `rapportmedical`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `rendezvous`
--
ALTER TABLE `rendezvous`
  MODIFY `idRdv` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT pour la table `specialite`
--
ALTER TABLE `specialite`
  MODIFY `idSpecialite` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT pour la table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `medecin`
--
ALTER TABLE `medecin`
  ADD CONSTRAINT `medecin_ibfk_1` FOREIGN KEY (`id`) REFERENCES `user` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `medecin_ibfk_2` FOREIGN KEY (`specialite_id`) REFERENCES `specialite` (`idSpecialite`) ON DELETE SET NULL;

--
-- Contraintes pour la table `notification`
--
ALTER TABLE `notification`
  ADD CONSTRAINT `notification_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `patient`
--
ALTER TABLE `patient`
  ADD CONSTRAINT `patient_ibfk_1` FOREIGN KEY (`id`) REFERENCES `user` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `rapportmedical`
--
ALTER TABLE `rapportmedical`
  ADD CONSTRAINT `rapportmedical_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `rapportmedical_ibfk_2` FOREIGN KEY (`medecin_id`) REFERENCES `medecin` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `rendezvous`
--
ALTER TABLE `rendezvous`
  ADD CONSTRAINT `rendezvous_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `rendezvous_ibfk_2` FOREIGN KEY (`medecin_id`) REFERENCES `medecin` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `secretaire`
--
ALTER TABLE `secretaire`
  ADD CONSTRAINT `secretaire_ibfk_1` FOREIGN KEY (`id`) REFERENCES `user` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
