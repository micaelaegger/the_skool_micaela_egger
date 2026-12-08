-- LLM note: Claude suggested the query to check that all values are whole numbers

-- Excel stores all numbers as decimals, so DuckDB reads them as DOUBLE.
-- Noticed this after loading the data, so it is fixed here as a separate step
-- instead of changing 00_load_data.sql.

-- Check that all values are whole numbers before changing type.
-- Every column should return 0.
SELECT
    count(*) FILTER (WHERE "Antal kommuner" <> round("Antal kommuner"))
        AS antal_kommuner,
    count(*) FILTER (WHERE "YH-poäng" <> round("YH-poäng")) AS yh_poang,
    count(*) FILTER (WHERE "Studietakt %" <> round("Studietakt %"))
        AS studietakt,
    count(*) FILTER (WHERE "SeQF nivå" <> round("SeQF nivå")) AS seqf_niva,
    count(*) FILTER (
        WHERE "Sökta utbildningsomgångar" <> round("Sökta utbildningsomgångar")
    ) AS sokta_omgangar,
    count(*) FILTER (
        WHERE "Beviljade utbildningsomgångar"
        <> round("Beviljade utbildningsomgångar")
    ) AS beviljade_omgangar,
    count(*) FILTER (
        WHERE "Sökta platser per utbildningsomgång"
        <> round("Sökta platser per utbildningsomgång")
    ) AS sokta_platser_per_omgang,
    count(*) FILTER (
        WHERE "Sökta platser totalt" <> round("Sökta platser totalt")
    ) AS sokta_platser_totalt,
    count(*) FILTER (
        WHERE "Beviljade platser utbildningsomgång 1"
        <> round("Beviljade platser utbildningsomgång 1")
    ) AS beviljade_platser_1,
    count(*) FILTER (
        WHERE "Beviljade platser utbildningsomgång 2"
        <> round("Beviljade platser utbildningsomgång 2")
    ) AS beviljade_platser_2,
    count(*) FILTER (
        WHERE "Beviljade platser utbildningsomgång 3"
        <> round("Beviljade platser utbildningsomgång 3")
    ) AS beviljade_platser_3,
    count(*) FILTER (
        WHERE "Beviljade platser utbildningsomgång 4"
        <> round("Beviljade platser utbildningsomgång 4")
    ) AS beviljade_platser_4,
    count(*) FILTER (
        WHERE "Beviljade platser utbildningsomgång 5"
        <> round("Beviljade platser utbildningsomgång 5")
    ) AS beviljade_platser_5,
    count(*) FILTER (
        WHERE "Beviljade platser totalt" <> round("Beviljade platser totalt")
    ) AS beviljade_platser_totalt
FROM applications;

SELECT
    count(*) FILTER (WHERE "Antal kommuner" <> round("Antal kommuner"))
        AS antal_kommuner
FROM application_municipalities;

ALTER TABLE applications ALTER "Antal kommuner" TYPE INTEGER;
ALTER TABLE applications ALTER "YH-poäng" TYPE INTEGER;
ALTER TABLE applications ALTER "Studietakt %" TYPE INTEGER;
ALTER TABLE applications ALTER "SeQF nivå" TYPE INTEGER;
ALTER TABLE applications ALTER "Sökta utbildningsomgångar" TYPE INTEGER;
ALTER TABLE applications ALTER "Beviljade utbildningsomgångar" TYPE INTEGER;
ALTER TABLE applications ALTER "Sökta platser per utbildningsomgång" TYPE INTEGER;
ALTER TABLE applications ALTER "Sökta platser totalt" TYPE INTEGER;
ALTER TABLE applications ALTER "Beviljade platser utbildningsomgång 1" TYPE INTEGER;
ALTER TABLE applications ALTER "Beviljade platser utbildningsomgång 2" TYPE INTEGER;
ALTER TABLE applications ALTER "Beviljade platser utbildningsomgång 3" TYPE INTEGER;
ALTER TABLE applications ALTER "Beviljade platser utbildningsomgång 4" TYPE INTEGER;
ALTER TABLE applications ALTER "Beviljade platser utbildningsomgång 5" TYPE INTEGER;
ALTER TABLE applications ALTER "Beviljade platser totalt" TYPE INTEGER;

ALTER TABLE application_municipalities ALTER "Antal kommuner" TYPE INTEGER;
