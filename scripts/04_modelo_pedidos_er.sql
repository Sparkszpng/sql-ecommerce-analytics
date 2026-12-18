-- ============================================================================
-- 04. MODELO ER DE PEDIDOS (DDL CORRESPONDENTE AO DIAGRAMA EM docs/)
-- ============================================================================

DROP SCHEMA IF EXISTS pedidos_er;
CREATE SCHEMA pedidos_er
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE pedidos_er;

CREATE TABLE cliente (
    idcliente INT NOT NULL,
    nome VARCHAR(45) NOT NULL,
    rua VARCHAR(45) NULL,
    bairro VARCHAR(45) NULL,
    PRIMARY KEY (idcliente)
) ENGINE = InnoDB;

CREATE TABLE pedido (
    idPedido INT NOT NULL,
    Quantidade INT NOT NULL,
    idcliente INT NOT NULL,
    PRIMARY KEY (idPedido, idcliente),
    CONSTRAINT fk_pedido_cliente
        FOREIGN KEY (idcliente)
        REFERENCES cliente (idcliente)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
) ENGINE = InnoDB;

CREATE TABLE produto (
    idProduto INT NOT NULL,
    descricao VARCHAR(45) NOT NULL,
    quantidade INT NULL,
    preco DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (idProduto)
) ENGINE = InnoDB;

CREATE TABLE produto_pedido (
    idProduto INT NOT NULL,
    idPedido INT NOT NULL,
    idcliente INT NOT NULL,
    PRIMARY KEY (idProduto, idPedido, idcliente),
    CONSTRAINT fk_produto_pedido_produto
        FOREIGN KEY (idProduto)
        REFERENCES produto (idProduto)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION,
    CONSTRAINT fk_produto_pedido_pedido
        FOREIGN KEY (idPedido, idcliente)
        REFERENCES pedido (idPedido, idcliente)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
) ENGINE = InnoDB;
