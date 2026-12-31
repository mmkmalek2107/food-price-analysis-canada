-- ==========================================================
-- 04_price_increase.sql
--
-- Purpose:
-- Analyze price changes for food products between 2020 and 2026.
--
-- Source:
-- food_prices_clean
--
-- Analysis A:
-- January 2020 vs September 2026
--
-- Analysis B:
-- January-September 2020 vs January-September 2026
--
-- Important:
-- These calculations represent price changes within the
-- dataset, not official inflation rates.
-- ==========================================================


-- ==========================================================
-- ANALYSIS A
-- Price change between the first and last observations
-- ==========================================================

WITH prix_debut AS (
    SELECT
        produit,
        prix AS prix_initial
    FROM food_prices_clean
    WHERE date = '2020-01-01'
),

prix_fin AS (
    SELECT
        produit,
        prix AS prix_final
    FROM food_prices_clean
    WHERE date = '2026-09-01'
)

SELECT
    pd.produit,
    pd.prix_initial,
    pf.prix_final,

    ROUND(
        ((pf.prix_final - pd.prix_initial)
        / NULLIF(pd.prix_initial, 0)) * 100,
        2
    ) AS variation_pct

FROM prix_debut pd
JOIN prix_fin pf
    ON pd.produit = pf.produit

ORDER BY variation_pct DESC
LIMIT 10;


-- ==========================================================
-- ANALYSIS B
-- Price change between comparable nine-month periods
--
-- January-September 2020
-- versus
-- January-September 2026
-- ==========================================================

WITH prix_moyen_2020 AS (
    SELECT
        produit,
        AVG(prix) AS prix_moyen_2020
    FROM food_prices_clean
    WHERE annee = 2020
      AND date BETWEEN '2020-01-01' AND '2020-09-01'
    GROUP BY produit
),

prix_moyen_2026 AS (
    SELECT
        produit,
        AVG(prix) AS prix_moyen_2026
    FROM food_prices_clean
    WHERE annee = 2026
      AND date BETWEEN '2026-01-01' AND '2026-09-01'
    GROUP BY produit
)

SELECT
    p20.produit,

    ROUND(p20.prix_moyen_2020, 2) AS prix_moyen_2020,

    ROUND(p26.prix_moyen_2026, 2) AS prix_moyen_2026,

    ROUND(
        ((p26.prix_moyen_2026 - p20.prix_moyen_2020)
        / NULLIF(p20.prix_moyen_2020, 0)) * 100,
        2
    ) AS variation_pct

FROM prix_moyen_2020 p20
JOIN prix_moyen_2026 p26
    ON p20.produit = p26.produit

ORDER BY variation_pct DESC
LIMIT 10;
