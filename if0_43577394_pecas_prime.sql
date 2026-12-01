-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: sql104.infinityfree.com
-- Tempo de geração: 30/11/2026 às 19:52
-- Versão do servidor: 11.4.14-MariaDB
-- Versão do PHP: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `if0_43577394_pecas_prime`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(1, 'Motor'),
(2, 'Freios'),
(3, 'Suspensão'),
(4, 'Elétrica'),
(5, 'Filtros'),
(6, 'Óleos e Fluidos'),
(7, 'Acessórios');

-- --------------------------------------------------------

--
-- Estrutura para tabela `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `total` decimal(10,2) NOT NULL,
  `payment` varchar(20) NOT NULL DEFAULT 'pix',
  `status` varchar(20) NOT NULL DEFAULT 'aguardando pagamento',
  `address` varchar(250) DEFAULT '',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `total`, `payment`, `status`, `address`, `created_at`) VALUES
(1, 5, '859.60', 'pix', 'pago', '', '2026-11-30 20:10:15'),
(2, 6, '279.80', 'pix', 'pago', '', '2026-11-30 20:11:55'),
(3, 7, '2988.45', 'cartao', 'aguardando pagamento', '', '2026-11-30 20:20:20'),
(4, 8, '818.06', 'pix', 'aguardando pagamento', '', '2026-11-30 20:27:07'),
(5, 2, '818.06', 'pix', 'aguardando pagamento', '', '2026-12-01 00:10:26');

-- --------------------------------------------------------

--
-- Estrutura para tabela `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `qty` int(11) NOT NULL DEFAULT 1,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `qty`, `price`) VALUES
(10, 1, 15, 1, '100.00'),
(11, 1, 1, 4, '189.90'),
(12, 2, 9, 2, '139.90'),
(13, 3, 19, 1, '2988.45'),
(14, 4, 20, 1, '818.06'),
(15, 5, 20, 1, '818.06');

-- --------------------------------------------------------

--
-- Estrutura para tabela `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(160) NOT NULL,
  `description` text DEFAULT NULL,
  `specs` text DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `brand` varchar(80) DEFAULT '',
  `price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `old_price` decimal(10,2) DEFAULT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `sales` int(11) NOT NULL DEFAULT 0,
  `rating` decimal(2,1) NOT NULL DEFAULT 5.0,
  `rating_count` int(11) NOT NULL DEFAULT 0,
  `free_shipping` tinyint(1) NOT NULL DEFAULT 0,
  `featured` tinyint(1) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `products`
--

INSERT INTO `products` (`id`, `name`, `description`, `specs`, `category_id`, `brand`, `price`, `old_price`, `stock`, `sales`, `rating`, `rating_count`, `free_shipping`, `featured`, `image`) VALUES
(1, 'Pastilha de Freio Dianteira Cerâmica', 'Pastilha cerâmica de alta performance, frenagem silenciosa e menor desgaste do disco. Aprovada pelas principais montadoras.', 'Posição: dianteira|Material: cerâmica|Conteúdo: 4 pastilhas', 2, 'Bosch', '189.90', '249.90', 96, 4, '4.8', 215, 1, 1, 'prod_1.jpeg'),
(2, 'Disco de Freio Ventilado', 'Disco ventilado com tratamento antiferrugem, excelente dissipação de calor para frenagens seguras e consistentes.', 'Diâmetro: 256mm|Tipo: ventilado|Par de discos', 2, 'Fremax', '289.00', '359.00', 99, 1, '4.7', 98, 1, 1, 'prod_2.jpeg'),
(9, 'Vela de Ignição Iridium (Jogo 4 pcs)', 'Jogo de velas de iridium com centelha mais forte, motor mais econômico e partida instantânea.', 'Eletrodo: iridium|Conteúdo: 4 velas|Gap: 0,8mm', 1, 'NGK', '139.90', '179.90', 97, 3, '4.9', 388, 1, 1, 'prod_9.webp'),
(15, 'Farol LED 6000K Par', 'Kit farol LED 6000K luz branca pura, visão noturna cristalina e instalação plug and play.', 'Temperatura: 6000K|Fluxo: 8000lm|Par de faróis', 4, 'Hella', '100.00', NULL, 96, 4, '4.7', 133, 1, 0, 'prod_15.webp'),
(17, 'Jogo de Tapetes de Borracha', 'Jogo de tapetes universais de borracha de alta resistência, proteção total contra água e sujeira.', 'Material: borracha|Conteúdo: 4 peças|Universal', 7, 'Cromoplast', '79.90', '99.90', 99, 1, '4.4', 118, 1, 0, 'prod_17.jpeg'),
(18, 'Kit de Calotas 14\" (4 peças)', 'Kit de calotas resistentes em ABS com fixação por presilha, acabamento premium para seu carro.', 'Aro: 14\"|Material: ABS|Conteúdo: 4 calotas', 7, 'Plauto', '69.90', NULL, 100, 0, '4.3', 92, 1, 0, 'prod_18.webp'),
(19, 'JOGO DE RODA TIGUAN 2020', '', 'REPLICA KR 17X7 HIPER PRATA 5X100 ET 38', 7, 'VW', '2988.45', NULL, 11, 1, '5.0', 0, 1, 0, 'prod_19.jpg'),
(20, 'Kit Suspensão Rosca', '', 'completo slim gol/voyage G5 G6 G7 G8', 3, 'elo', '818.06', NULL, 28, 2, '5.0', 0, 1, 1, 'prod_20.jpeg');

