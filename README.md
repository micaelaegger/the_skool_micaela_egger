# The Skool: datadrivna beslut om YH-ansökningar

An analysis of the decisions made by the Swedish National Agency for Higher Vocational Education (Myndigheten för yrkeshögskolan, MYH) for the 2025 application round, built with SQL in DuckDB. The goal is to help the education provider The Skool make data-driven decisions about which programs to apply for.

## Project structure

| File | Description |
|---|---|
| `data/resultat-ansokningsomgang-2025.xlsx` | Raw data from MYH |
| `sql/00_load_data.sql` | Loads Tabell 3 and 4 into DuckDB |
| `sql/01_typecasting.sql` | Changes count columns from DOUBLE to INTEGER |
| `sql/02_exercise_1.sql` | Exercise 1: basic EDA |
| `sql/03_exercise_2.sql` | Exercise 2: three data-driven questions (window function, set operation, regex) |
| `images/` | Screenshots of queries and results used in this README |
| `.sqlfluff` | Settings for the SQL linter SQLFluff |
| `.gitignore` | Files kept out of the repo, such as the database file |
| `pyproject.toml`, `uv.lock` | Python environment (uv) |

## Data

Source: MYH, *Resultat ansökningsomgång 2025* (`data/resultat-ansokningsomgang-2025.xlsx`)

- **Tabell 3:** one row per application (1,184 applications)
- **Tabell 4:** one row per application and municipality, for applications in several
  municipalities (836 rows, 295 applications)

## Getting started

Requires [uv](https://docs.astral.sh/uv/) and the [DuckDB CLI](https://duckdb.org/docs/installation/).

```bash
uv sync                                          
duckdb the_skool.duckdb < sql/00_load_data.sql   
duckdb the_skool.duckdb < sql/01_typecasting.sql  
```

## Results

### Exercise 1: EDA
The first step was to get to know the data. What stood out most was Data/IT:
out of 220 applications, only 31 were approved. That is about 14 %, while the
average across all education areas is 39 %. This gap is the reason
exercise 2 focuses on Data/IT.

Two things came up along the way. The value 'Flera kommuner' in the county
column is not a county, but a marker for programmes that run in several
places. It is therefore left out of the top list of counties. When searching
for AI programmes, `LIKE '%AI%'` also caught words that only contain the
letters, so I switched to a regex that only matches AI as a separate word
(`\bAI\b`).

![Exercise 1](images/exercise_1.png)

![Top 5 counties without 'Flera kommuner'](images/exercise_1_counties.png)

![AI programmes with regex](images/exercise_1_ai.png)

### Exercise 2: Data-driven decisions
The questions help The Skool decide what to apply for, where to apply and
who they compete with.

**What? Window function (RANK)**
*Which Data/IT specialisations are approved most often?*
An application takes a lot of work, and the chance of success varies a lot
between specialisations. Game development is at the top with 66.7 %
approved, followed by system administration (40 %) and testing (33.3 %).
At the bottom, without a single approved application, are web development,
project management and other system development.

The top results build on few applications (4 of 6 for game development), so
they are uncertain. IT security, with 7 of 33 approved, is a more reliable
signal. The clearest conclusion is to avoid web development, where 0 of 32
applications were approved.

![Question 1](images/exercise_2_q1.png)

**Where? Set operation (EXCEPT)**
*Which counties got no new Data/IT programme approved?*
13 counties got no new Data/IT programme, among them Uppsala, Jönköping and
Örebro. Many are in the north, for example Norrbotten, Västerbotten and
Jämtland.

MYH prioritises applications that meet the labour market's need for skilled
workers, and one criterion is a regional placement that fits that need. MYH
also uses its own analyses of regional demand. So the absence of approved
programmes more likely means that MYH saw no clear demand there, not that the
counties are an untapped opportunity. The query does not show whether nobody
applied or whether all applications were rejected, and distance programmes
and 'Flera kommuner' are not included. For The Skool, an application in these
counties only makes sense if it shows strong local employer demand, for
example through employers who help finance or support the programme.

![Question 2](images/exercise_2_q2.png)

**Who? Regex (regexp_replace)**
*Which companies are biggest in Data/IT when all their locations are
counted together?*
In MYH's data, each location is listed on its own, for example
"EC Utbildning AB Göteborg" and "EC Utbildning AB Malmö". This makes the
chains look smaller than they are. Using regex, I remove everything from
"AB" onwards, so the locations count as one company.
EC Utbildning is the biggest chain with 8 units and 34 applications, but only
4 were approved. Nackademin applied from a single unit and got 7 of 12
approved, the most of all. KYH got 1 of 14 approved across 4 units.

The most applications do not give the most approvals. Nackademin got the
most approvals with about a third as many applications as EC Utbildning.
This suggests that quality matters more than quantity, but it is based on a
few companies and other factors may play a part. Units whose names differ
before "AB", like IT-Högskolan Sverige and IT-Högskolan Stockholm, are not
merged.

![Question 3](images/exercise_2_q3.png)

## LLM Note

I used Claude as a supporting tool throughout the lab assignment to clarify certain questions and check syntax when needed. The questions, SQL queries, and analysis were developed independently by me. Claude was also used to assist with writing the technical documentation in the README file, including descriptions of the data, project structure, and instructions for running the project.

