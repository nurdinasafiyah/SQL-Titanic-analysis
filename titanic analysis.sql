-- Cleaning Data in SQL 
-- Skills used :SELECT, WHERE, WHEN, GROUPBY, ORDERBY, CASE, 


----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


-- 1) Survival rate by age group
WITH typed AS (
  SELECT
    CAST(NULLIF(Age, '') AS REAL) AS Age,
    Survived,
    *
  FROM passengers
),
bucketed AS (
  SELECT
    CASE
      WHEN Age IS NULL THEN NULL
      WHEN Age < 18 THEN 'children'
      WHEN Age < 65 THEN 'adult'
      ELSE 'elderly'
    END AS age_group,
    Survived
  FROM typed
  WHERE Age IS NOT NULL
)
SELECT
  age_group,
  COUNT(*) AS n,
  ROUND(AVG(CASE WHEN Survived=1 THEN 1.0 ELSE 0.0 END)*100, 1) AS survival_rate_pct
FROM bucketed
GROUP BY age_group
ORDER BY CASE age_group WHEN 'children' THEN 1 WHEN 'adult' THEN 2 WHEN 'elderly' THEN 3 ELSE 4 END;


----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


-- 2) Survival rate by sex
SELECT
  Sex,
  COUNT(*) AS n,
  ROUND(AVG(CASE WHEN Survived=1 THEN 1.0 ELSE 0.0 END)*100, 1) AS survival_rate_pct
FROM passengers
GROUP BY Sex
ORDER BY Sex;


----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


-- 3) Survival rate by ticket class
SELECT
  Pclass,
  COUNT(*) AS n,
  ROUND(AVG(CASE WHEN Survived=1 THEN 1.0 ELSE 0.0 END)*100, 1) AS survival_rate_pct
FROM passengers
GROUP BY Pclass
ORDER BY Pclass;


----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


-- 4) Survival rate by sex x class
SELECT
  Sex, Pclass,
  COUNT(*) AS n,
  ROUND(AVG(CASE WHEN Survived=1 THEN 1.0 ELSE 0.0 END)*100, 1) AS survival_rate_pct
FROM passengers
GROUP BY Sex, Pclass
ORDER BY Sex, Pclass;
