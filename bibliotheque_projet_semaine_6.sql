-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 03 sep. 2025 à 12:18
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
-- Base de données : `bibliotheque_projet_semaine_6`
--

-- --------------------------------------------------------

--
-- Structure de la table `lecteurs`
--

CREATE TABLE `lecteurs` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `prenom` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Déchargement des données de la table `lecteurs`
--

INSERT INTO `lecteurs` (`id`, `nom`, `prenom`, `email`) VALUES
(1, 'Dubois', 'Thomas', 'thomas.dubois@email.com'),
(2, 'Petit', 'Camille', 'camille.petit@email.com'),
(3, 'Durand', 'Lucas', 'lucas.durand@email.com'),
(4, 'Dupont', 'Marie', 'marie.dupont@email.com'),
(5, 'Martin', 'Jean', 'jean.martin@email.com'),
(6, 'Lefebvre', 'Sophie', 'sophie.lefebvre@email.com'),
(7, 'Dupont', 'Marie', 'marie.dupont@email.com'),
(8, 'Martin', 'Jean', 'jean.martin@email.com'),
(9, 'Lefebvre', 'Sophie', 'sophie.lefebvre@email.com');

-- --------------------------------------------------------

--
-- Structure de la table `liste_lecture`
--

CREATE TABLE `liste_lecture` (
  `id` int(11) NOT NULL,
  `id_livre` int(11) NOT NULL,
  `id_lecteur` int(11) NOT NULL,
  `date_emprunt` date NOT NULL,
  `date_retour` date NOT NULL,
  `status_emprunt` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Déchargement des données de la table `liste_lecture`
--

INSERT INTO `liste_lecture` (`id`, `id_livre`, `id_lecteur`, `date_emprunt`, `date_retour`, `status_emprunt`) VALUES
(1, 2, 4, '2025-08-04', '2025-08-18', ''),
(2, 7, 5, '2025-08-05', '2025-08-19', ''),
(3, 8, 6, '2025-08-05', '2025-08-19', ''),
(4, 6, 1, '0000-00-00', '0000-00-00', 'wishlist'),
(7, 5, 1, '0000-00-00', '0000-00-00', 'wishlist');

-- --------------------------------------------------------

--
-- Structure de la table `livres`
--

CREATE TABLE `livres` (
  `id` int(11) NOT NULL,
  `titre` varchar(100) NOT NULL,
  `auteur` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `maison_edition` varchar(100) NOT NULL,
  `nombre_exemplaire` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Déchargement des données de la table `livres`
--

INSERT INTO `livres` (`id`, `titre`, `auteur`, `description`, `maison_edition`, `nombre_exemplaire`) VALUES
(1, 'Le Comte de Monte-Cristo', 'Alexandre Dumas', 'Un roman d\'aventures racontant l\'histoire d\'Edmond Dantès, un marin qui est trahi et emprisonné injustement, puis s\'échappe pour se venger sous l\'identité du riche et mystérieux Comte de Monte-Cristo.', 'P. A. Le Prieur', 9),
(2, 'Harry Potter à l\'école des sorciers', 'J.K. Rowling', 'Le premier tome de la saga qui suit les aventures d\'un jeune orphelin qui découvre qu\'il est un sorcier le jour de ses 11 ans et commence son apprentissage à Poudlard.', 'Gallimard Jeunesse', 15),
(3, 'Le Rouge et le Noir', 'Stendhal', 'Un roman d\'analyse psychologique qui explore l\'ambition sociale d\'un jeune homme du peuple, Julien Sorel, dans la France de la Restauration.', 'Levasseur', 3),
(4, 'Les Misérables', 'Victor Hugo', 'Une fresque historique et sociale qui suit le destin de Jean Valjean, un ex-prisonnier luttant pour racheter son passé, et aborde des thèmes comme la justice, la pauvreté et la rédemption.', 'A. Lacroix, Verboeckhoven et Cie', 12),
(5, 'Le Petit Prince', 'Antoine de Saint-Exupéry', 'Un récit poétique et philosophique qui, sous l’apparence d’un conte pour enfants, aborde des thèmes comme l’amour, l’amitié, la solitude et le sens de la vie.', 'Gallimard', 10),
(6, '1984', 'George Orwell', 'Un roman d\'anticipation dystopique décrivant une société totalitaire et de surveillance, où la pensée est contrôlée par le Parti.', 'Secker & Warburg', 5),
(7, 'Le Seigneur des Anneaux', 'J.R.R. Tolkien', 'Une épopée de fantasy racontant l’histoire d’un jeune hobbit et de ses compagnons dans leur quête pour détruire l’Anneau de Pouvoir et sauver le monde de Sauron.', 'Allen & Unwin', 8),
(8, 'L\'Étranger', 'Albert Camus', 'Un roman philosophique sur l\'absurdité de la vie, le destin et l\'indifférence du monde face à un homme qui refuse de se conformer aux conventions sociales.', 'Gallimard', 6),
(9, 'Orgueil et Préjugés', 'Jane Austen', 'Un classique de la littérature anglaise qui suit l\'histoire de l\'intelligente et vive Elizabeth Bennet alors qu\'elle navigue dans les conventions sociales de la noblesse anglaise du 19ème siècle.', 'T. Egerton, Whitehall', 7),
(10, 'Dune', 'Frank Herbert', 'Un roman de science-fiction se déroulant dans un futur lointain où les familles nobles s\'affrontent pour le contrôle de la planète désertique Arrakis, unique source d\'une substance précieuse.', 'Chilton Books', 4);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `lecteurs`
--
ALTER TABLE `lecteurs`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `liste_lecture`
--
ALTER TABLE `liste_lecture`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `livres`
--
ALTER TABLE `livres`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `lecteurs`
--
ALTER TABLE `lecteurs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT pour la table `liste_lecture`
--
ALTER TABLE `liste_lecture`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `livres`
--
ALTER TABLE `livres`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
