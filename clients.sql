-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1
-- Час створення: Трв 29 2024 р., 19:01
-- Версія сервера: 10.4.32-MariaDB
-- Версія PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База даних: `db_sport`
--

-- --------------------------------------------------------

--
-- Структура таблиці `clients`
--

CREATE TABLE `clients` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `role` enum('client','trainer','trainer_edit','admin') DEFAULT 'client',
  `height` float DEFAULT NULL,
  `weight` float DEFAULT NULL,
  `subscription` enum('None','Sport','Sport+Pool','Full','Trainer') DEFAULT 'None',
  `trainer_type` enum('Fitness','Sport','Personal','Other') DEFAULT NULL,
  `full_name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп даних таблиці `clients`
--

INSERT INTO `clients` (`id`, `username`, `password`, `email`, `role`, `height`, `weight`, `subscription`, `trainer_type`, `full_name`) VALUES
(12, 'user', '$2y$10$OAmZeWvviJ4/fvV6sDVhLOZ/E3UdAR.Iq6BiZoSaGiA0CkTXOfWYK', 'user@gmail.com', 'client', NULL, NULL, 'None', NULL, 'Моставчук Петро Петрович'),
(13, 'client', '$2y$10$5VrshXbmo1DNqhsMkWasUOsZkCwAPSn.yq6dmMra/WJtvs2CEnDly', 'client@gmail.com', 'client', 176, 61, 'Sport+Pool', 'Personal', 'Кравченко Антон'),
(14, 'trainer', '$2y$10$TLcCq4jUuR.WL9QvLKXopeX/xRXDRemKJJpd8bcikVK4alAJHp7pO', 'trainer@gmail.com', 'trainer', 185, 70, 'Trainer', 'Fitness', 'Броварчук Наташа'),
(15, 'trainer_edit', '$2y$10$lz.o4410JKpjMZwc7uNu6u3bJ9FMGNiGUqq1lqdQgdjYK6ahig6vu', 'trainer_edit@gmail.com', 'trainer_edit', 177, 65, 'Trainer', 'Other', 'Пономаренко Владислав'),
(16, 'admin', '$2y$10$xzIWvctwy5kTUsUq8IIAB.ugTCzQprXGKuOl0i0Vryu4xgii67dim', 'admin@gmail.com', 'admin', 190, 77, 'Full', 'Other', 'Назар Петрович'),
(17, 'ludmila1991', '\\\\\\', 'ludmila@gmail.com', 'client', 165, 51, 'Sport', 'Sport', 'Людмила Петрівна'),
(18, 'slava1988p', '\\\\\\', 'vyacheslav88@gmail.com', 'client', 181, 70, 'Sport+Pool', 'Sport', 'Панасюк В\'ячеслав'),
(19, 'niina1nina', '\\\\\\', 'nniinnaa@gmail.com', 'client', 169, 55, 'Sport+Pool', 'Personal', 'Ніна Євгенівна'),
(20, 'polyaaak', '\\\\\\', 'polyaaak@gmail.com', 'client', 185, 69, 'Sport+Pool', 'Fitness', 'Поляк Адріян'),
(21, 'arkark', '\\\\\\', 'arkadiy@gmail.com', 'client', 170, 72, 'Full', 'Personal', 'Ерстенюк Аркадій'),
(22, 'muroynuk', '\\\\\\', 'muryou@gmail.com', 'client', 169, 55, 'Sport', 'Fitness', 'Миронюк Йосип'),
(23, 'kris', '\\\\\\', 'hrustya1995@gmail.com', 'client', 195, 71, 'Sport+Pool', 'Fitness', 'Лучкевич Христя');

--
-- Індекси збережених таблиць
--

--
-- Індекси таблиці `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT для збережених таблиць
--

--
-- AUTO_INCREMENT для таблиці `clients`
--
ALTER TABLE `clients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
