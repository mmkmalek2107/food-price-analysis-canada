-- ==========================================================
-- 06_moving_average.sql
--
-- Business Question:
-- What are the short-term (3 months) and long-term (12 months)
-- price trends for each food product?
--
-- Methodology:
-- Moving averages are calculated using monthly observations.
--
-- MM3 requires 3 complete observations.
-- MM12 requires 12 complete observations.
--
-- Incomplete windows return NULL.
--
-- Source:
-- food_prices_clean
-- ==========================================================


-- ==========================================================
-- 1. CALCULATE MOVING AVERAGES AND WINDOW COUNTS
-- ==========================================================

WITH moving_average AS (
    SELECT
        produit,
        date,
        prix,

        AVG(prix) OVER (
            PARTITION BY produit
            ORDER BY date
            ROWS BETWEEN 2 PRECEDING
                 AND CURRENT ROW
        ) AS avg_3,

        COUNT(prix) OVER (
            PARTITION BY produit
            ORDER BY date
            ROWS BETWEEN 2 PRECEDING
                 AND CURRENT ROW
        ) AS count_3,

        AVG(prix) OVER (
            PARTITION BY produit
            ORDER BY date
            ROWS BETWEEN 11 PRECEDING
                 AND CURRENT ROW
        ) AS avg_12,

        COUNT(prix) OVER (
            PARTITION BY produit
            ORDER BY date
            ROWS BETWEEN 11 PRECEDING
                 AND CURRENT ROW
        ) AS count_12

    FROM food_prices_clean
)


-- ==========================================================
-- 2. RETURN ONLY COMPLETE MOVING AVERAGES
-- ==========================================================

SELECT
    produit,
    date,
    prix,

    CASE
        WHEN count_3 = 3
        THEN ROUND(avg_3, 2)
        ELSE NULL
    END AS moyenne_mobile_3_mois,

    CASE
        WHEN count_12 = 12
        THEN ROUND(avg_12, 2)
        ELSE NULL
    END AS moyenne_mobile_12_mois

FROM moving_average

ORDER BY produit, date;