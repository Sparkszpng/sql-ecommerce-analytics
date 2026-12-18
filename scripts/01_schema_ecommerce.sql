-- ============================================================================
-- 01. CRIAÇÃO DO SCHEMA E CARGA INICIAL — E-COMMERCE (MySQL)
-- ============================================================================

DROP DATABASE IF EXISTS e_commerce;
CREATE DATABASE e_commerce
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE e_commerce;

-- ----------------------------------------------------------------------------
-- Tabelas (respeitando a ordem de dependência das chaves estrangeiras)
-- ----------------------------------------------------------------------------

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    estado CHAR(2) NOT NULL
) ENGINE = InnoDB;

CREATE TABLE categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL
) ENGINE = InnoDB;

CREATE TABLE produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL,
    id_categoria INT NOT NULL,
    CONSTRAINT fk_produtos_categorias
        FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
) ENGINE = InnoDB;

CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    data_pedido DATE NOT NULL,
    id_cliente INT NOT NULL,
    CONSTRAINT fk_pedidos_clientes
        FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
) ENGINE = InnoDB;

CREATE TABLE itens_pedido (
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

-- ----------------------------------------------------------------------------
-- Carga inicial de dados fictícios para análises
-- ----------------------------------------------------------------------------

INSERT INTO clientes (nome, estado) VALUES
('Ana Silva', 'RJ'),
('Carlos Souza', 'SP'),
('Maria Oliveira', 'MG'),
('João Pereira', 'RJ'),
('Fernanda Lima', 'SP');

INSERT INTO categorias (nome_categoria) VALUES
('Eletrônicos'),
('Informática'),
('Móveis');

INSERT INTO produtos (nome, preco, id_categoria) VALUES
('Smartphone XYZ', 1500.00, 1),
('Notebook Pro', 4500.00, 2),
('Monitor 24"', 800.00, 2),
('Cadeira Gamer', 1200.00, 3),
('Mouse Sem Fio', 150.00, 2),
('Teclado Mecânico', 350.00, 2);

INSERT INTO pedidos (data_pedido, id_cliente) VALUES
('2026-10-01', 1),
('2026-10-05', 2),
('2026-10-10', 1),
('2026-10-15', 3),
('2026-10-20', 4);

INSERT INTO itens_pedido (id_pedido, id_produto, quantidade, preco_unitario) VALUES
(1, 1, 1, 1500.00), -- Pedido 1: 1 Smartphone
(1, 5, 2, 150.00),  -- Pedido 1: 2 Mouses
(2, 2, 1, 4500.00), -- Pedido 2: 1 Notebook
(3, 4, 1, 1200.00), -- Pedido 3: 1 Cadeira
(3, 3, 2, 800.00),  -- Pedido 3: 2 Monitores
(4, 6, 1, 350.00),  -- Pedido 4: 1 Teclado
(5, 1, 2, 1500.00); -- Pedido 5: 2 Smartphones
