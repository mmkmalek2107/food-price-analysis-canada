-- ==========================================================
-- 05_yearly_inflation.sql
--
-- Business Question:
-- How have average food prices evolved year over year?
--
-- Methodology:
-- Compare January-September average prices for each year.
--
-- Why January-September?
-- The dataset ends in September 2026.
-- Using the same nine months for every year ensures
-- comparable periods.
--
-- Source:
-- food_prices_clean
--
-- Important:
-- Results represent observed price changes,
-- not official inflation rates.
-- ==========================================================


-- ==========================================================
-- 1. CALCULATE AVERAGE PRICE BY PRODUCT AND YEAR
-- ==========================================================

WITH prix_moyen_annuel AS (
    SELECT
        produit,
        annee,
        AVG(prix) AS prix_moyen_annuel
    FROM food_prices_clean

    WHERE CAST(STRFTIME('%m', date) AS INTEGER) <= 9

    GROUP BY produit, annee
),


-- ==========================================================
-- 2. RETRIEVE PREVIOUS YEAR'S AVERAGE PRICE
-- ==========================================================

evolution AS (
    SELECT
        produit,
        annee,
        prix_moyen_annuel,

        LAG(prix_moyen_annuel) OVER (
            PARTITION BY produit
            ORDER BY annee
        ) AS prix_annee_precedente

    FROM prix_moyen_annuel
)


-- ==========================================================
-- 3. CALCULATE ANNUAL PRICE CHANGES
-- ==========================================================

SELECT
    produit,
    annee,

    ROUND(prix_moyen_annuel, 2) AS prix_moyen_annuel,

    ROUND(prix_annee_precedente, 2)
        AS prix_annee_precedente,

    ROUND(
        prix_moyen_annuel - prix_annee_precedente,
        2
    ) AS difference,

    ROUND(
        (
            (prix_moyen_annuel - prix_annee_precedente)
            / NULLIF(prix_annee_precedente, 0)
        ) * 100,
        2
    ) AS variation_pct

FROM evolution
ORDER BY produit, annee;