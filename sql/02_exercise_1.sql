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

-- 1f: Number of APPROVED applications per education provider and education name, within Data/IT


-- 1g: Top 5 counties by number of approved applications


-- 1h: Share of distance and share of on-site educations within each education area


-- 1i: Number of educations that contain the word AI
