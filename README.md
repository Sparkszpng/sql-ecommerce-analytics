# SQL — Modelagem Relacional e Analytics de E-commerce (MySQL)

Projeto prático de banco de dados relacional em **MySQL** cobrindo modelagem normalizada (DDL com chaves primárias compostas e integridade referencial), população de dados fictícios (DML), consultas analíticas de negócio e guia prático de relacionamentos (`JOIN`s).

## Estrutura do Repositório

```text
sql-ecommerce-analytics/
├── docs/
│   └── diagrama_er_pedidos.png       # Diagrama Entidade-Relacionamento (MySQL Workbench)
└── scripts/
    ├── 01_schema_ecommerce.sql       # DDL + DML do banco relacional e_commerce
    ├── 02_consultas_analiticas.sql   # 12 consultas de métricas de negócio e subqueries
    ├── 03_guia_joins_mysql.sql       # Guia prático de INNER, LEFT, RIGHT, Self e FULL JOIN
    └── 04_modelo_pedidos_er.sql      # DDL correspondente ao diagrama ER de pedidos
```

## Diagrama Entidade-Relacionamento

![Diagrama ER — Modelo de Pedidos](docs/diagrama_er_pedidos.png)

---

## Conteúdo dos Scripts

### 1. `scripts/01_schema_ecommerce.sql`
Cria o banco `e_commerce` com 5 tabelas normalizadas (`clientes`, `categorias`, `produtos`, `pedidos`, `itens_pedido`), incluindo chave primária composta para relacionamento **N:N** e carga inicial de dados para testes.

### 2. `scripts/02_consultas_analiticas.sql`
Conjunto de 12 consultas analíticas compatíveis com `ONLY_FULL_GROUP_BY` no MySQL 8+:
- Faturamento total por cliente e clientes VIP (`GROUP BY` + `HAVING`)
- Volume de pedidos, maior valor unitário e média de itens por estado
- Ticket médio, receita total e produto mais barato por categoria
- Produtos mais vendidos (Top 5) e alcance de clientes distintos (`COUNT(DISTINCT ...)`)
- Faturamento diário em ordem cronológica
- Produtos com preço acima da média global (**subquery escalar**)

### 3. `scripts/03_guia_joins_mysql.sql`
Banco dedicado `loja_exemplo` demonstrando na prática:
- `INNER JOIN` simples, com `USING`, múltiplo (4 tabelas), com filtro no `ON` e com agregação
- `Self JOIN` para hierarquia organizacional (`funcionarios` → `gerentes`)
- `LEFT JOIN` e **antijunção** (`WHERE ... IS NULL`) para encontrar clientes inativos
- `RIGHT JOIN` para identificar produtos sem vendas
- Simulação de `FULL OUTER JOIN` no MySQL utilizando `LEFT JOIN ... UNION RIGHT JOIN`

### 4. `scripts/04_modelo_pedidos_er.sql`
Script DDL correspondente ao diagrama ER (`docs/diagrama_er_pedidos.png`) com chaves estrangeiras explícitas em engine `InnoDB`.

---

## Como Executar

No **MySQL Workbench** ou via linha de comando (`mysql`):

```bash
mysql -u root -p < scripts/01_schema_ecommerce.sql
mysql -u root -p < scripts/02_consultas_analiticas.sql
mysql -u root -p < scripts/03_guia_joins_mysql.sql
mysql -u root -p < scripts/04_modelo_pedidos_er.sql
```
