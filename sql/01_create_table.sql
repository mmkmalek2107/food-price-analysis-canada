-- ==========================================================
-- Create import table
--
-- Purpose:
-- Receive raw CSV data before data quality transformations.
--
-- Source:
-- data/processed/food_prices_long.csv
--
-- Notes:
-- Price values are imported as TEXT because
-- the CSV contains French decimal separators (,).
--
-- Numeric conversion is performed later in:
-- 03b_clean_price_column.sql
-- ==========================================================

CREATE TABLE food_prices (
    produit TEXT,
    mois TEXT,
    annee INTEGER,
    prix TEXT,
    trimestre TEXT,
    date_entiere TEXT
);