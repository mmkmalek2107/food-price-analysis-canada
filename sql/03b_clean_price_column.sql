-- ==========================================================
-- 03b_clean_price_column.sql
--
-- Purpose:
-- Convert French decimal prices into numeric values
-- and retain only food-related products.
--
-- Source table:
-- food_prices
--
-- Target table:
-- food_prices_clean
-- ==========================================================

DROP TABLE IF EXISTS food_prices_clean;

CREATE TABLE food_prices_clean AS
SELECT
    produit,
    mois,
    annee,
    CAST(REPLACE(prix, ',', '.') AS REAL) AS prix,
    trimestre,
    date,
    categorie
FROM food_prices
WHERE categorie <> 'Produits d''hygiène';