-- --------------------------------------------------------

--
-- Estrutura para tabela `questions`
--

CREATE TABLE `questions` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `question` text NOT NULL,
  `answer` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `stars` tinyint(4) NOT NULL DEFAULT 5,
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `reviews`
--

INSERT INTO `reviews` (`id`, `product_id`, `user_id`, `stars`, `comment`, `created_at`) VALUES
(3, 1, NULL, 5, 'Frenagem perfeita e sem ruído nenhum.', '2026-10-05 23:36:22');

-- --------------------------------------------------------

--
-- Estrutura para tabela `stock_entries`
--

CREATE TABLE `stock_entries` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `supplier_id` int(11) DEFAULT NULL,
  `qty` int(11) NOT NULL,
  `unit_cost` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `suppliers`
--

CREATE TABLE `suppliers` (
  `id` int(11) NOT NULL,
  `name` varchar(120) NOT NULL,
  `phone` varchar(40) DEFAULT '',
  `email` varchar(120) DEFAULT '',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(120) NOT NULL,
  `email` varchar(160) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(30) DEFAULT '',
  `address` varchar(200) DEFAULT '',
  `city` varchar(80) DEFAULT '',
  `state` varchar(2) DEFAULT '',
  `zip` varchar(10) DEFAULT '',
  `is_admin` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `phone`, `address`, `city`, `state`, `zip`, `is_admin`, `created_at`) VALUES
(2, 'AQUILLES SOARES DE ANDRADE', 'aquillessoares09@gmail.com', '$2y$10$ZfBUiFi/v5ipRv0iFhY0nOUWCzIFfsXxOmOUXUVCecb5SmIA/nMbK', '21965842955', 'Manoel Luís Neto', 'Nova Iguaçu', 'RJ', '26290825', 1, '2026-10-06 00:13:00'),
(3, 'comprador', 'comprador@gmail.com', '$2y$10$GPf9IrSLd0qDe/h2dpfxpe5H5/xPLn1n9sizICViJpuQw88kshzY.', '21123451234', 'rio de janeiro 94', 'Nova Iguaçu', 'RJ', '26291233', 0, '2026-10-06 20:32:46'),
(4, 'gustavo de jesus', 'gustavoemidio99@gmail.com', '$2y$12$gsDDHGI.6bxVDd2x8aB2/evXa3WRGyzkF5wQYUvvNMiBpnd1BFVUO', '(21) 98875-0397', 'Rua Lúcia Helena, 106', 'Nova Iguaçu', 'RJ', '26290-678', 0, '2026-11-30 20:00:54'),
(5, 'Maria', 'maria@gmail.com', '$2y$12$.hJ2jipmTe5YWh/VLtxvVOfHUVyX3ojo2Ma5s3SvxLKVB77C/6t1W', '21123451234', 'Rua Manuel Luiz Neto, 108', 'Nova Iguaçu', 'RJ', '26290-825', 0, '2026-11-30 20:09:42'),
(6, 'Renato', 'Renato@gmail.com', '$2y$12$DYTBtTOHgt45rTBUx1R2IO/RTpTpAM5rCtxsLk/juHteSWwfbq2Bu', '21123451234', 'Rua Manuel Luiz Neto, 108', 'Nova Iguaçu', 'RJ', '26290-825', 0, '2026-11-30 20:11:35'),
(7, 'Kleber', 'klber@gmail.com', '$2y$12$JeOudyTDTRAIGD.PWg5jh.7w05t212zHPi7TVLmFIYmBFlqP7WVHe', '21123451234', 'Rua Manuel Luiz Neto, 108', 'Nova Iguaçu', 'RJ', '26290-825', 0, '2026-11-30 20:12:43'),
(8, 'Rafael', 'rafa@gmail.com', '$2y$12$HXQx/WMOFHj4Uxw5dD4uOOHIronWtPdLRnk7Rb.EZZiu5R1lwyktq', '21123451234', 'Rua Manuel Luiz Neto, 108', 'Nova Iguaçu', 'RJ', '26290-825', 0, '2026-11-30 20:26:51');

--
-- Índices de tabelas apagadas
--

--
-- Índices de tabela `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Índices de tabela `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Índices de tabela `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Índices de tabela `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Índices de tabela `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Índices de tabela `stock_entries`
--
ALTER TABLE `stock_entries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `supplier_id` (`supplier_id`);

--
-- Índices de tabela `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT de tabelas apagadas
--

--
-- AUTO_INCREMENT de tabela `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de tabela `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de tabela `questions`
--
ALTER TABLE `questions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `stock_entries`
--
ALTER TABLE `stock_entries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Restrições para dumps de tabelas
--

--
-- Restrições para tabelas `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Restrições para tabelas `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Restrições para tabelas `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Restrições para tabelas `questions`
--
ALTER TABLE `questions`
  ADD CONSTRAINT `questions_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `questions_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Restrições para tabelas `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Restrições para tabelas `stock_entries`
--
ALTER TABLE `stock_entries`
  ADD CONSTRAINT `stock_entries_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `stock_entries_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
