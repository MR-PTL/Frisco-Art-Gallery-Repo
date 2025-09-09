# The Frisco Art Gallery — Database System (Oracle)

Complete repository for TFAG (INSY 3304, Spring 2025). Includes ERDs, 4NF schema, Oracle DDL/DML, data dictionary, and the five required reports.

## Structure
- `assets/erd/` — ER diagrams (two versions)
- `docs/` — Original Part I & II docs/PDFs + `data_dictionary.csv`
- `database/` — DDL and seed data
- `src/queries/` — Reporting SQL
- `run_all.sql` — SQL*Plus runner

## Quick Start
```sql
@run_all.sql
```
This drops & recreates the schema, inserts data, runs the five reports, and grants SELECT to `amadian`.

> Note: `ORDER` is reserved — quoted as `"ORDER"` throughout.
