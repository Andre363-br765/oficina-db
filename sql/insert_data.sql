USE OficinaDB;

-- ----------------------------
-- Clientes
-- ----------------------------
INSERT INTO Cliente (nome, telefone, email) VALUES
('Carlos Silva', '11999999999', 'carlos@email.com'),
('Ana Souza', '11888888888', 'ana@email.com');

-- ----------------------------
-- Veículos
-- ----------------------------
INSERT INTO Veiculo (cliente_id, placa, modelo, marca, ano) VALUES
(1, 'ABC1234', 'Civic', 'Honda', 2018),
(1, 'XYZ9876', 'Corolla', 'Toyota', 2020),
(2, 'JKL4567', 'Gol', 'Volkswagen', 2015);

-- ----------------------------
-- Mecânicos
-- ----------------------------
INSERT INTO Mecanico (nome, especialidade) VALUES
('João Mecânico', 'Motor'),
('Pedro Mecânico', 'Freios');

-- ----------------------------
-- Serviços
-- ----------------------------
INSERT INTO Servico (descricao, valor) VALUES
('Troca de óleo', 150.00),
('Troca de pastilha de freio', 300.00),
('Alinhamento e balanceamento', 120.00);

-- ----------------------------
-- Peças
-- ----------------------------
INSERT INTO Peca (nome, preco, estoque) VALUES
('Óleo 5W30', 50.00, 100),
('Pastilha de freio', 80.00, 50),
('Filtro de óleo', 30.00, 80);

-- ----------------------------
-- Ordens de Serviço
-- ----------------------------
INSERT INTO OrdemServico (veiculo_id, mecanico_id, status, valor_total) VALUES
(1, 1, 'Finalizada', 280.00),
(2, 2, 'Em andamento', 380.00),
(3, 1, 'Finalizada', 200.00);

-- ----------------------------
-- Serviços nas OS
-- ----------------------------
INSERT INTO OS_Servico (ordem_id, servico_id, quantidade, preco) VALUES
(1, 1, 1, 150.00),
(1, 3, 1, 120.00),
(2, 2, 1, 300.00),
(3, 1, 1, 150.00);

-- ----------------------------
-- Peças nas OS
-- ----------------------------
INSERT INTO OS_Peca (ordem_id, peca_id, quantidade, preco) VALUES
(1, 1, 1, 50.00),
(1, 3, 1, 30.00),
(2, 2, 1, 80.00),
(3, 1, 1, 50.00);
