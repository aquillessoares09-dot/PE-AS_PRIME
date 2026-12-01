-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 30/11/2026 às 00:04
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `entre_paginas`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `categoria`
--

CREATE TABLE `categoria` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `categoria`
--

INSERT INTO `categoria` (`id`, `nome`, `ativo`) VALUES
(1, 'Literatura', 1),
(2, 'Literatura Fantastica', 1),
(3, 'Educação', 1),
(4, 'Religião', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `cliente`
--

CREATE TABLE `cliente` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `cpf_cnpj` varchar(20) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `endereco` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `cliente`
--

INSERT INTO `cliente` (`id`, `nome`, `cpf_cnpj`, `email`, `endereco`) VALUES
(1, 'Lucas', '452.653.985-77', 'lucas@gmail.com', 'R: luis gomes 90'),
(2, 'Amanda', '874.965.854-99', 'amanda@gmail.com', 'R: Bairro da Luz 30'),
(3, 'Henrique', '478.598.412-99', 'henriqueribeiro@gmail.com', 'R: Caxias da mata 076'),
(4, 'Luisa', '874.598.412-99', 'luisasantos@gmail.com', 'R: Nova Iguaçu 87'),
(5, 'Caio', '758.541.658-70', 'caiocastro@gmail.com', 'R: Ipiranga 03'),
(6, 'Carol', '456.741.963-88', 'carolcastro123@gmail.com', 'R: Paulista 32'),
(7, 'João', '426.874.952-44', 'joaocarlos@gmail.com', 'R: Nova Iorque 76'),
(8, 'Ana', '652.584.966-74', 'anaconda09@gmail.com', 'R: Maranhao 87'),
(9, 'Rita', '474.984.521-99', 'ritasemlee@gmail.com', 'R: Campo Grande 45'),
(10, 'Matheus', '451.487.958-66', 'matheusflor@gmail.com', 'R: Florista 34'),
(18, 'Gustavo de Jesus Souza Emidio', '452.653.985-08', 'Cliente@gmail.com', 'Rua Lúcia Helena, nº 106, Bairro: Valverde, Nova Iguaçu/RJ, CEP: 26290-678'),
(19, 'Bruno Henrique', '2874765643', 'Bruno@gmail.com', 'Rua Lúcia Helena, nº 106, Bairro: Valverde, Nova Iguaçu/RJ, CEP: 26290-678');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cliente_acesso`
--

CREATE TABLE `cliente_acesso` (
  `id_cliente_acesso` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `email_login` varchar(100) NOT NULL,
  `senha_hash` varchar(255) NOT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `cliente_acesso`
--

INSERT INTO `cliente_acesso` (`id_cliente_acesso`, `cliente_id`, `email_login`, `senha_hash`, `ativo`) VALUES
(4, 18, 'Cliente@gmail.com', '$2y$10$lrlrTtFW0QMXuuPnXQ3DjO5BXllVhkhOcu57tiqlUN2sChQI3KY6.', 1),
(5, 19, 'Bruno@gmail.com', '$2y$10$/0DC47C.R41QrR/YD5CzKOVQtvt5pzuxmUZZEGeyMLul4j/NOXksm', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `entrada`
--

CREATE TABLE `entrada` (
  `id_entrada` int(11) NOT NULL,
  `fornecedor_id` int(11) NOT NULL,
  `data` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `entrada`
--

INSERT INTO `entrada` (`id_entrada`, `fornecedor_id`, `data`) VALUES
(1, 2, '2026-10-07'),
(2, 1, '2026-10-07'),
(3, 1, '2026-10-07'),
(4, 1, '2026-10-07'),
(5, 1, '2026-10-07'),
(6, 3, '2026-10-07'),
(7, 3, '2026-10-28'),
(8, 2, '2026-11-06');

-- --------------------------------------------------------

--
-- Estrutura para tabela `estoque`
--

CREATE TABLE `estoque` (
  `id_estoque` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `minimo` int(11) NOT NULL,
  `variacao_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `estoque`
--

INSERT INTO `estoque` (`id_estoque`, `quantidade`, `minimo`, `variacao_id`) VALUES
(1, 999, 3, 1),
(2, 1000, 3, 2),
(3, 997, 3, 3),
(4, 1000, 3, 4),
(5, 1000, 3, 5),
(6, 993, 3, 6),
(7, 1000, 3, 7),
(8, 1000, 3, 8),
(9, 993, 3, 9),
(10, 1000, 3, 10),
(11, 999, 3, 11),
(12, 1000, 3, 12),
(13, 999, 3, 13),
(14, 1000, 3, 14),
(15, 995, 3, 15),
(16, 1000, 3, 16),
(17, 1000, 3, 17),
(18, 1000, 3, 18),
(19, 998, 3, 19),
(20, 1000, 3, 20),
(21, 999, 3, 21),
(22, 993, 3, 22),
(23, 1000, 3, 23),
(24, 1003, 3, 24),
(25, 1000, 3, 25),
(26, 1000, 3, 26),
(27, 1040, 3, 27),
(28, 999, 3, 28),
(29, 1000, 3, 29),
(30, 999, 3, 30),
(31, 999, 3, 31),
(32, 989, 3, 32),
(33, 987, 3, 33),
(34, 985, 3, 34),
(35, 981, 3, 35),
(36, 998, 3, 36);

-- --------------------------------------------------------

--
-- Estrutura para tabela `fornecedor`
--

CREATE TABLE `fornecedor` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `cnpj` varchar(20) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `cep` varchar(9) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `endereco` varchar(255) DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `fornecedor`
--

INSERT INTO `fornecedor` (`id`, `nome`, `cnpj`, `telefone`, `cep`, `email`, `endereco`, `ativo`) VALUES
(1, 'Editora Moderna', '12.345.678/0001-10', '(11)98765-4321', NULL, 'contato@mordena.com', 'R: Das flores 120', 1),
(2, 'Livros Brasil', '23.456.789/0001-20', '(11)97654-3210', NULL, 'vendas@livrosbrasil.com', 'Av. Central 450', 1),
(3, 'Editora Saber', '34.567.890/0001-30', '(11)96534-2109', NULL, 'suporte@editorasaber.com', 'R: Do livro 89', 1),
(4, 'Mundo literario', '45.678.901/0001-40', '(11)95432-1098', NULL, 'contato@mundoliterario.com', 'Av. Paulista 1001', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `genero`
--

CREATE TABLE `genero` (
  `id_genero` int(11) NOT NULL,
  `nome_genero` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `genero`
--

INSERT INTO `genero` (`id_genero`, `nome_genero`) VALUES
(1, 'Terror'),
(2, 'Romance'),
(3, 'Suspense'),
(4, 'Fantasia'),
(5, 'Estudo'),
(6, 'Teologia');

-- --------------------------------------------------------

--
-- Estrutura para tabela `item_entrada`
--

CREATE TABLE `item_entrada` (
  `id_item_entrada` int(11) NOT NULL,
  `entrada_id` int(11) NOT NULL,
  `variacao_id` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `custo_unitario` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `item_entrada`
--

INSERT INTO `item_entrada` (`id_item_entrada`, `entrada_id`, `variacao_id`, `quantidade`, `custo_unitario`) VALUES
(1, 1, 6, 20, 20.00),
(2, 2, 16, 20, 20.00),
(3, 3, 16, 20, 20.00),
(4, 4, 16, 20, 20.00),
(5, 5, 16, 20, 20.00),
(6, 6, 3, 20, 20.00),
(7, 7, 24, 3, 42.00),
(8, 8, 27, 40, 63.00);

-- --------------------------------------------------------

--
-- Estrutura para tabela `item_venda`
--

CREATE TABLE `item_venda` (
  `id_item_venda` int(11) NOT NULL,
  `venda_id` int(11) NOT NULL,
  `variacao_id` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `preco_unitario` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `item_venda`
--

INSERT INTO `item_venda` (`id_item_venda`, `venda_id`, `variacao_id`, `quantidade`, `preco_unitario`) VALUES
(7, 12, 35, 1, 89),
(8, 13, 36, 1, 44),
(9, 13, 34, 1, 42),
(10, 13, 33, 1, 39),
(11, 13, 32, 1, 45),
(12, 13, 35, 1, 89),
(13, 14, 35, 8, 89),
(14, 14, 34, 3, 42),
(15, 14, 22, 1, 64),
(16, 14, 31, 1, 79),
(17, 14, 33, 1, 39),
(18, 14, 15, 1, 55),
(19, 14, 11, 1, 29),
(20, 15, 33, 3, 39),
(21, 15, 32, 1, 45),
(22, 16, 30, 1, 49),
(23, 16, 33, 2, 39),
(24, 16, 34, 1, 42),
(25, 16, 35, 1, 89),
(26, 17, 34, 1, 42),
(30, 19, 33, 1, 39),
(31, 20, 32, 1, 45),
(32, 21, 32, 1, 45),
(33, 21, 33, 1, 39),
(34, 22, 34, 4, 42),
(35, 23, 33, 1, 39),
(36, 24, 34, 1, 42),
(37, 24, 33, 1, 39),
(39, 26, 32, 2, 45),
(40, 27, 6, 5, 47),
(41, 28, 6, 1, 47),
(42, 29, 22, 5, 64),
(43, 30, 6, 1, 47),
(44, 31, 22, 1, 64),
(45, 32, 3, 1, 35),
(46, 33, 35, 1, 89),
(47, 33, 13, 1, 52),
(48, 34, 15, 2, 55),
(49, 34, 19, 1, 59),
(50, 34, 1, 1, 69),
(51, 35, 34, 1, 42),
(52, 36, 3, 1, 35),
(53, 36, 15, 2, 55),
(54, 37, 32, 1, 45),
(55, 38, 21, 1, 44),
(56, 38, 28, 1, 58),
(57, 39, 32, 1, 45),
(58, 40, 35, 1, 89),
(59, 41, 19, 1, 59),
(60, 42, 3, 1, 35),
(61, 42, 34, 2, 42),
(62, 42, 36, 1, 44),
(63, 42, 32, 1, 45),
(64, 43, 32, 1, 45),
(65, 44, 33, 1, 39);

-- --------------------------------------------------------

--
-- Estrutura para tabela `livro`
--

CREATE TABLE `livro` (
  `id_livro` int(11) NOT NULL,
  `titulo` varchar(120) NOT NULL,
  `preco` float NOT NULL,
  `quantidade_estoque` int(11) NOT NULL,
  `id_genero` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `livro`
--

INSERT INTO `livro` (`id_livro`, `titulo`, `preco`, `quantidade_estoque`, `id_genero`) VALUES
(1, 'It: A Coisa', 69, 1000, 1),
(2, 'O Iluminado', 59, 1000, 1),
(3, 'Drácula', 35, 1000, 1),
(4, 'Frankenstein', 32, 1000, 1),
(5, 'Coraline', 39, 1000, 1),
(6, 'A Assombração da Casa da Colina', 47, 1000, 1),
(7, 'Orgulho e Preconceito', 39, 1000, 2),
(8, 'Como Eu Era Antes de Você', 49, 1000, 2),
(9, 'A Culpa é das Estrelas', 42, 1000, 2),
(10, 'É Assim que Acaba', 54, 1000, 2),
(11, 'Dom Casmurro', 29, 1000, 2),
(12, 'O Morro dos Ventos Uivante', 44, 1000, 2),
(13, 'Garota Exemplar', 52, 1000, 3),
(14, 'O Código Da Vinci', 45, 1000, 3),
(15, 'Verity', 55, 1000, 3),
(16, 'A Paciente Silenciosa', 49, 1000, 3),
(17, 'Anjos e Demônios', 46, 1000, 3),
(18, 'Caixa de Pássaros', 41, 1000, 3),
(19, 'Harry Potter e a Pedra Filosofal', 59, 1000, 4),
(20, 'O Hobbit', 48, 1000, 4),
(21, 'Percy Jackson e o Ladrão de Raios', 44, 1000, 4),
(22, 'As Crônicas de Nárnia', 64, 1000, 4),
(23, 'Eragon', 39, 1000, 4),
(24, 'A Bússola de Ouro', 42, 1000, 4),
(25, 'Matemática Básica', 55, 1000, 5),
(26, 'Gramática Completa', 47, 1000, 5),
(27, 'Biologia Moderna', 63, 1000, 5),
(28, 'Física para Iniciantes', 58, 1000, 5),
(29, 'Química Essencial', 61, 1000, 5),
(30, 'História Geral', 49, 1000, 5),
(31, 'Bíblia Sagrada', 79, 1000, 6),
(32, 'Cristianismo Puro e Simples', 45, 1000, 6),
(33, 'O Peregrino', 39, 1000, 6),
(34, 'Uma Vida com Propósitos', 42, 1000, 6),
(35, 'Teologia Sistemática', 89, 1000, 6),
(36, 'O Deus Pródigo', 44, 1000, 6);

-- --------------------------------------------------------

--
-- Estrutura para tabela `movimento_estoque`
--

CREATE TABLE `movimento_estoque` (
  `id_movimento_estoque` int(11) NOT NULL,
  `variacao_id` int(11) NOT NULL,
  `tipo` enum('entrada','saida') NOT NULL DEFAULT 'entrada',
  `quantidade` int(11) NOT NULL,
  `origem` enum('entrada','saida','venda') NOT NULL DEFAULT 'entrada',
  `origem_id` int(11) NOT NULL,
  `data` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `movimento_estoque`
--

INSERT INTO `movimento_estoque` (`id_movimento_estoque`, `variacao_id`, `tipo`, `quantidade`, `origem`, `origem_id`, `data`) VALUES
(1, 1, 'entrada', 3, 'entrada', 11, '2026-05-20'),
(2, 2, 'entrada', 3, 'entrada', 12, '2026-05-20'),
(3, 3, 'entrada', 3, 'entrada', 13, '2026-05-20'),
(4, 4, 'entrada', 3, 'entrada', 14, '2026-05-21'),
(5, 5, 'entrada', 3, 'entrada', 15, '2026-05-21'),
(6, 6, 'entrada', 3, 'entrada', 16, '2026-05-21'),
(7, 7, 'entrada', 3, 'entrada', 17, '2026-05-22'),
(8, 8, 'entrada', 3, 'entrada', 18, '2026-05-22'),
(9, 9, 'entrada', 3, 'entrada', 19, '2026-05-22'),
(10, 10, 'entrada', 3, 'entrada', 20, '2026-05-23'),
(11, 11, 'entrada', 3, 'entrada', 21, '2026-05-23'),
(12, 12, 'entrada', 3, 'entrada', 22, '2026-05-23'),
(13, 13, 'entrada', 3, 'entrada', 23, '2026-05-24'),
(14, 14, 'entrada', 3, 'entrada', 24, '2026-05-24'),
(15, 15, 'entrada', 3, 'entrada', 25, '2026-05-24'),
(16, 16, 'entrada', 3, 'entrada', 26, '2026-05-25'),
(17, 17, 'entrada', 3, 'entrada', 27, '2026-05-25'),
(18, 18, 'entrada', 3, 'entrada', 28, '2026-05-25'),
(19, 19, 'entrada', 3, 'entrada', 29, '2026-05-26'),
(20, 20, 'entrada', 3, 'entrada', 30, '2026-05-26'),
(21, 21, 'entrada', 3, 'entrada', 31, '2026-05-26'),
(22, 22, 'entrada', 3, 'entrada', 32, '2026-05-27'),
(23, 23, 'entrada', 3, 'entrada', 33, '2026-05-27'),
(24, 24, 'entrada', 3, 'entrada', 34, '2026-05-27'),
(25, 25, 'entrada', 3, 'entrada', 35, '2026-05-28'),
(26, 26, 'entrada', 3, 'entrada', 36, '2026-05-28'),
(27, 27, 'entrada', 3, 'entrada', 37, '2026-05-28'),
(28, 28, 'entrada', 3, 'entrada', 38, '2026-05-29'),
(29, 29, 'entrada', 3, 'entrada', 39, '2026-05-29'),
(30, 30, 'entrada', 3, 'entrada', 40, '2026-05-29'),
(31, 31, 'entrada', 3, 'entrada', 41, '2026-05-30'),
(32, 32, 'entrada', 3, 'entrada', 42, '2026-05-30'),
(33, 33, 'entrada', 3, 'entrada', 43, '2026-05-30'),
(34, 34, 'entrada', 3, 'entrada', 44, '2026-05-31'),
(35, 35, 'entrada', 3, 'entrada', 45, '2026-06-01'),
(36, 36, 'entrada', 3, 'entrada', 46, '2026-06-02'),
(37, 6, 'entrada', 20, 'entrada', 1, '2026-10-07'),
(38, 16, 'entrada', 20, 'entrada', 5, '2026-10-07'),
(39, 3, 'entrada', 20, 'entrada', 6, '2026-10-07'),
(40, 35, 'saida', 1, 'venda', 6, '2026-10-28'),
(41, 35, 'saida', 1, 'venda', 7, '2026-10-28'),
(42, 35, 'saida', 1, 'venda', 8, '2026-10-28'),
(43, 35, 'saida', 1, 'venda', 9, '2026-10-28'),
(44, 35, 'saida', 1, 'venda', 10, '2026-10-28'),
(45, 35, 'saida', 1, 'venda', 11, '2026-10-28'),
(46, 35, 'saida', 1, 'venda', 12, '2026-10-28'),
(47, 36, 'saida', 1, 'venda', 13, '2026-10-28'),
(48, 34, 'saida', 1, 'venda', 13, '2026-10-28'),
(49, 33, 'saida', 1, 'venda', 13, '2026-10-28'),
(50, 32, 'saida', 1, 'venda', 13, '2026-10-28'),
(51, 35, 'saida', 1, 'venda', 13, '2026-10-28'),
(52, 35, 'saida', 8, 'venda', 14, '2026-10-28'),
(53, 34, 'saida', 3, 'venda', 14, '2026-10-28'),
(54, 22, 'saida', 1, 'venda', 14, '2026-10-28'),
(55, 31, 'saida', 1, 'venda', 14, '2026-10-28'),
(56, 33, 'saida', 1, 'venda', 14, '2026-10-28'),
(57, 15, 'saida', 1, 'venda', 14, '2026-10-28'),
(58, 11, 'saida', 1, 'venda', 14, '2026-10-28'),
(59, 33, 'saida', 3, 'venda', 15, '2026-10-28'),
(60, 32, 'saida', 1, 'venda', 15, '2026-10-28'),
(61, 30, 'saida', 1, 'venda', 16, '2026-10-28'),
(62, 33, 'saida', 2, 'venda', 16, '2026-10-28'),
(63, 34, 'saida', 1, 'venda', 16, '2026-10-28'),
(64, 35, 'saida', 1, 'venda', 16, '2026-10-28'),
(65, 34, 'saida', 1, 'venda', 17, '2026-10-28'),
(66, 34, 'saida', 1, 'venda', 18, '2026-10-28'),
(67, 33, 'saida', 1, 'venda', 18, '2026-10-28'),
(68, 32, 'saida', 1, 'venda', 18, '2026-10-28'),
(69, 33, 'saida', 1, 'venda', 19, '2026-10-28'),
(70, 32, 'saida', 1, 'venda', 20, '2026-10-28'),
(71, 32, 'saida', 1, 'venda', 21, '2026-10-28'),
(72, 33, 'saida', 1, 'venda', 21, '2026-10-28'),
(73, 34, 'saida', 4, 'venda', 22, '2026-10-28'),
(74, 33, 'saida', 1, 'venda', 23, '2026-10-28'),
(75, 34, 'saida', 1, 'venda', 24, '2026-10-28'),
(76, 33, 'saida', 1, 'venda', 24, '2026-10-28'),
(77, 24, 'entrada', 3, 'entrada', 7, '2026-10-28'),
(78, 9, 'saida', 7, 'venda', 25, '2026-10-28'),
(79, 32, 'saida', 2, 'venda', 26, '2026-10-28'),
(80, 6, 'saida', 5, 'venda', 27, '2026-10-28'),
(81, 6, 'saida', 1, 'venda', 28, '2026-10-28'),
(82, 22, 'saida', 5, 'venda', 29, '2026-10-28'),
(83, 6, 'saida', 1, 'venda', 30, '2026-10-28'),
(84, 22, 'saida', 1, 'venda', 31, '2026-11-06'),
(85, 3, 'saida', 1, 'venda', 32, '2026-11-06'),
(86, 27, 'entrada', 40, 'entrada', 8, '2026-11-06'),
(87, 35, 'saida', 1, 'venda', 33, '2026-11-06'),
(88, 13, 'saida', 1, 'venda', 33, '2026-11-06'),
(89, 15, 'saida', 2, 'venda', 34, '2026-11-06'),
(90, 19, 'saida', 1, 'venda', 34, '2026-11-06'),
(91, 1, 'saida', 1, 'venda', 34, '2026-11-06'),
(92, 34, 'saida', 1, 'venda', 35, '2026-11-06'),
(93, 3, 'saida', 1, 'venda', 36, '2026-11-06'),
(94, 15, 'saida', 2, 'venda', 36, '2026-11-06'),
(95, 32, 'saida', 1, 'venda', 37, '2026-11-06'),
(96, 21, 'saida', 1, 'venda', 38, '2026-11-06'),
(97, 28, 'saida', 1, 'venda', 38, '2026-11-06'),
(98, 32, 'saida', 1, 'venda', 39, '2026-11-09'),
(99, 35, 'saida', 1, 'venda', 40, '2026-11-09'),
(100, 19, 'saida', 1, 'venda', 41, '2026-11-12'),
(101, 3, 'saida', 1, 'venda', 42, '2026-11-12'),
(102, 34, 'saida', 2, 'venda', 42, '2026-11-12'),
(103, 36, 'saida', 1, 'venda', 42, '2026-11-12'),
(104, 32, 'saida', 1, 'venda', 42, '2026-11-12'),
(105, 32, 'saida', 1, 'venda', 43, '2026-11-12'),
(106, 33, 'saida', 1, 'venda', 44, '2026-11-29');

-- --------------------------------------------------------

--
-- Estrutura para tabela `nota_fiscal_venda`
--

CREATE TABLE `nota_fiscal_venda` (
  `id_nota_fiscal` int(11) NOT NULL,
  `venda_id` int(11) NOT NULL,
  `modelo` varchar(10) NOT NULL DEFAULT 'NFCe',
  `serie` varchar(10) NOT NULL DEFAULT '1',
  `numero` varchar(20) NOT NULL,
  `data_emissao` datetime NOT NULL DEFAULT current_timestamp(),
  `valor_total` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `produto`
--

CREATE TABLE `produto` (
  `id` int(11) NOT NULL,
  `categoria_id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `produto`
--

INSERT INTO `produto` (`id`, `categoria_id`, `nome`, `descricao`, `ativo`) VALUES
(1, 1, 'It: A Coisa', 'Livro de terror psicológico', 1),
(2, 1, 'O Iluminado', 'Suspense e terror', 1),
(3, 1, 'Drácula', 'Clássico do terror', 1),
(4, 1, 'Frankenstein', 'Terror e ficção científica.', 1),
(5, 1, 'Coraline', 'Fantasia sombria e terror', 1),
(6, 1, 'A Assombração da Casa da Colina', 'Terror sobrenatural', 1),
(7, 1, 'Orgulho e Preconceito', 'Livro de romance clássico', 1),
(8, 1, 'Como Eu Era Antes de Você', 'Romance contemporâneo', 1),
(9, 1, 'A Culpa é das Estrelas', 'Romance juvenil', 1),
(10, 1, 'É Assim que Acaba', 'Romance dramático', 1),
(11, 1, 'Dom Casmurro', 'Clássico da literatura brasileira', 1),
(12, 1, 'O Morro dos Ventos Uivante', 'Romance clássico inglês', 1),
(13, 1, 'Garota Exemplar', 'Livro de suspense investigativo', 1),
(14, 1, 'O Código Da Vinci', 'Suspense e mistério', 1),
(15, 1, 'Verity', 'Thriller psicológico', 1),
(16, 1, 'A Paciente Silenciosa', 'Suspense psicológico', 1),
(17, 1, 'Anjos e Demônios', 'Mistério e suspense.', 1),
(18, 1, 'Caixa de Pássaros', 'Suspense pós-apocalíptico', 1),
(19, 2, 'Harry Potter e a Pedra Filosofal', 'Fantasia sobre magia', 1),
(20, 2, 'O Hobbit', 'Fantasia medieval', 1),
(21, 2, 'Percy Jackson e o Ladrão de Raios', 'Fantasia mitológica', 1),
(22, 2, 'As Crônicas de Nárnia', 'Série clássica de fantasia', 1),
(23, 2, 'Eragon', 'Fantasia épica', 1),
(24, 2, 'A Bússola de Ouro', 'Fantasia aventureira', 1),
(25, 3, 'Matemática Básica', 'Livro de estudos matemáticos', 1),
(26, 3, 'Gramática Completa', 'Livro de língua portuguesa', 1),
(27, 3, 'Biologia Moderna', 'Livro didático de biologia.', 1),
(28, 3, 'Física para Iniciantes', 'Introdução à física', 1),
(29, 3, 'Química Essencial', 'Livro básico de química', 1),
(30, 3, 'História Geral', 'Livro educacional de história', 1),
(31, 4, 'Bíblia Sagrada', 'Livro sagrado cristão', 1),
(32, 4, 'Cristianismo Puro e Simples', 'Livro cristão de C.S. Lewis', 1),
(33, 4, 'O Peregrino', 'Clássico cristão.', 1),
(34, 4, 'Uma Vida com Propósitos', 'Livro cristão motivacional', 1),
(35, 4, 'Teologia Sistemática', 'Livro acadêmico de teologia', 1),
(36, 4, 'O Deus Pródigo', 'Livro sobre graça e fé', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuario`
--

CREATE TABLE `usuario` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `perfil` enum('admin','vendedor','cliente') NOT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuario`
--

INSERT INTO `usuario` (`id`, `nome`, `email`, `senha`, `perfil`, `ativo`) VALUES
(1, 'Luiza', 'luiza123@gmail.com', '415789', 'vendedor', 1),
(2, 'Brenda', 'brendasilva@gmail.com', '310478', 'vendedor', 1),
(3, 'Flor', 'flor12@gmail.com', '314789', 'vendedor', 1),
(13, 'ianbonitinho', 'ianbonitinho@gmail.com', '$2y$10$dghNb/I5U35Qw2ChLINALeL7IWvNHqkLeoJcjKep1dGCnVmBq3gjC', 'admin', 1),
(14, 'ian', 'ian@gmail.com', '$2y$10$UP372LxZrnS8nYTOIcQEYOrNv9lKplq49Qy5QZn.y7/hhiKt9kEui', 'vendedor', 1),
(15, 'Pablo Marçal', 'pablo@gmail.com', '$2y$10$lS/VxTIA/fbFt3iMaTRpWu0DEVyKozvCSKZ6cHlhyfXM26f/l.JDm', 'vendedor', 1),
(22, 'Gustavo de Jesus Souza Emidio', 'adm@gmail.com', '$2y$10$MkDmgsAkYWHj86uyAZJ32e9EEE9buKIZS3Zqtc4sQZuymBnm3kk7S', 'admin', 1),
(24, 'Gustavo de Jesus Souza Emidio', 'Cliente@gmail.com', '$2y$10$lrlrTtFW0QMXuuPnXQ3DjO5BXllVhkhOcu57tiqlUN2sChQI3KY6.', 'cliente', 1),
(25, 'Bruno Henrique', 'Bruno@gmail.com', '$2y$10$/0DC47C.R41QrR/YD5CzKOVQtvt5pzuxmUZZEGeyMLul4j/NOXksm', 'cliente', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `variacao`
--

CREATE TABLE `variacao` (
  `id_variacao` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `isbn` varchar(20) DEFAULT NULL,
  `formato` varchar(50) DEFAULT NULL,
  `edicao` varchar(50) DEFAULT NULL,
  `preco_custo` float NOT NULL,
  `preco_venda` float NOT NULL,
  `ativo` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `variacao`
--

INSERT INTO `variacao` (`id_variacao`, `produto_id`, `isbn`, `formato`, `edicao`, `preco_custo`, `preco_venda`, `ativo`) VALUES
(1, 1, '9788556510781', 'Capa Dura', '1ª Edição', 45, 69, 1),
(2, 2, '9788581050486', 'Capa Comum', '2ª Edição', 38, 59, 1),
(3, 3, '9788572326975', 'Pocket', 'Clássico', 22, 35, 1),
(4, 4, '9788537814830', 'Capa Comum', '1ª Edição', 20, 32, 1),
(5, 5, '9788551006753', 'Capa Dura', 'Especial', 24, 39, 1),
(6, 6, '9788595083272', 'Capa Comum', '1ª Edição', 29, 47, 1),
(7, 7, '9788535902775', 'Capa Comum', '1ª Edição', 25, 39, 1),
(8, 8, '9788580573290', 'Capa Dura', '2ª Edição', 30, 49, 1),
(9, 9, '9788581634204', 'Pocket', '1ª Edição', 20, 42, 1),
(10, 10, '9786559811397', 'Capa Comum', '3ª Edição', 35, 54, 1),
(11, 11, '9788520932325', 'Capa Comum', '1ª Edição', 18, 29, 1),
(12, 12, '9788533613376', 'Capa Dura', 'Especial', 28, 44, 1),
(13, 13, '9788580572262', 'Capa Comum', '1ª Edição', 33, 52, 1),
(14, 14, '9788575421134', 'Capa Dura', 'Ilustrada', 28, 45, 1),
(15, 15, '9786559813407', 'Capa Comum', '1ª Edição', 35, 55, 1),
(16, 16, '9786555602760', 'Pocket', '2ª Edição', 31, 49, 1),
(17, 17, '9788575421141', 'Capa Comum', 'Especial', 29, 46, 1),
(18, 18, '9788551003394', 'Capa Dura', '1ª Edição', 26, 41, 1),
(19, 19, '9788532511010', 'Capa Dura', 'Especial', 40, 59, 1),
(20, 20, '9788595084743', 'Capa Comum', '1ª Edição', 32, 48, 1),
(21, 21, '9788598078398', 'Pocket', '2ª Edição', 30, 44, 1),
(22, 22, '9788578270692', 'Capa Dura', 'Colecionador', 45, 64, 1),
(23, 23, '9788576830171', 'Capa Comum', '1ª Edição', 25, 39, 1),
(24, 24, '9788576572002', 'Capa Dura', 'Especial', 27, 42, 1),
(25, 25, '9788539900012', 'Capa Comum', 'Atualizada', 36, 55, 1),
(26, 26, '9788539900029', 'Brochura', 'Completa', 30, 47, 1),
(27, 27, '9788539900036', 'Capa Dura', 'Universitaria', 42, 63, 1),
(28, 28, '9788539900043', 'Capa Comum', '1ª Edição', 39, 58, 1),
(29, 29, '9788539900050', 'Brochura', 'Atualizada', 41, 61, 1),
(30, 30, '9788539900067', 'Capa Comum', 'Ensino Medio', 32, 49, 1),
(31, 31, '9788941234561', 'Capa Luxo', 'Almeida', 55, 79, 1),
(32, 32, '9788578608129', 'Capa Comum', '1ª Edição', 28, 45, 1),
(33, 33, '9788573256981', 'Pocket', 'Classico', 22, 39, 1),
(34, 34, '9788578608136', 'Capa Dura', 'Especial', 26, 42, 1),
(35, 35, '9788527505553', 'Capa Dura', 'Academica', 60, 89, 1),
(36, 36, '9788578608143', 'Capa Comum', '1ª Edição', 27, 44, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `venda`
--

CREATE TABLE `venda` (
  `id_venda` int(11) NOT NULL,
  `data` date NOT NULL,
  `valor_total` float NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `forma_pagamento` enum('pix','cartao','dinheiro') DEFAULT NULL,
  `status_pagamento` enum('nao_informado','pendente','aprovado','recusado','cancelado') NOT NULL DEFAULT 'nao_informado',
  `origem_venda` varchar(30) NOT NULL DEFAULT 'administrativa'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `venda`
--

INSERT INTO `venda` (`id_venda`, `data`, `valor_total`, `usuario_id`, `cliente_id`, `forma_pagamento`, `status_pagamento`, `origem_venda`) VALUES
(7, '2026-10-28', 89, 24, 18, 'pix', 'aprovado', 'administrativa'),
(8, '2026-10-28', 89, 24, 18, 'pix', 'aprovado', 'administrativa'),
(9, '2026-10-28', 89, 24, 18, 'cartao', 'aprovado', 'administrativa'),
(10, '2026-10-28', 89, 24, 18, 'dinheiro', 'aprovado', 'administrativa'),
(11, '2026-10-28', 89, 24, 18, 'pix', 'aprovado', 'administrativa'),
(12, '2026-10-28', 89, 24, 18, 'pix', 'aprovado', 'administrativa'),
(13, '2026-10-28', 259, 24, 18, 'cartao', 'aprovado', 'administrativa'),
(14, '2026-10-28', 1104, 24, 18, 'pix', 'aprovado', 'administrativa'),
(15, '2026-10-28', 162, 24, 18, 'pix', 'aprovado', 'administrativa'),
(16, '2026-10-28', 258, 24, 18, 'pix', 'aprovado', 'administrativa'),
(17, '2026-10-28', 42, 24, 18, 'pix', 'aprovado', 'administrativa'),
(18, '2026-10-28', 126, 24, 18, 'cartao', 'aprovado', 'administrativa'),
(19, '2026-10-28', 39, 24, 18, 'pix', 'aprovado', 'administrativa'),
(20, '2026-10-28', 45, 24, 18, 'dinheiro', 'aprovado', 'administrativa'),
(21, '2026-10-28', 84, 24, 18, 'pix', 'aprovado', 'administrativa'),
(22, '2026-10-28', 168, 24, 18, 'pix', 'aprovado', 'administrativa'),
(23, '2026-10-28', 39, 24, 18, 'pix', 'aprovado', 'administrativa'),
(24, '2026-10-28', 81, 24, 18, 'pix', 'aprovado', 'administrativa'),
(26, '2026-10-28', 90, 24, 18, 'pix', 'aprovado', 'administrativa'),
(27, '2026-10-28', 235, 22, 18, 'cartao', 'aprovado', 'administrativa'),
(28, '2026-10-28', 47, 22, 18, 'pix', 'aprovado', 'administrativa'),
(29, '2026-10-28', 320, 22, 18, 'pix', 'aprovado', 'administrativa'),
(30, '2026-10-28', 47, 22, 18, 'pix', 'aprovado', 'administrativa'),
(31, '2026-11-06', 64, 24, 18, 'pix', 'aprovado', 'administrativa'),
(32, '2026-11-06', 35, 22, 8, 'pix', 'aprovado', 'administrativa'),
(33, '2026-11-06', 141, 24, 18, 'pix', 'aprovado', 'administrativa'),
(34, '2026-11-06', 238, 24, 18, 'pix', 'aprovado', 'administrativa'),
(35, '2026-11-06', 42, 24, 18, 'cartao', 'aprovado', 'administrativa'),
(36, '2026-11-06', 145, 24, 18, 'pix', 'aprovado', 'administrativa'),
(37, '2026-11-06', 45, 24, 18, 'pix', 'aprovado', 'administrativa'),
(38, '2026-11-06', 102, 24, 18, 'pix', 'aprovado', 'administrativa'),
(39, '2026-11-09', 45, 24, 18, 'pix', 'aprovado', 'administrativa'),
(40, '2026-11-09', 89, 25, 19, 'pix', 'aprovado', 'administrativa'),
(41, '2026-11-12', 59, 24, 18, 'pix', 'aprovado', 'administrativa'),
(42, '2026-11-12', 208, 24, 18, 'cartao', 'aprovado', 'administrativa'),
(43, '2026-11-12', 45, 24, 18, 'pix', 'aprovado', 'administrativa'),
(44, '2026-11-29', 39, 24, 18, 'pix', 'aprovado', 'administrativa');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `cliente_acesso`
--
ALTER TABLE `cliente_acesso`
  ADD PRIMARY KEY (`id_cliente_acesso`),
  ADD UNIQUE KEY `uq_cliente_acesso_cliente` (`cliente_id`),
  ADD UNIQUE KEY `uq_cliente_acesso_email` (`email_login`);

--
-- Índices de tabela `entrada`
--
ALTER TABLE `entrada`
  ADD PRIMARY KEY (`id_entrada`),
  ADD KEY `fk_entrada_fornecedor` (`fornecedor_id`);

--
-- Índices de tabela `estoque`
--
ALTER TABLE `estoque`
  ADD PRIMARY KEY (`id_estoque`);

--
-- Índices de tabela `fornecedor`
--
ALTER TABLE `fornecedor`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `genero`
--
ALTER TABLE `genero`
  ADD PRIMARY KEY (`id_genero`);

--
-- Índices de tabela `item_entrada`
--
ALTER TABLE `item_entrada`
  ADD PRIMARY KEY (`id_item_entrada`),
  ADD KEY `fk_item_entrada` (`entrada_id`),
  ADD KEY `fk_item_variacao` (`variacao_id`);

--
-- Índices de tabela `item_venda`
--
ALTER TABLE `item_venda`
  ADD PRIMARY KEY (`id_item_venda`),
  ADD KEY `idx_item_venda_venda` (`venda_id`),
  ADD KEY `idx_item_venda_variacao` (`variacao_id`);

--
-- Índices de tabela `livro`
--
ALTER TABLE `livro`
  ADD PRIMARY KEY (`id_livro`);

--
-- Índices de tabela `movimento_estoque`
--
ALTER TABLE `movimento_estoque`
  ADD PRIMARY KEY (`id_movimento_estoque`);

--
-- Índices de tabela `nota_fiscal_venda`
--
ALTER TABLE `nota_fiscal_venda`
  ADD PRIMARY KEY (`id_nota_fiscal`),
  ADD UNIQUE KEY `uq_nota_venda` (`venda_id`),
  ADD UNIQUE KEY `uq_nota_numero` (`modelo`,`serie`,`numero`);

--
-- Índices de tabela `produto`
--
ALTER TABLE `produto`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_produto_categoria` (`categoria_id`);

--
-- Índices de tabela `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `variacao`
--
ALTER TABLE `variacao`
  ADD PRIMARY KEY (`id_variacao`);

--
-- Índices de tabela `venda`
--
ALTER TABLE `venda`
  ADD PRIMARY KEY (`id_venda`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `categoria`
--
ALTER TABLE `categoria`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `cliente`
--
ALTER TABLE `cliente`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de tabela `cliente_acesso`
--
ALTER TABLE `cliente_acesso`
  MODIFY `id_cliente_acesso` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `entrada`
--
ALTER TABLE `entrada`
  MODIFY `id_entrada` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `fornecedor`
--
ALTER TABLE `fornecedor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `item_entrada`
--
ALTER TABLE `item_entrada`
  MODIFY `id_item_entrada` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `item_venda`
--
ALTER TABLE `item_venda`
  MODIFY `id_item_venda` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT de tabela `movimento_estoque`
--
ALTER TABLE `movimento_estoque`
  MODIFY `id_movimento_estoque` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=107;

--
-- AUTO_INCREMENT de tabela `nota_fiscal_venda`
--
ALTER TABLE `nota_fiscal_venda`
  MODIFY `id_nota_fiscal` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produto`
--
ALTER TABLE `produto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT de tabela `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de tabela `venda`
--
ALTER TABLE `venda`
  MODIFY `id_venda` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `cliente_acesso`
--
ALTER TABLE `cliente_acesso`
  ADD CONSTRAINT `fk_cliente_acesso_cliente` FOREIGN KEY (`cliente_id`) REFERENCES `cliente` (`id`);

--
-- Restrições para tabelas `entrada`
--
ALTER TABLE `entrada`
  ADD CONSTRAINT `fk_entrada_fornecedor` FOREIGN KEY (`fornecedor_id`) REFERENCES `fornecedor` (`id`);

--
-- Restrições para tabelas `item_entrada`
--
ALTER TABLE `item_entrada`
  ADD CONSTRAINT `fk_item_entrada` FOREIGN KEY (`entrada_id`) REFERENCES `entrada` (`id_entrada`),
  ADD CONSTRAINT `fk_item_variacao` FOREIGN KEY (`variacao_id`) REFERENCES `variacao` (`id_variacao`);

--
-- Restrições para tabelas `item_venda`
--
ALTER TABLE `item_venda`
  ADD CONSTRAINT `fk_item_venda_variacao` FOREIGN KEY (`variacao_id`) REFERENCES `variacao` (`id_variacao`),
  ADD CONSTRAINT `fk_item_venda_venda` FOREIGN KEY (`venda_id`) REFERENCES `venda` (`id_venda`);

--
-- Restrições para tabelas `nota_fiscal_venda`
--
ALTER TABLE `nota_fiscal_venda`
  ADD CONSTRAINT `fk_nota_venda` FOREIGN KEY (`venda_id`) REFERENCES `venda` (`id_venda`);

--
-- Restrições para tabelas `produto`
--
ALTER TABLE `produto`
  ADD CONSTRAINT `fk_produto_categoria` FOREIGN KEY (`categoria_id`) REFERENCES `categoria` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
