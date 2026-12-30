-- ==========================================================
-- 02_load_data.sql
--
-- Purpose:
-- Import the processed food price dataset into SQLite.
--
-- Run from the repository root directory.
--
-- Requirements:
-- 01_create_table.sql must be executed first.
-- ==========================================================

.mode csv
.separator ";"

.import --skip 1 data/processed/food_prices_long.csv food_prices

-- Validate imported records

SELECT COUNT(*) AS total_imported_rows
FROM food_prices;