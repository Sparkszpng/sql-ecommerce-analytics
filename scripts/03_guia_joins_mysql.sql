-- ============================================================================
-- 03. GUIA PRÁTICO DE JOINS NO MYSQL
-- Demonstra INNER JOIN, USING, Self JOIN, LEFT JOIN, Antijunção,
-- RIGHT JOIN e simulação de FULL OUTER JOIN com UNION.
-- ============================================================================

DROP DATABASE IF EXISTS loja_exemplo;
CREATE DATABASE loja_exemplo
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE loja_exemplo;

-- ----------------------------------------------------------------------------
-- Schema
-- ----------------------------------------------------------------------------

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cidade VARCHAR(50)
) ENGINE = InnoDB;

CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    data_pedido DATE NOT NULL,
    valor_total DECIMAL(10, 2),
    CONSTRAINT fk_pedidos_clientes
        FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
) ENGINE = InnoDB;

CREATE TABLE produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    preco DECIMAL(10, 2) NOT NULL
) ENGINE = InnoDB;

CREATE TABLE pedido_itens (
    id_pedido INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (id_pedido, id_produto),
    CONSTRAINT fk_itens_pedidos
        FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido),
    CONSTRAINT fk_itens_produtos
        FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
) ENGINE = InnoDB;

CREATE TABLE funcionarios (
    id_funcionario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    id_gerente INT NULL,
    CONSTRAINT fk_func_gerente
        FOREIGN KEY (id_gerente) REFERENCES funcionarios(id_funcionario)
) ENGINE = InnoDB;

-- ----------------------------------------------------------------------------
-- Dados de exemplo
-- ----------------------------------------------------------------------------

INSERT INTO clientes (nome, cidade) VALUES
('Ana Silva', 'São Paulo'),
('Bruno Costa', 'Rio de Janeiro'),
('Carla Dias', 'Belo Horizonte'),
('Daniel Souza', 'Curitiba'); -- Cliente sem pedidos

INSERT INTO pedidos (id_cliente, data_pedido, valor_total) VALUES
(1, '2026-01-10', 350.00),
(1, '2026-02-15', 120.00),
(2, '2026-02-20', 80.00),
(3, '2026-03-01', 500.00);

INSERT INTO produtos (nome_produto, categoria, preco) VALUES
('Teclado Mecânico', 'Periféricos', 250.00),
('Mouse Sem Fio', 'Periféricos', 100.00),
('Monitor 24pol', 'Monitores', 800.00),
('Headset Gamer', 'Periféricos', 180.00); -- Produto sem vendas

INSERT INTO pedido_itens (id_pedido, id_produto, quantidade, preco_unitario) VALUES
(1, 1, 1, 250.00),
(1, 2, 1, 100.00),
(2, 2, 1, 120.00),
(3, 1, 2, 250.00);

INSERT INTO funcionarios (nome, id_gerente) VALUES
('Carlos Diretor', NULL),
('Mariana Gerente', 1),
('Pedro Analista', 2),
('Juliana Assistente', 2);

-- ----------------------------------------------------------------------------
-- 1. Variações de INNER JOIN
-- ----------------------------------------------------------------------------

-- 1.1 INNER JOIN padrão com ON
SELECT
    c.id_cliente,
    c.nome AS cliente,
    p.id_pedido,
    p.data_pedido,
    p.valor_total
FROM clientes c
INNER JOIN pedidos p ON c.id_cliente = p.id_cliente;

-- 1.2 INNER JOIN simplificado com USING (colunas com mesmo nome)
SELECT
    c.id_cliente,
    c.nome AS cliente,
    p.id_pedido,
    p.data_pedido
FROM clientes c
INNER JOIN pedidos p USING (id_cliente);

-- 1.3 INNER JOIN múltiplo (4 tabelas)
SELECT
    c.nome AS cliente,
    p.id_pedido,
    pr.nome_produto,
    pi.quantidade,
    pi.preco_unitario
FROM clientes c
INNER JOIN pedidos p ON c.id_cliente = p.id_cliente
INNER JOIN pedido_itens pi ON p.id_pedido = pi.id_pedido
INNER JOIN produtos pr ON pi.id_produto = pr.id_produto;

-- 1.4 INNER JOIN com condição extra no ON
SELECT
    c.nome,
    p.id_pedido,
    p.valor_total
FROM clientes c
INNER JOIN pedidos p
    ON c.id_cliente = p.id_cliente
    AND p.valor_total > 200.00;

-- 1.5 Self JOIN (hierarquia colaborador -> gerente)
SELECT
    f.nome AS colaborador,
    g.nome AS gerente_responsavel
FROM funcionarios f
INNER JOIN funcionarios g ON f.id_gerente = g.id_funcionario;

-- 1.6 INNER JOIN com agregação (GROUP BY)
SELECT
    c.nome AS cliente,
    COUNT(p.id_pedido) AS total_pedidos,
    SUM(p.valor_total) AS total_gasto
FROM clientes c
INNER JOIN pedidos p ON c.id_cliente = p.id_cliente
GROUP BY c.id_cliente, c.nome;

-- ----------------------------------------------------------------------------
-- 2. LEFT JOIN e Antijunção
-- ----------------------------------------------------------------------------

-- 2.1 Todos os clientes (com ou sem pedidos)
SELECT
    c.id_cliente,
    c.nome AS cliente,
    p.id_pedido,
    p.valor_total
FROM clientes c
LEFT JOIN pedidos p ON c.id_cliente = p.id_cliente;

-- 2.2 Antijunção: clientes sem nenhum pedido registrado
SELECT
    c.id_cliente,
    c.nome AS cliente
FROM clientes c
LEFT JOIN pedidos p ON c.id_cliente = p.id_cliente
WHERE p.id_pedido IS NULL;

-- ----------------------------------------------------------------------------
-- 3. RIGHT JOIN
-- ----------------------------------------------------------------------------

-- Todos os produtos, incluindo os que ainda não possuem vendas
SELECT
    pi.id_pedido,
    pr.id_produto,
    pr.nome_produto
FROM pedido_itens pi
RIGHT JOIN produtos pr ON pi.id_produto = pr.id_produto;

-- ----------------------------------------------------------------------------
-- 4. Simulação de FULL OUTER JOIN no MySQL (LEFT JOIN + UNION + RIGHT JOIN)
-- ----------------------------------------------------------------------------

SELECT
    c.id_cliente,
    c.nome AS cliente,
    p.id_pedido,
    p.valor_total
FROM clientes c
LEFT JOIN pedidos p ON c.id_cliente = p.id_cliente

UNION

SELECT
    c.id_cliente,
    c.nome AS cliente,
    p.id_pedido,
    p.valor_total
FROM clientes c
RIGHT JOIN pedidos p ON c.id_cliente = p.id_cliente;
