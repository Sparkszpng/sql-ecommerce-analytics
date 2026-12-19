# SQL — E-commerce Analytics (MySQL / MariaDB)

## 1. Descrição

Projeto de modelagem relacional (DER + DDL) e análise de dados em SQL para um cenário de e-commerce, incluindo carga inicial fictícia, 12 consultas analíticas de negócio compatíveis com `ONLY_FULL_GROUP_BY` e um guia executável de relacionamentos (`JOIN`s) no MySQL/MariaDB.

> **Origem dos dados:** Todos os registros inseridos nos bancos `e_commerce`, `loja_exemplo` e `pedidos_er` são **fictícios**, criados exclusivamente para validação técnica e demonstração analítica.

## 2. Contexto e Objetivo

Desenvolvido a partir de estudos de Banco de Dados Relacional na graduação em Sistemas de Informação, o projeto consolida modelagem normalizada com integridade referencial (chaves estrangeiras e chave primária composta para relação N:N) e consultas SQL voltadas a perguntas reais de negócio (faturamento, ticket médio, segmentação VIP e comparação com média global).

## 3. Funcionalidades Existentes

- **Modelagem DDL normalizada (`01_schema_ecommerce.sql`):** 5 tabelas (`clientes`, `categorias`, `produtos`, `pedidos`, `itens_pedido`) com `InnoDB`, `utf8mb4` e chave primária composta `(id_pedido, id_produto)`.
- **12 Consultas analíticas (`02_consultas_analiticas.sql`):** faturamento por cliente, volume de pedidos por estado, ticket médio por categoria, Top 5 produtos mais vendidos, receita total por categoria, alcance de clientes distintos (`COUNT(DISTINCT)`), maior valor unitário por estado, média de itens, faturamento diário cronológico, menor preço por categoria, clientes VIP (`HAVING`) e produtos acima da média global (subconsulta escalar).
- **Guia executável de `JOIN`s (`03_guia_joins_mysql.sql`):** `INNER JOIN` simples, `USING`, `INNER JOIN` múltiplo (4 tabelas), condição extra no `ON`, `Self JOIN` hierárquico (colaborador/gerente), `LEFT JOIN` com antijunção (`IS NULL`), `RIGHT JOIN` e simulação de `FULL OUTER JOIN` via `UNION`.
- **Modelo ER complementar (`docs/diagrama_er_pedidos.png` e `04_modelo_pedidos_er.sql`):** diagrama gerado no MySQL Workbench acompanhado de seu DDL correspondente.

## 4. Tecnologias Utilizadas

- SQL (dialeto MySQL / MariaDB)
- Engine relacional `InnoDB` com codificação `utf8mb4`
- MySQL Workbench (modelagem do DER original)
- Validado localmente em MariaDB `10.4.32` com `STRICT_TRANS_TABLES` e `ONLY_FULL_GROUP_BY`

## 5. Estrutura do Projeto

```text
sql-ecommerce-analytics/
├── docs/
│   └── diagrama_er_pedidos.png       # Diagrama Entidade-Relacionamento original
├── scripts/
│   ├── 01_schema_ecommerce.sql       # DDL + carga fictícia do banco e_commerce
│   ├── 02_consultas_analiticas.sql   # 12 consultas analíticas de negócio
│   ├── 03_guia_joins_mysql.sql       # Schema loja_exemplo + 10 variações de JOIN
│   └── 04_modelo_pedidos_er.sql      # DDL correspondente ao DER em docs/
├── .gitignore
└── README.md
```

## 6. Instruções de Instalação

Requer uma instância local de **MySQL 8+** ou **MariaDB 10.4+** (como o pacote incluído no XAMPP ou instalação oficial do MySQL Server).

```bash
git clone https://github.com/Sparkszpng/sql-ecommerce-analytics.git
cd sql-ecommerce-analytics
```

## 7. Instruções de Execução

Execute os scripts em sequência em um banco local isolado:

```bash
mysql -u root -p --default-character-set=utf8mb4 < scripts/01_schema_ecommerce.sql
mysql -u root -p --default-character-set=utf8mb4 --table < scripts/02_consultas_analiticas.sql
mysql -u root -p --default-character-set=utf8mb4 --table < scripts/03_guia_joins_mysql.sql
mysql -u root -p --default-character-set=utf8mb4 < scripts/04_modelo_pedidos_er.sql
```

