# SQL Data Warehouse Project

A data warehouse in SQL Server that combines sales data from two source systems (CRM and ERP), cleans it, and models it as a star schema for analysis.

Built while following the *Data With Baraa* SQL data warehouse course.

## Architecture

```mermaid
flowchart LR
    A[CRM and ERP CSV files] --> B[Bronze: raw data]
    B --> S[Silver: cleaned data]
    S --> G[Gold: star schema views]
    G --> Q[Analysis queries]
```

| Layer | Object type | Load method | What happens |
|---|---|---|---|
| Bronze | Tables | `BULK INSERT`, full reload | Data stored as received |
| Silver | Tables | Stored procedure, full reload | Deduplication, standardization, date and sales fixes |
| Gold | Views | No load | `dim_customers`, `dim_products`, `fact_sales` |

## How to run

Requirements: SQL Server and SQL Server Management Studio.

1. Run `scripts/init_database.sql`.
2. Run `scripts/bronze/ddl_bronze.sql`.
3. In `scripts/bronze/proc_load_bronze.sql`, change the CSV paths to the location of `datasets/` on your machine, then run the script.
4. `EXEC bronze.load_bronze;`
5. Run `scripts/silver/ddl_silver.sql`, then `scripts/silver/proc_load_silver.sql`.
6. `EXEC silver.load_silver;`
7. Run `scripts/gold/ddl_gold.sql`.
8. Run the checks in `tests/`, then the queries in `scripts/analytics/`.

## Repository structure

```
datasets/   source CSV files (CRM and ERP)
docs/       data catalog
scripts/    database setup, bronze, silver, gold, analytics
tests/      data quality checks
```

See the [data catalog](docs/data_catalog.md) for the Gold layer columns.
