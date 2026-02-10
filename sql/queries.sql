USE OficinaDB;

-- 1️⃣ Recuperação simples (SELECT)
-- Listar todos os clientes
SELECT * FROM Cliente;


-- 2️⃣ Filtro com WHERE
-- Veículos do cliente Carlos
SELECT * FROM Veiculo
WHERE cliente_id = 1;


-- 3️⃣ JOIN entre tabelas
-- Mostrar ordens de serviço com nome do cliente e veículo
SELECT os.id AS ordem,
       c.nome AS cliente,
       v.modelo,
       os.status,
       os.valor_total
FROM OrdemServico os
JOIN Veiculo v ON os.veiculo_id = v.id
JOIN Cliente c ON v.cliente_id = c.id;


-- 4️⃣ Atributo derivado (cálculo)
-- Calcular valor total gasto em peças por ordem
SELECT op.ordem_id,
       SUM(op.quantidade * op.preco) AS total_pecas
FROM OS_Peca op
GROUP BY op.ordem_id;


-- 5️⃣ ORDER BY
-- Ordens de serviço ordenadas pelo maior valor
SELECT * FROM OrdemServico
ORDER BY valor_total DESC;


-- 6️⃣ GROUP BY + HAVING
-- Clientes que possuem mais de uma ordem de serviço
SELECT c.nome,
       COUNT(os.id) AS total_ordens
FROM OrdemServico os
JOIN Veiculo v ON os.veiculo_id = v.id
JOIN Cliente c ON v.cliente_id = c.id
GROUP BY c.nome
HAVING total_ordens > 1;


-- 7️⃣ JOIN complexo (6 tabelas)
-- Relatório completo da ordem
SELECT c.nome AS cliente,
       v.modelo AS veiculo,
       m.nome AS mecanico,
       s.descricao AS servico,
       p.nome AS peca
FROM OrdemServico os
JOIN Veiculo v ON os.veiculo_id = v.id
JOIN Cliente c ON v.cliente_id = c.id
JOIN Mecanico m ON os.mecanico_id = m.id
LEFT JOIN OS_Servico oss ON oss.ordem_id = os.id
LEFT JOIN Servico s ON s.id = oss.servico_id
LEFT JOIN OS_Peca op ON op.ordem_id = os.id
LEFT JOIN Peca p ON p.id = op.peca_id;


-- 8️⃣ Quanto cada cliente já gastou na oficina (atributo derivado + JOIN)
SELECT c.nome,
       SUM(os.valor_total) AS total_gasto
FROM OrdemServico os
JOIN Veiculo v ON os.veiculo_id = v.id
JOIN Cliente c ON v.cliente_id = c.id
GROUP BY c.nome
ORDER BY total_gasto DESC;


-- 9️⃣ Serviços mais realizados
SELECT s.descricao,
       COUNT(oss.servico_id) AS vezes_realizado
FROM OS_Servico oss
JOIN Servico s ON s.id = oss.servico_id
GROUP BY s.descricao
ORDER BY vezes_realizado DESC;
