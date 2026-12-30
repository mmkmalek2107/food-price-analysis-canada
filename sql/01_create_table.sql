-- ==========================================================
-- 01_create_table.sql
--
-- Purpose:
-- Create the staging table used to import the processed CSV.
--
-- Source:
-- data/processed/food_prices_long.csv
--
-- Notes:
-- Prices are initially stored as TEXT because the source
-- uses French decimal separators (e.g. 13,91).
-- Numeric conversion is performed in:
-- 03b_clean_price_column.sql
-- ==========================================================

DROP TABLE IF EXISTS food_prices;

CREATE TABLE food_prices (
    produit TEXT,
    mois TEXT,
    annee INTEGER,
    prix TEXT,
    trimestre TEXT,
    date TEXT,
    categorie TEXT
);