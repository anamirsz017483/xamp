-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 19/11/2025 às 15:43
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `biblioteca`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `acervos`
--

CREATE TABLE `acervos` (
  `Codigo` int(11) NOT NULL,
  `Titulo` varchar(120) DEFAULT NULL,
  `Titulo_2` varchar(120) DEFAULT NULL,
  `Autor` varchar(120) DEFAULT NULL,
  `Outros_Autores` varchar(120) DEFAULT NULL,
  `Edicao` varchar(20) DEFAULT NULL,
  `TipoAcervo` varchar(40) DEFAULT NULL,
  `CodEditora` int(11) DEFAULT NULL,
  `AnoEdicao` int(11) DEFAULT NULL,
  `Origem` int(11) DEFAULT NULL,
  `CodCategoria` int(11) DEFAULT NULL,
  `NumTombo` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `acervos`
--

INSERT INTO `acervos` (`Codigo`, `Titulo`, `Titulo_2`, `Autor`, `Outros_Autores`, `Edicao`, `TipoAcervo`, `CodEditora`, `AnoEdicao`, `Origem`, `CodCategoria`, `NumTombo`) VALUES
(1, 'Dom Casmurro', NULL, 'Machado de Assis', NULL, '1ª', 'Livro', 1, 1899, 1, 1, 1001),
(2, 'Harry Potter', NULL, 'J. K. Rowling', NULL, '2ª', 'Livro', 2, 1997, 1, 5, 1002),
(3, 'It', NULL, 'Stephen King', NULL, '3ª', 'Livro', 3, 1986, 1, 5, 1003),
(4, 'Ensaio sobre a Cegueira', NULL, 'José Saramago', NULL, '1ª', 'Livro', 4, 1995, 1, 1, 1004),
(5, '1984', NULL, 'George Orwell', NULL, '1ª', 'Livro', 5, 1949, 1, 4, 1005);

-- --------------------------------------------------------

--
-- Estrutura para tabela `acervo_autor`
--

CREATE TABLE `acervo_autor` (
  `CodAcervo` int(11) DEFAULT NULL,
  `CodAutor` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `acervo_autor`
--

INSERT INTO `acervo_autor` (`CodAcervo`, `CodAutor`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);

-- --------------------------------------------------------

--
-- Estrutura para tabela `autor`
--

CREATE TABLE `autor` (
  `Codigo` int(11) NOT NULL,
  `Nome` varchar(80) DEFAULT NULL,
  `Nasc_Autor` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `autor`
--

INSERT INTO `autor` (`Codigo`, `Nome`, `Nasc_Autor`) VALUES
(1, 'Machado de Assis', 1839),
(2, 'Jorge Amado', 1912),
(3, ' Clarice Lispector', 1920),
(4, ' Monteiro Lobato', 1822),
(5, 'Cecília Meireles', 1901);

-- --------------------------------------------------------

--
-- Estrutura para tabela `categoria`
--

CREATE TABLE `categoria` (
  `Codigo` int(11) NOT NULL,
  `Descricao` varchar(80) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `categoria`
--

INSERT INTO `categoria` (`Codigo`, `Descricao`) VALUES
(1, 'poesia'),
(2, 'ciencia'),
(3, 'romance'),
(4, 'musica'),
(5, 'Ficção Científica');

-- --------------------------------------------------------

--
-- Estrutura para tabela `clientes`
--

CREATE TABLE `clientes` (
  `Codigo` int(11) NOT NULL,
  `Nome` varchar(80) DEFAULT NULL,
  `Endereco` varchar(120) DEFAULT NULL,
  `Cidade` varchar(50) DEFAULT NULL,
  `Estado` varchar(2) DEFAULT NULL,
  `Telefone` varchar(20) DEFAULT NULL,
  `Observacao` varchar(200) DEFAULT NULL,
  `Situacao` varchar(30) DEFAULT NULL,
  `CodpostCliente` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `clientes`
--

INSERT INTO `clientes` (`Codigo`, `Nome`, `Endereco`, `Cidade`, `Estado`, `Telefone`, `Observacao`, `Situacao`, `CodpostCliente`) VALUES
(1, 'Jose', 'Rua A', 'sorocaba', 'SP', '15128745', '', 'Ativo', 10),
(2, ' Souza', 'Rua B', 'São Paulo', 'SP', '21955555', '', 'Ativo', 11),
(3, 'Carlos ', 'Rua C', 'São Paulo', 'SP', '1199344-7109', '', 'Ativo', 12),
(4, ' Reis', 'Rua D', 'São Paulo', 'SP', '1199566-4207', '', 'Bloqueado', 13),
(5, 'Lucas Melo', 'Rua E', 'São Paulo', 'SP', '11955555555', '', 'Ativo', 14);

-- --------------------------------------------------------

--
-- Estrutura para tabela `editora`
--

CREATE TABLE `editora` (
  `Codigo` int(11) NOT NULL,
  `Descricao` varchar(80) DEFAULT NULL,
  `Telefone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `editora`
--

INSERT INTO `editora` (`Codigo`, `Descricao`, `Telefone`) VALUES
(1, ' Alfa', '(15) 97000-5678'),
(2, ' Beta', '(15) 98000-1234'),
(3, ' Gama', '(15) 99000-0000'),
(4, ' Delta', '(15) 96000-4321'),
(5, ' Omega', '(15) 96000-4321');

-- --------------------------------------------------------

--
-- Estrutura para tabela `emprestimo`
--

CREATE TABLE `emprestimo` (
  `Codigo` int(11) NOT NULL,
  `DataEmp` date DEFAULT NULL,
  `DataDevolucao` date DEFAULT NULL,
  `CodAcervo` int(11) DEFAULT NULL,
  `CodCliente` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `emprestimo`
--

INSERT INTO `emprestimo` (`Codigo`, `DataEmp`, `DataDevolucao`, `CodAcervo`, `CodCliente`) VALUES
(1, '2025-11-19', '2025-12-19', 1, 1),
(2, '2025-10-10', '2025-10-10', 2, 2),
(3, '2025-01-03', '2025-01-13', 3, 3),
(4, '2025-05-06', '2025-05-06', 4, 4),
(5, '2025-02-02', '2025-02-02', 5, 5);

-- --------------------------------------------------------

--
-- Estrutura para tabela `parametrosbiblioteca`
--

CREATE TABLE `parametrosbiblioteca` (
  `Codigo` int(11) NOT NULL,
  `Nome` varchar(80) DEFAULT NULL,
  `Endereco` varchar(120) DEFAULT NULL,
  `Cidade` varchar(50) DEFAULT NULL,
  `Estado` varchar(2) DEFAULT NULL,
  `Pais` varchar(50) DEFAULT NULL,
  `CEP` varchar(12) DEFAULT NULL,
  `Telefone` varchar(20) DEFAULT NULL,
  `Email` varchar(80) DEFAULT NULL,
  `ValorMulta` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `parametrosbiblioteca`
--

INSERT INTO `parametrosbiblioteca` (`Codigo`, `Nome`, `Endereco`, `Cidade`, `Estado`, `Pais`, `CEP`, `Telefone`, `Email`, `ValorMulta`) VALUES
(1, 'Biblioteca Central', 'Rua C, 100', 'São Paulo', 'SP', 'Brasil', '01000-000', '1130000000', 'bibliotecacentral@gmail.com', 2.5),
(2, 'Biblioteca Norte', 'Av A, 200', 'Amapá', 'AP', 'Brasil', '02000-000', '1131111111', 'bibliotecadonorte@gmail.com', 3),
(3, 'Biblioteca Sul', 'Rua C, 300', 'parana', 'PR', 'Brasil', '03000-000', '1132222222', 'bibliotecasul@gmail.com', 2),
(4, 'Biblioteca Leste', 'Av D, 400', 'Rio de Janeiro', 'RJ', 'Brasil', '04000-000', '1133333333', 'bibliotecadoleste@gmail.com', 2.75),
(5, 'Biblioteca Oeste', 'Rua E, 500', 'mato grosso', 'MT', 'Brasil', '05000-000', '1134444444', 'bibliotecaoeste@gmail.com', 3.5);

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `Codigo` int(11) NOT NULL,
  `Nome` varchar(80) DEFAULT NULL,
  `TipoUsuario` varchar(30) DEFAULT NULL,
  `Telefone` varchar(20) DEFAULT NULL,
  `Login` varchar(40) DEFAULT NULL,
  `Senha` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`Codigo`, `Nome`, `TipoUsuario`, `Telefone`, `Login`, `Senha`) VALUES
(1, 'Ana ', 'Administrador', '15687429', 'ana', '123'),
(2, 'Eduardo', 'Bibliotecário', '11789654', 'carlos', '234'),
(3, 'Julia ', 'Atendente', '15996207', 'julia', '345'),
(4, ' Lima', 'Visitante', '15749820', 'lima', '678'),
(5, 'Paula ', 'Administrador', '15996387', 'paula', '910');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `acervos`
--
ALTER TABLE `acervos`
  ADD PRIMARY KEY (`Codigo`);

--
-- Índices de tabela `acervo_autor`
--
ALTER TABLE `acervo_autor`
  ADD PRIMARY KEY (`CodAutor`);

--
-- Índices de tabela `autor`
--
ALTER TABLE `autor`
  ADD PRIMARY KEY (`Codigo`);

--
-- Índices de tabela `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`Codigo`);

--
-- Índices de tabela `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`Codigo`);

--
-- Índices de tabela `editora`
--
ALTER TABLE `editora`
  ADD PRIMARY KEY (`Codigo`);

--
-- Índices de tabela `emprestimo`
--
ALTER TABLE `emprestimo`
  ADD PRIMARY KEY (`Codigo`);

--
-- Índices de tabela `parametrosbiblioteca`
--
ALTER TABLE `parametrosbiblioteca`
  ADD PRIMARY KEY (`Codigo`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`Codigo`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `acervos`
--
ALTER TABLE `acervos`
  MODIFY `Codigo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `autor`
--
ALTER TABLE `autor`
  MODIFY `Codigo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `categoria`
--
ALTER TABLE `categoria`
  MODIFY `Codigo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `clientes`
--
ALTER TABLE `clientes`
  MODIFY `Codigo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `editora`
--
ALTER TABLE `editora`
  MODIFY `Codigo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `emprestimo`
--
ALTER TABLE `emprestimo`
  MODIFY `Codigo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `parametrosbiblioteca`
--
ALTER TABLE `parametrosbiblioteca`
  MODIFY `Codigo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `Codigo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
