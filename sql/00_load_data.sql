-- LLM note: Claude helped to explained how range works and suggested
-- range for each table

INSTALL excel;
LOAD excel;

CREATE OR REPLACE TABLE applications AS
SELECT *
FROM read_xlsx(
    'data/resultat-ansokningsomgang-2025.xlsx',
    sheet = 'Tabell 3',
    -- Column names are on row 7, last column is AB (28)
    range = 'A7:AB',
    -- Stop at the first empty row
    stop_at_empty = true
);

CREATE OR REPLACE TABLE application_municipalities AS
SELECT *
FROM read_xlsx(
    'data/resultat-ansokningsomgang-2025.xlsx',
    sheet = 'Tabell 4',
    -- Same as Tabell 3, but last column is I (9)
    range = 'A7:I',
    stop_at_empty = true
);
