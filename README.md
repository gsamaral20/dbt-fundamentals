# dbt Fundamentals

An analytics engineering project built while completing the dbt Fundamentals course, using the dbt VS Code extension and Databricks as the data platform. It turns raw e-commerce data (Jaffle Shop orders and customers, plus Stripe payments) into clean, tested and documented models.

## Stack

- dbt (Fusion engine) with the dbt VS Code extension
- Databricks (SQL Warehouse, Unity Catalog)
- Git and GitHub

## Project structure

```
models/
├── staging/
│   ├── jaffle_shop/   # stg_jaffle_shop__customers, stg_jaffle_shop__orders
│   └── stripe/        # stg_stripe__payments
└── marts/
    ├── finance/       # fct_orders
    └── marketing/     # dim_customers
tests/                 # singular tests
sql/                   # SQL scripts to set up Databricks and load the raw data
```

## Data flow

- **Sources**: `raw.jaffle_shop` (customers, orders) and `raw.stripe` (payment), loaded into Databricks from CSV files.
- **Staging**: one model per source table, with renamed columns and light cleaning. Payment amounts are converted from cents to dollars here.
- **Marts**:
  - `fct_orders`: one row per order, with the total amount paid (successful payments only).
  - `dim_customers`: one row per customer, with first and most recent order dates, number of orders and `lifetime_value`.

## What is covered

- **Sources** declared in YAML, with descriptions and freshness checks on `orders` and `payment`.
- **Generic tests**: `unique`, `not_null`, `accepted_values` and `relationships`.
- **Singular test**: payment amounts must be positive.
- **Documentation** for sources, models and columns.
- **Modular SQL** using CTEs and `ref()` / `source()`.

## Getting started

1. Create the `raw` and `analytics` catalogs in Databricks and load the raw tables using the scripts in `sql/`.
2. Configure your connection with `dbtf init` (Databricks, SQL Warehouse, personal access token, catalog `analytics`).
3. Check the connection:

```bash
dbtf debug
```

4. Build everything (models and tests, in dependency order):

```bash
dbtf build
```

5. Check source freshness:

```bash
dbtf source freshness
```
