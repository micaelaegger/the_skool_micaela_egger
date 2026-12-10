# The Skool: datadrivna beslut om YH-ansökningar

An analysis of the decisions made by the Swedish National Agency for Higher Vocational Education (Myndigheten för yrkeshögskolan, MYH) for the 2025 application round, built with SQL in DuckDB. The goal is to help the education provider The Skool make data-driven decisions about which programs to apply for.

## Project structure

| File | Description |
|---|---|
| `data/resultat-ansokningsomgang-2025.xlsx` | Raw data from MYH |
| `sql/00_load_data.sql` | Loads Tabell 3 and 4 into DuckDB |
| `sql/01_typecasting.sql` | Changes count columns from DOUBLE to INTEGER |
| `sql/02_exercise_1.sql` | Exercise 1: basic EDA |
| `.sqlfluff` | Settings for the SQL linter SQLFluff |
| `pyproject.toml`, `uv.lock` | Python environment (uv) |

## Data

Source: MYH, *Resultat ansökningsomgång 2025* (`data/resultat-ansokningsomgang-2025.xlsx`)

- **Tabell 3:** one row per application (1,184 applications)
- **Tabell 4:** one row per application and municipality, for applications in several
  municipalities (836 rows, 295 applications)

## Getting started

Requires [uv](https://docs.astral.sh/uv/) and the [DuckDB CLI](https://duckdb.org/docs/installation/).

```bash
uv sync                                           # installs the right packages
duckdb the_skool.duckdb < sql/00_load_data.sql    # loads Tabell 3 and 4
duckdb the_skool.duckdb < sql/01_typecasting.sql  # changes count columns to INTEGER
```

## Uppgift 0 – Inläsning av data

## Uppgift 1 – Grundläggande EDA


