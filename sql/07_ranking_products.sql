-- ==========================================================
-- 07_ranking_products.sql
--
-- Purpose:
-- Analyze food price volatility, historical price peaks,
-- price recovery, and long-term price trajectories.
--
-- Source:
-- food_prices_clean
--
-- Dataset:
-- 106 food products
-- January 2020 to September 2026
--
-- Methodology:
-- Historical peak dates use the earliest occurrence
-- when multiple observations share the maximum price.
--
-- Comparisons between 2020 and 2026 use January-September
-- averages to reduce seasonal bias.
--
-- Important:
-- Price variations are not official inflation rates.
-- ==========================================================


-- ==========================================================
-- ANALYSIS 1
-- HISTORICAL PRICE RANGE
--
-- Business Question:
-- Which food products experienced the largest price
-- differences between their historical minimum and maximum?
--
-- Methodology:
-- Calculate the absolute and percentage difference
-- between the minimum and maximum observed prices.
--
-- Note:
-- This is a historical price range, not a statistical
-- measure of volatility.
-- ==========================================================

WITH prix_min_max AS (
    SELECT
        produit,
        MIN(prix) AS prix_min,
        MAX(prix) AS prix_max
    FROM food_prices_clean
    GROUP BY produit
)

SELECT
    produit,
    prix_min,
    prix_max,

    ROUND(
        prix_max - prix_min,
        2
    ) AS ecart_absolu,

    ROUND(
        ((prix_max - prix_min)
        / NULLIF(prix_min, 0)) * 100,
        2
    ) AS ecart_pourcentage

FROM prix_min_max

ORDER BY ecart_pourcentage DESC, produit;


-- ==========================================================
-- ANALYSIS 2
-- HISTORICAL PRICE PEAKS
--
-- Business Question:
-- When did each food product reach its highest
-- observed price?
--
-- Methodology:
-- Rank observations by price descending and date ascending.
--
-- When multiple dates share the maximum price,
-- select the earliest occurrence.
--
-- Expected:
-- One observation per product.
-- ==========================================================

WITH ranked_prices AS (
    SELECT
        produit,
        date,
        prix,

        ROW_NUMBER() OVER (
            PARTITION BY produit
            ORDER BY prix DESC, date ASC
        ) AS rn

    FROM food_prices_clean
)

SELECT
    produit,
    prix AS prix_max,
    date AS date_du_pic

FROM ranked_prices

WHERE rn = 1

ORDER BY date_du_pic DESC, produit;


-- ==========================================================
-- ANALYSIS 3
-- PRODUCTS NEAR HISTORICAL PRICE PEAKS
--
-- Business Question:
-- Which food products remain close to their
-- historical maximum price?
--
-- Methodology:
-- Compare September 2026 prices with historical maxima.
--
-- Threshold:
-- Final price >= 95% of historical maximum.
--
-- Note:
-- This analysis describes proximity to historical
-- price peaks, not ongoing inflation.
-- ==========================================================

WITH prix_max AS (
    SELECT
        produit,
        MAX(prix) AS prix_max
    FROM food_prices_clean
    GROUP BY produit
),

prix_final AS (
    SELECT
        produit,
        prix AS prix_final
    FROM food_prices_clean
    WHERE date = '2026-09-01'
)

SELECT
    pf.produit,
    pm.prix_max,
    pf.prix_final,

    ROUND(
        (pf.prix_final / NULLIF(pm.prix_max, 0)) * 100,
        2
    ) AS pourcentage_du_maximum

FROM prix_final pf

JOIN prix_max pm
    ON pf.produit = pm.produit

WHERE pf.prix_final >= pm.prix_max * 0.95

ORDER BY pourcentage_du_maximum DESC, pf.produit;


-- ==========================================================
-- ANALYSIS 4
-- PRODUCTS NEAR THEIR 2020 PRICE LEVELS
--
-- Business Question:
-- Which food products have prices close to their
-- average 2020 levels?
--
-- Methodology:
-- Compare January-September 2020 average prices
-- with January-September 2026 average prices.
--
-- Threshold:
-- Absolute percentage change <= 10%.
--
-- Note:
-- This does not imply that prices remained stable
-- throughout the entire period.
-- ==========================================================

WITH prix_moyens AS (
    SELECT
        produit,

        AVG(
            CASE
                WHEN date BETWEEN '2020-01-01'
                              AND '2020-09-01'
                THEN prix
            END
        ) AS prix_moyen_2020,

        AVG(
            CASE
                WHEN date BETWEEN '2026-01-01'
                              AND '2026-09-01'
                THEN prix
            END
        ) AS prix_moyen_2026

    FROM food_prices_clean

    GROUP BY produit
),

