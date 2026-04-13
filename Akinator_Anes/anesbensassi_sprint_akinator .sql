-- phpMyAdmin SQL Dump
-- version 5.1.0
-- https://www.phpmyadmin.net/
--
-- Hôte : db.3wa.io
-- Généré le : mer. 18 fév. 2026 à 21:31
-- Version du serveur :  5.7.33-0ubuntu0.18.04.1-log
-- Version de PHP : 8.0.3

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `anesbensassi_sprint_akinator`
--

-- --------------------------------------------------------

--
-- Structure de la table `answer`
--

CREATE TABLE `answer` (
  `id` bigint(20) NOT NULL,
  `content` varchar(255) NOT NULL,
  `question_id` bigint(20) NOT NULL,
  `next_question_id` bigint(20) DEFAULT NULL,
  `result_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `answer`
--

INSERT INTO `answer` (`id`, `content`, `question_id`, `next_question_id`, `result_id`) VALUES
(1, 'Oui', 1, 2, NULL),
(2, 'Non', 1, 9, NULL),
(3, 'Oui', 2, 3, NULL),
(4, 'Non', 2, 6, NULL),
(5, 'Oui', 3, 4, NULL),
(6, 'Non', 3, 5, NULL),
(7, 'Oui', 4, NULL, 1),
(8, 'Non', 4, NULL, 2),
(9, 'Oui', 5, NULL, 3),
(10, 'Non', 5, NULL, 4),
(11, 'Oui', 6, 7, NULL),
(12, 'Non', 6, 8, NULL),
(13, 'Oui', 7, NULL, 5),
(14, 'Non', 7, NULL, 6),
(15, 'Oui', 8, NULL, 7),
(16, 'Non', 8, NULL, 8),
(17, 'Oui', 9, 10, NULL),
(18, 'Non', 9, 13, NULL),
(19, 'Oui', 10, 11, NULL),
(20, 'Non', 10, 12, NULL),
(21, 'Oui', 11, NULL, 9),
(22, 'Non', 11, NULL, 10),
(23, 'Oui', 12, NULL, 11),
(24, 'Non', 12, NULL, 12),
(25, 'Oui', 13, 14, NULL),
(26, 'Non', 13, 15, NULL),
(27, 'Oui', 14, NULL, 13),
(28, 'Non', 14, NULL, 14),
(29, 'Oui', 15, NULL, 15),
(30, 'Non', 15, NULL, 16);

-- --------------------------------------------------------

--
-- Structure de la table `game`
--

CREATE TABLE `game` (
  `id` smallint(6) NOT NULL,
  `date` date NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `result_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `game`
--

INSERT INTO `game` (`id`, `date`, `user_id`, `result_id`) VALUES
(4, '2026-02-18', 2, 4),
(5, '2026-02-18', 2, 4),
(6, '2026-02-18', 2, 1),
(7, '2026-02-18', 2, 1),
(8, '2026-02-18', 2, 1),
(9, '2026-02-18', 2, 3),
(10, '2026-02-18', 2, 6),
(11, '2026-02-18', 2, 5),
(12, '2026-02-18', 2, 9),
(13, '2026-02-18', 2, 9),
(14, '2026-02-18', 2, 4),
(15, '2026-02-18', 2, 4),
(16, '2026-02-18', 2, 9),
(17, '2026-02-18', 2, 9),
(18, '2026-02-18', 2, 9),
(19, '2026-02-18', 2, 9),
(20, '2026-02-18', 2, 9),
(21, '2026-02-18', 2, 9),
(22, '2026-02-18', 2, 10),
(23, '2026-02-18', 2, 7),
(24, '2026-02-18', 2, 7),
(25, '2026-02-18', 2, 16),
(26, '2026-02-18', 2, 16),
(27, '2026-02-18', 2, 16),
(28, '2026-02-18', 2, 7),
(29, '2026-02-18', 2, 3),
(30, '2026-02-18', 2, 7),
(31, '2026-02-18', 2, 16),
(32, '2026-02-18', 2, 16),
(33, '2026-02-18', 2, 16),
(34, '2026-02-18', 2, 16),
(35, '2026-02-18', 2, 4),
(36, '2026-02-18', 2, 7),
(37, '2026-02-18', 2, 7),
(84, '2026-02-18', 4, 1),
(85, '2026-02-18', 4, 1),
(86, '2026-02-18', 4, 1),
(87, '2026-02-18', 4, 9),
(88, '2026-02-18', 4, 1),
(89, '2026-02-18', 4, 11),
(90, '2026-02-18', 4, 6),
(91, '2026-02-18', 4, 1),
(92, '2026-02-18', 4, 1),
(93, '2026-02-18', 4, 1),
(94, '2026-02-18', 4, 1),
(95, '2026-02-18', 4, 16),
(96, '2026-02-18', 4, 9),
(97, '2026-02-18', 4, 1),
(98, '2026-02-18', 4, 13),
(99, '2026-02-18', 4, 9),
(100, '2026-02-18', 4, 1),
(101, '2026-02-18', 4, 16);

-- --------------------------------------------------------

--
-- Structure de la table `question`
--

CREATE TABLE `question` (
  `id` bigint(20) NOT NULL,
  `content` varchar(255) DEFAULT NULL,
  `is_start` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `question`
--

INSERT INTO `question` (`id`, `content`, `is_start`) VALUES
(1, 'est-il un ninja de konoha ?', 1),
(2, 'est-il dans l equipe 7 ?', 0),
(3, 'possede-t-il une pupille speciale ?', 0),
(4, 'a-t-il les cheveux noirs ?', 0),
(5, 'est-il blanc ?', 0),
(6, 'fait-il partie du clan hyuga ?', 0),
(7, 'est-ce une fille ?', 0),
(8, 'sensei vivant ?', 0),
(9, 'est-il mechant ?', 0),
(10, 'maitrise-t-il l eau ?', 0),
(11, 'est-il dans l akatsuki ?', 0),
(12, 'a-t-il attaque konoha ?', 0),
(13, 'est-il un kage ?', 0),
(14, 'femme ?', 0),
(15, 'a-t-il un lien de parente avec un kage ?', 0);

-- --------------------------------------------------------

--
-- Structure de la table `result`
--

CREATE TABLE `result` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `description` mediumtext,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `result`
--

INSERT INTO `result` (`id`, `name`, `description`, `image`) VALUES
(1, 'sasuke', NULL, 'sasuke.jpg'),
(2, 'kakashi', NULL, 'kakashi.jpg'),
(3, 'sai', NULL, 'sai.jpg'),
(4, 'naruto', NULL, 'naruto.jpg'),
(5, 'hinata', NULL, 'hinata.jpg'),
(6, 'neji', NULL, 'neji.jpg'),
(7, 'gai maito', NULL, 'gai.jpg'),
(8, 'asuma', NULL, 'asuma.jpg'),
(9, 'kisame', NULL, 'kisame.jpg'),
(10, 'zabuza', NULL, 'zabuza.jpg'),
(11, 'nagato', NULL, 'nagato.jpg'),
(12, 'deidara', NULL, 'deidara.jpg'),
(13, 'mei terumi', NULL, 'mei.jpg'),
(14, 'gaara', NULL, 'gaara.jpg'),
(15, 'killer bee', NULL, 'bee.jpg'),
(16, 'darui', NULL, 'darui.jpg');

-- --------------------------------------------------------

--
-- Structure de la table `user`
--

CREATE TABLE `user` (
  `id` bigint(20) NOT NULL,
  `username` varchar(20) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(60) NOT NULL,
  `role_id` varchar(20) DEFAULT 'user',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `user`
--

INSERT INTO `user` (`id`, `username`, `email`, `password`, `role_id`, `created_at`, `updated_at`) VALUES
(2, 'Zghida', 'bensassianes@hotmail.com', '$2y$10$lAgYHD2a48sA2wvdFfBWv.3BuM9SCP0SmeIUth5eD9qdr5FROa1re', 'user', '2026-02-18 18:26:49', '2026-02-18 18:26:49'),
(4, 'Zghida', 'bensassianes@hotmail.fr', '$2y$10$oOo6aAwjh7/9dyOl4sDSx.g/BKyEoiycokm.nDPmMzuh7c5NZjHW.', 'user', '2026-02-18 20:06:34', '2026-02-18 20:06:34');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `answer`
--
ALTER TABLE `answer`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_answer_question` (`question_id`),
  ADD KEY `idx_answer_nextq` (`next_question_id`),
  ADD KEY `idx_answer_result` (`result_id`);

--
-- Index pour la table `game`
--
ALTER TABLE `game`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_game_user` (`user_id`),
  ADD KEY `idx_game_result` (`result_id`);

--
-- Index pour la table `question`
--
ALTER TABLE `question`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `result`
--
ALTER TABLE `result`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_user_email` (`email`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `answer`
--
ALTER TABLE `answer`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT pour la table `game`
--
ALTER TABLE `game`
  MODIFY `id` smallint(6) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=102;

--
-- AUTO_INCREMENT pour la table `question`
--
ALTER TABLE `question`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT pour la table `result`
--
ALTER TABLE `result`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT pour la table `user`
--
ALTER TABLE `user`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `answer`
--
ALTER TABLE `answer`
  ADD CONSTRAINT `fk_answer_next_question` FOREIGN KEY (`next_question_id`) REFERENCES `question` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_answer_question` FOREIGN KEY (`question_id`) REFERENCES `question` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_answer_result` FOREIGN KEY (`result_id`) REFERENCES `result` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Contraintes pour la table `game`
--
ALTER TABLE `game`
  ADD CONSTRAINT `fk_game_result` FOREIGN KEY (`result_id`) REFERENCES `result` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_game_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
