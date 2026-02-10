CREATE DATABASE IF NOT EXISTS OficinaDB;
USE OficinaDB;

-- ----------------------------
-- Tabela Cliente
-- ----------------------------
CREATE TABLE Cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(100)
);

-- ----------------------------
-- Tabela Veiculo
-- ----------------------------
CREATE TABLE Veiculo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    placa VARCHAR(10) UNIQUE NOT NULL,
    modelo VARCHAR(50),
    marca VARCHAR(50),
    ano INT,
    FOREIGN KEY (cliente_id) REFERENCES Cliente(id)
);

-- ----------------------------
-- Tabela Mecanico
-- ----------------------------
CREATE TABLE Mecanico (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    especialidade VARCHAR(100)
);

-- ----------------------------
-- Tabela Ordem de Serviço
-- ----------------------------
CREATE TABLE OrdemServico (
    id INT AUTO_INCREMENT PRIMARY KEY,
    veiculo_id INT NOT NULL,
    mecanico_id INT NOT NULL,
    data_abertura DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'Aberta',
    valor_total DECIMAL(10,2),
    FOREIGN KEY (veiculo_id) REFERENCES Veiculo(id),
    FOREIGN KEY (mecanico_id) REFERENCES Mecanico(id)
);

-- ----------------------------
-- Tabela Serviço
-- ----------------------------
CREATE TABLE Servico (
    id INT AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(200) NOT NULL,
    valor DECIMAL(10,2) NOT NULL
);

-- ----------------------------
-- Tabela Peça
-- ----------------------------
CREATE TABLE Peca (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT DEFAULT 0
);

-- ----------------------------
-- Tabela OS_Servico (N:N)
-- ----------------------------
CREATE TABLE OS_Servico (
    ordem_id INT,
    servico_id INT,
    quantidade INT DEFAULT 1,
    preco DECIMAL(10,2),
    PRIMARY KEY (ordem_id, servico_id),
    FOREIGN KEY (ordem_id) REFERENCES OrdemServico(id),
    FOREIGN KEY (servico_id) REFERENCES Servico(id)
);

-- ----------------------------
-- Tabela OS_Peca (N:N)
-- ----------------------------
CREATE TABLE OS_Peca (
    ordem_id INT,
    peca_id INT,
    quantidade INT DEFAULT 1,
    preco DECIMAL(10,2),
    PRIMARY KEY (ordem_id, peca_id),
    FOREIGN KEY (ordem_id) REFERENCES OrdemServico(id),
    FOREIGN KEY (peca_id) REFERENCES Peca(id)
);