variations AS (
    SELECT
        produit,
        prix_moyen_2020,
        prix_moyen_2026,

        prix_moyen_2026 - prix_moyen_2020
            AS ecart,

        (
            (prix_moyen_2026 - prix_moyen_2020)
            / NULLIF(prix_moyen_2020, 0)
        ) * 100 AS variation_pct

    FROM prix_moyens

    WHERE prix_moyen_2020 IS NOT NULL
      AND prix_moyen_2026 IS NOT NULL
)

SELECT
    produit,

    ROUND(prix_moyen_2020, 2)
        AS prix_moyen_2020,

    ROUND(prix_moyen_2026, 2)
        AS prix_moyen_2026,

    ROUND(ecart, 2) AS ecart,

    ROUND(variation_pct, 2) AS variation_pct

FROM variations

WHERE ABS(variation_pct) <= 10

ORDER BY ABS(variation_pct), produit;


-- ==========================================================
-- ANALYSIS 5
-- PRODUCTS CHEAPER THAN IN 2020
--
-- Business Question:
-- Which food products have lower average prices
-- in 2026 compared with 2020?
--
-- Methodology:
-- Compare January-September averages for both years.
--
-- Criterion:
-- Percentage change < 0%.
--
-- Note:
-- A lower price in 2026 does not imply that the
-- product experienced no intermediate price increases.
-- ==========================================================

WITH prix_moyens AS (
    SELECT
        produit,

        AVG(
            CASE
                WHEN date BETWEEN '2020-01-01'
                              AND '2020-09-01'
                THEN prix
            END
        ) AS prix_moyen_2020,

        AVG(
            CASE
                WHEN date BETWEEN '2026-01-01'
                              AND '2026-09-01'
                THEN prix
            END
        ) AS prix_moyen_2026

    FROM food_prices_clean

    GROUP BY produit
),

variations AS (
    SELECT
        produit,
        prix_moyen_2020,
        prix_moyen_2026,

        prix_moyen_2026 - prix_moyen_2020
            AS ecart,

        (
            (prix_moyen_2026 - prix_moyen_2020)
            / NULLIF(prix_moyen_2020, 0)
        ) * 100 AS variation_pct

    FROM prix_moyens

    WHERE prix_moyen_2020 IS NOT NULL
      AND prix_moyen_2026 IS NOT NULL
)

SELECT
    produit,

    ROUND(prix_moyen_2020, 2)
        AS prix_moyen_2020,

    ROUND(prix_moyen_2026, 2)
        AS prix_moyen_2026,

    ROUND(ecart, 2) AS ecart,

    ROUND(variation_pct, 2) AS variation_pct

FROM variations

WHERE variation_pct < 0

ORDER BY variation_pct ASC, produit;


-- ==========================================================
-- ANALYSIS 6
-- HISTORICAL PRICE TRAJECTORY
--
-- Business Question:
-- How did each product's price evolve between
-- January 2020 and September 2026?
--
-- Methodology:
-- Compare:
-- 1. Initial price in January 2020
-- 2. Historical maximum price
-- 3. Earliest date of the historical maximum
-- 4. Final price in September 2026
--
-- Duplicate prevention:
-- ROW_NUMBER() selects exactly one historical
-- maximum observation per product.
--
-- Expected:
-- One observation per product.
--
-- Note:
-- This analysis uses specific monthly observations.
-- It is not seasonally adjusted.
-- ==========================================================

WITH prix_initial AS (
    SELECT
        produit,
        prix AS prix_jan_2020
    FROM food_prices_clean
    WHERE date = '2020-01-01'
),

prix_final AS (
    SELECT
        produit,
        prix AS prix_sept_2026
    FROM food_prices_clean
    WHERE date = '2026-09-01'
),

ranked_peaks AS (
    SELECT
        produit,
        prix AS prix_max,
        date AS date_du_pic,

        ROW_NUMBER() OVER (
            PARTITION BY produit
            ORDER BY prix DESC, date ASC
        ) AS rn

    FROM food_prices_clean
),

historical_peaks AS (
    SELECT
        produit,
        prix_max,
        date_du_pic

    FROM ranked_peaks

    WHERE rn = 1
)

SELECT
    pi.produit,
    pi.prix_jan_2020,
    hp.prix_max,
    hp.date_du_pic,
    pf.prix_sept_2026,

    ROUND(
        (
            (pf.prix_sept_2026 - pi.prix_jan_2020)
            / NULLIF(pi.prix_jan_2020, 0)
        ) * 100,
        2
    ) AS variation_pct,

    ROUND(
        (
            (pf.prix_sept_2026 - hp.prix_max)
            / NULLIF(hp.prix_max, 0)
        ) * 100,
        2
    ) AS variation_depuis_pic_pct

FROM prix_initial pi

JOIN prix_final pf
    ON pi.produit = pf.produit

JOIN historical_peaks hp
    ON pi.produit = hp.produit

ORDER BY variation_pct DESC, pi.produit;