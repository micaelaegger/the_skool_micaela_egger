-- Exercise 1: Basic EDA

-- 1a
SELECT
    Utbildningsområde,
    COUNT(*) AS num_applications
FROM applications
GROUP BY Utbildningsområde
ORDER BY num_applications DESC;

-- 1b
SELECT
    Utbildningsområde,
    COUNT(*) AS num_approved
FROM applications
WHERE Beslut = 'Beviljad'
GROUP BY Utbildningsområde
ORDER BY num_approved DESC;


-- 1c
SELECT
    Utbildningsområde,
    COUNT(*) AS num_rejected
FROM applications
WHERE Beslut = 'Avslag'
GROUP BY Utbildningsområde
ORDER BY num_rejected DESC;


-- 1d
SELECT
    Utbildningsnamn,
    COUNT(*) AS num_approved
FROM applications
WHERE Beslut = 'Beviljad' AND Utbildningsområde = 'Data/IT'
GROUP BY Utbildningsnamn
ORDER BY num_approved DESC;

-- 1e
SELECT
    Utbildningsnamn,
    COUNT(*) AS num_rejected
FROM applications
WHERE Beslut = 'Avslag' AND Utbildningsområde = 'Data/IT'
GROUP BY Utbildningsnamn
ORDER BY num_rejected DESC;

-- 1f
SELECT
    "Utbildningsanordnare administrativ enhet" AS provider,
    Utbildningsnamn,
    COUNT(*) AS num_approved
FROM applications
WHERE Beslut = 'Beviljad' AND Utbildningsområde = 'Data/IT'
GROUP BY provider, Utbildningsnamn
ORDER BY num_approved DESC;


-- 1g
-- 'Flera kommuner' is not a county, it means the education runs in several
-- municipalities. Those are excluded here (the real counties are in Tabell 4).
SELECT
    Län,
    COUNT(*) AS num_approved
FROM applications
WHERE Beslut = 'Beviljad' AND Län != 'Flera kommuner'
GROUP BY Län
ORDER BY num_approved DESC
LIMIT 5;


-- 1h
SELECT
  Utbildningsområde,
  COUNT(*) AS num_applications,
  COUNT(*) FILTER(WHERE Studieform = 'Bunden') AS num_on_site,
  COUNT(*) FILTER(WHERE Studieform = 'Distans') AS num_remote,
  ROUND(num_on_site / num_applications * 100, 2) AS pct_on_site,
  ROUND(num_remote / num_applications * 100, 2) AS pct_remote
FROM applications
GROUP BY Utbildningsområde
ORDER BY pct_remote DESC;

-- 1i
-- First tried LIKE '%AI%', but it also matches A and I inside other words.
-- Switched to regexp_matches with word boundaries (\b) to only find AI as a word.
-- LLM note: Claude suggested using regex with word boundaries.
SELECT COUNT(*) AS num_ai_programs
FROM applications
WHERE regexp_matches(Utbildningsnamn, '\bAI\b');

SELECT DISTINCT Utbildningsnamn
FROM applications
WHERE regexp_matches(Utbildningsnamn, '\bAI\b')
ORDER BY Utbildningsnamn;
