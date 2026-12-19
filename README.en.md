# SQL — E-commerce Analytics (English Summary)

> **Data Disclaimer:** All records across `e_commerce`, `loja_exemplo`, and `pedidos_er` are **synthetic/fictional** and created for relational modeling and analytical SQL validation.

## Overview

Relational database modeling (ER diagram + DDL) and analytical SQL queries written for MySQL/MariaDB (`InnoDB`, `utf8mb4`, `ONLY_FULL_GROUP_BY` compliant), covering revenue by category, order volume by state, daily revenue trend, VIP segmentation (`HAVING`), scalar subqueries, and a full `JOIN` reference (`INNER`, `USING`, `Self JOIN`, `LEFT` anti-join, `RIGHT`, and `FULL OUTER JOIN` via `UNION`).

## Verified Execution

All 4 scripts (`01_schema_ecommerce.sql` through `04_modelo_pedidos_er.sql`) were executed verbatim on an isolated local MariaDB `10.4.32` instance (`STRICT_TRANS_TABLES,ONLY_FULL_GROUP_BY`):
- **Exit Code:** `0` across all scripts (`0` errors/warnings).
- **Reconciled Total Revenue:** `R$ 12,450.00` across customers, categories (`Informática R$ 6,750.00`, `Eletrônicos R$ 4,500.00`, `Móveis R$ 1,200.00`), and daily totals.
- **Orders by State:** `RJ (3)`, `SP (1)`, `MG (1)`.
- **Above-Average Products (`AVG = R$ 1,416.67`):** `Notebook Pro (R$ 4,500.00)`, `Smartphone XYZ (R$ 1,500.00)`.

## Portfolio

- Professional Portfolio: https://portfolio-samuel-de-melo-chaves.figma.site/
- GitHub: https://github.com/Sparkszpng
