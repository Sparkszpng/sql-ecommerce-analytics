-- ============================================================================
-- 02. CONSULTAS ANALÍTICAS DE NEGÓCIO — E-COMMERCE (MySQL)
-- Pré-requisito: executar 01_schema_ecommerce.sql
-- ============================================================================

USE e_commerce;

-- 1. Faturamento total por cliente (maior para menor)
SELECT
    c.nome,
    SUM(ip.quantidade * ip.preco_unitario) AS faturamento_total
FROM clientes c
INNER JOIN pedidos p ON c.id_cliente = p.id_cliente
INNER JOIN itens_pedido ip ON p.id_pedido = ip.id_pedido
GROUP BY c.id_cliente, c.nome
ORDER BY faturamento_total DESC;

-- 2. Volume de pedidos por estado
SELECT
    c.estado,
    COUNT(p.id_pedido) AS total_pedidos
FROM clientes c
INNER JOIN pedidos p ON c.id_cliente = p.id_cliente
GROUP BY c.estado
ORDER BY total_pedidos DESC;

-- 3. Ticket médio por item vendido em cada categoria
SELECT
    cat.nome_categoria,
    ROUND(AVG(ip.quantidade * ip.preco_unitario), 2) AS ticket_medio
FROM categorias cat
INNER JOIN produtos prod ON cat.id_categoria = prod.id_categoria
INNER JOIN itens_pedido ip ON prod.id_produto = ip.id_produto
GROUP BY cat.id_categoria, cat.nome_categoria
ORDER BY ticket_medio DESC;

-- 4. Top 5 produtos mais vendidos (em quantidade)
SELECT
    prod.nome,
    SUM(ip.quantidade) AS total_vendido
FROM produtos prod
INNER JOIN itens_pedido ip ON prod.id_produto = ip.id_produto
GROUP BY prod.id_produto, prod.nome
ORDER BY total_vendido DESC
LIMIT 5;

-- 5. Receita total gerada por categoria
SELECT
    cat.nome_categoria,
    SUM(ip.quantidade * ip.preco_unitario) AS receita_total
FROM categorias cat
INNER JOIN produtos prod ON cat.id_categoria = prod.id_categoria
INNER JOIN itens_pedido ip ON prod.id_produto = ip.id_produto
GROUP BY cat.id_categoria, cat.nome_categoria
ORDER BY receita_total DESC;

-- 6. Alcance de clientes distintos por produto
SELECT
    prod.nome,
    COUNT(DISTINCT p.id_cliente) AS qtd_clientes
FROM produtos prod
INNER JOIN itens_pedido ip ON prod.id_produto = ip.id_produto
INNER JOIN pedidos p ON ip.id_pedido = p.id_pedido
GROUP BY prod.id_produto, prod.nome
ORDER BY qtd_clientes DESC;

-- 7. Maior valor unitário vendido por estado
SELECT
    c.estado,
    MAX(ip.preco_unitario) AS maior_valor_item
FROM clientes c
INNER JOIN pedidos p ON c.id_cliente = p.id_cliente
INNER JOIN itens_pedido ip ON p.id_pedido = ip.id_pedido
GROUP BY c.estado
ORDER BY maior_valor_item DESC;

-- 8. Média de quantidade por item de pedido por estado
SELECT
    c.estado,
    ROUND(AVG(ip.quantidade), 2) AS media_itens_por_pedido
FROM clientes c
INNER JOIN pedidos p ON c.id_cliente = p.id_cliente
INNER JOIN itens_pedido ip ON p.id_pedido = ip.id_pedido
GROUP BY c.estado
ORDER BY media_itens_por_pedido DESC;

-- 9. Faturamento diário em ordem cronológica
SELECT
    p.data_pedido,
    SUM(ip.quantidade * ip.preco_unitario) AS faturamento_diario
FROM pedidos p
INNER JOIN itens_pedido ip ON p.id_pedido = ip.id_pedido
GROUP BY p.data_pedido
ORDER BY p.data_pedido ASC;

-- 10. Produto mais barato ofertado por categoria
SELECT
    cat.nome_categoria,
    MIN(prod.preco) AS produto_mais_barato
FROM categorias cat
INNER JOIN produtos prod ON cat.id_categoria = prod.id_categoria
GROUP BY cat.id_categoria, cat.nome_categoria
ORDER BY produto_mais_barato ASC;

-- 11. Clientes VIP (faturamento total estritamente maior que R$ 1.500,00)
SELECT
    c.nome,
    SUM(ip.quantidade * ip.preco_unitario) AS faturamento_total
FROM clientes c
INNER JOIN pedidos p ON c.id_cliente = p.id_cliente
INNER JOIN itens_pedido ip ON p.id_pedido = ip.id_pedido
GROUP BY c.id_cliente, c.nome
HAVING SUM(ip.quantidade * ip.preco_unitario) > 1500.00
ORDER BY faturamento_total DESC;

-- 12. Produtos com preço acima da média global (subquery escalar no WHERE)
SELECT
    nome,
    preco
FROM produtos
WHERE preco > (SELECT AVG(preco) FROM produtos)
ORDER BY preco DESC;