## 8. Demonstrações Reais

### Diagrama Entidade-Relacionamento (DER)

![Diagrama ER — Modelo de Pedidos](docs/diagrama_er_pedidos.png)

### Resultados Reais Executados (Base Fictícia `e_commerce` — MariaDB 10.4.32)

**Receita total e ticket médio por categoria (Consultas 3 e 5):**

| Categoria | Receita Total (R$) | Ticket Médio por Item (R$) |
|---|---:|---:|
| Informática | 6.750,00 | 1.687,50 |
| Eletrônicos | 4.500,00 | 2.250,00 |
| Móveis | 1.200,00 | 1.200,00 |

**Volume de pedidos por estado (Consulta 2):**

| Estado | Total de Pedidos | Maior Valor Unitário (R$) |
|---|---:|---:|
| RJ | 3 | 1.500,00 |
| SP | 1 | 4.500,00 |
| MG | 1 | 350,00 |

**Evolução do faturamento diário (Consulta 9):**

| Data do Pedido | Faturamento Diário (R$) |
|---|---:|
| 2026-10-01 | 1.800,00 |
| 2026-10-05 | 4.500,00 |
| 2026-10-10 | 2.800,00 |
| 2026-10-15 | 350,00 |
| 2026-10-20 | 3.000,00 |

**Clientes VIP via `HAVING > 1500` (Consulta 11):** `Ana Silva` (`R$ 4.600,00`), `Carlos Souza` (`R$ 4.500,00`), `João Pereira` (`R$ 3.000,00`).  
**Subconsulta escalar acima da média global `R$ 1.416,67` (Consulta 12):** `Notebook Pro` (`R$ 4.500,00`) e `Smartphone XYZ` (`R$ 1.500,00`).

## 9. Testes Executados

- **Ambiente isolado:** MariaDB `10.4.32` (Win64) iniciado em `--datadir` temporário exclusivo na porta `33077` com `STRICT_TRANS_TABLES,ONLY_FULL_GROUP_BY,NO_ENGINE_SUBSTITUTION`.
- **Resultado:** Todos os 4 scripts concluíram com `ExitCode = 0` e zero erros/avisos.
- **Verificação de integridade matemática:** A receita total de `R$ 12.450,00` foi reconciliada integralmente entre pedidos, clientes (Consulta 1), categorias (Consulta 5) e faturamento diário (Consulta 9).
- **Evidências exportadas no pacote V4.1:** 17 arquivos CSV reais, saída tabular integral do cliente `mysql` e painéis de gráficos gerados diretamente a partir dos resultados executados.

## 10. Aprendizados Técnicos Documentados

- Ordenação correta de criação de tabelas conforme dependências de `FOREIGN KEY` e modelagem de tabela associativa N:N com chave primária composta.
- Escrita de agregações compatíveis com `ONLY_FULL_GROUP_BY`, evitando dependência de comportamento permissivo em `GROUP BY` e `HAVING`.
- Uso prático de antijunção (`LEFT JOIN ... WHERE chave IS NULL`), `Self JOIN` hierárquico e simulação de `FULL OUTER JOIN` com `UNION` no MySQL/MariaDB.

## 11. Limitações

- Base reduzida e 100% fictícia (5 clientes, 6 produtos, 5 pedidos), adequada para validação de lógica relacional, mas não para benchmarks de performance ou índices em grande volume.
- Na Consulta 8 (`02_consultas_analiticas.sql`), `AVG(ip.quantidade)` calcula a média de unidades por linha de item (`RJ = 1,60`), e não a média de unidades totais por pedido (`2,67`, que exigiria agregação em duas etapas via subquery/CTE).
- Na base auxiliar `loja_exemplo` (`03_guia_joins_mysql.sql`), o pedido `3` possui `valor_total = 80,00` divergente dos itens de exemplo (`500,00`) e o pedido `4` não possui linhas em `pedido_itens`, servindo apenas para ilustrar os operadores `JOIN`.

## 12. Referência ao Portfólio Profissional

- Portfólio de Samuel de Melo Chaves: https://portfolio-samuel-de-melo-chaves.figma.site/
- Perfil GitHub: https://github.com/Sparkszpng
