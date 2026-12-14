-- Exercise 2: Data-driven questions


-- Question 1 (window function):
-- Which Data/IT specialisations have the highest approval rate?
-- Why this matters for The Skool:
-- Only 14 % of Data/IT applications are approved (39 % overall), so The Skool
-- should apply where MYH sees a real need.
--
-- Grouped by SUN5 (SCB's classification), since program names are almost unique.
-- At least 5 applications, to avoid a misleading 100 %.
-- RANK() runs after GROUP BY, so it ranks the groups.
SELECT
    "SUN5 inriktning namn" AS specialisation,
    COUNT(*) AS num_applications,
    COUNT(*) FILTER (WHERE Beslut = 'Beviljad') AS num_approved,
    ROUND(
        COUNT(*) FILTER (WHERE Beslut = 'Beviljad') * 100.0 / COUNT(*), 1
    ) AS pct_approved,
    RANK() OVER (
        ORDER BY COUNT(*) FILTER (WHERE Beslut = 'Beviljad') * 100.0 / COUNT(*) DESC
    ) AS approval_rank
FROM applications
WHERE Utbildningsområde = 'Data/IT'
GROUP BY specialisation
HAVING COUNT(*) >= 5
ORDER BY approval_rank, num_applications DESC;


-- Question 2 (set operation):
-- In which counties was no new Data/IT programme approved?
-- Why this matters for The Skool:
-- MYH approves programmes where employers in the region need the skills.
-- No approvals in a county likely means MYH saw no clear demand there, so
-- The Skool should only apply there if it can show strong local demand.
--
-- EXCEPT: all counties, minus counties with an approved Data/IT programme.
-- 'Flera kommuner' is excluded.
SELECT Län
FROM applications
WHERE Län <> 'Flera kommuner'

EXCEPT

SELECT Län
FROM applications
WHERE Utbildningsområde = 'Data/IT' AND Beslut = 'Beviljad'

ORDER BY Län;


-- Question 3 (regex):
-- Which companies are biggest in Data/IT when all their local units are counted?
-- Why this matters for The Skool:
-- Chains like EC Utbildning are split into one row per city, so they look
-- smaller than they are. These chains are The Skool's biggest competitors.
--
-- Regex: removes " AB" or " Aktiebolag" and everything after it,
SELECT
    regexp_replace(
        "Utbildningsanordnare administrativ enhet", '\s+(AB|Aktiebolag)\b.*$', ''
    ) AS company,
    COUNT(DISTINCT "Utbildningsanordnare administrativ enhet") AS num_units,
    COUNT(*) AS num_applications,
    COUNT(*) FILTER (WHERE Beslut = 'Beviljad') AS num_approved
FROM applications
WHERE Utbildningsområde = 'Data/IT'
GROUP BY company
ORDER BY num_approved DESC, num_applications DESC
LIMIT 10;


