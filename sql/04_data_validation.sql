-- ==========================================================
-- 03_data_validation.sql
--
-- Purpose:
-- Validate the imported dataset and the cleaned analytical
-- dataset before performing business analyses.
--
-- Expected results:
-- Staging table: 8,910 observations, 110 products, 16 categories
-- Analytical table: 8,586 observations, 106 products, 15 categories
--
-- Period: January 2020 to September 2026
-- ==========================================================


-- ==========================================================
-- 1. VALIDATE IMPORTED DATA
-- ==========================================================

SELECT
    COUNT(*) AS total_observations,
    COUNT(DISTINCT produit) AS total_products,
    COUNT(DISTINCT categorie) AS total_categories,
    MIN(date) AS start_date,
    MAX(date) AS end_date
FROM food_prices;


-- ==========================================================
-- 2. VALIDATE ANALYTICAL DATA
-- ==========================================================

SELECT
    COUNT(*) AS total_observations,
    COUNT(DISTINCT produit) AS total_products,
    COUNT(DISTINCT categorie) AS total_categories,
    MIN(date) AS start_date,
    MAX(date) AS end_date,
    MIN(prix) AS minimum_price,
    MAX(prix) AS maximum_price,
    ROUND(AVG(prix), 2) AS average_price
FROM food_prices_clean;


-- ==========================================================
-- 3. VERIFY NON-FOOD PRODUCTS ARE EXCLUDED
-- ==========================================================

SELECT
    COUNT(*) AS non_food_observations
FROM food_prices_clean
WHERE categorie = 'Produits d''hygiène';


-- ==========================================================
-- 4. VERIFY MISSING VALUES
-- ==========================================================

SELECT
    SUM(CASE WHEN produit IS NULL OR TRIM(produit) = ''
        THEN 1 ELSE 0 END) AS missing_products,

    SUM(CASE WHEN date IS NULL OR TRIM(date) = ''
        THEN 1 ELSE 0 END) AS missing_dates,

    SUM(CASE WHEN prix IS NULL
        THEN 1 ELSE 0 END) AS missing_prices,

    SUM(CASE WHEN categorie IS NULL OR TRIM(categorie) = ''
        THEN 1 ELSE 0 END) AS missing_categories

FROM food_prices_clean;


-- ==========================================================
-- 5. VERIFY DUPLICATE PRODUCT-DATE COMBINATIONS
-- ==========================================================

SELECT
    produit,
    date,
    COUNT(*) AS duplicate_count
FROM food_prices_clean
GROUP BY produit, date
HAVING COUNT(*) > 1;


-- ==========================================================
-- 6. VERIFY OBSERVATIONS BY YEAR
-- ==========================================================

SELECT
    annee,
    COUNT(*) AS total_observations,
    COUNT(DISTINCT produit) AS total_products
FROM food_prices_clean
GROUP BY annee
ORDER BY annee;


-- ==========================================================
-- 7. VERIFY NUMERIC PRICE CONVERSION
-- ==========================================================

SELECT
    COUNT(*) AS invalid_price_count
FROM food_prices_clean
WHERE TYPEOF(prix) NOT IN ('real', 'integer')
   OR prix <= 0;


-- ==========================================================
-- 8. VERIFY REFERENCE PRODUCT PRICES
-- ==========================================================

SELECT
    produit,
    date,
    prix,
    categorie
FROM food_prices_clean
WHERE produit = 'Boeuf haché, par kilogramme'
  AND date IN ('2020-01-01', '2026-09-01')
ORDER BY date;