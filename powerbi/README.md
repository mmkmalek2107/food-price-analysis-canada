# Food Price Analysis Canada (2020-2026)

## Project Overview

This project analyzes the evolution of retail food prices in Canada
between January 2020 and September 2026.

The objective is to explore how consumer prices have changed over
time, identify products experiencing significant price increases,
analyze seasonal patterns, and compare price trends across
different product categories.

The project uses real-world data and combines Excel, Power Query,
SQLite, SQL, and Power BI to transform raw data into actionable
business insights.

### Dataset Overview

- Period: January 2020 to September 2026
- Total observations: 8,910
- Distinct products: 110
- Product categories: 16
- Frequency: Monthly

**Note:** Data for 2026 is available only through September.

---

## Business Questions

The project addresses several analytical questions:

1. Which products experienced the largest price increases since 2020?
2. Which products reached their highest historical prices?
3. Which products experienced significant price corrections?
4. Which product categories experienced the strongest price growth?
5. How do food prices evolve from year to year?
6. Which products exhibit seasonal price fluctuations?
7. How do short-term and long-term price trends compare?
8. Which products were the most and least expensive each year?

---

## Technologies Used

| Technology | Application |
|---|---|
| Microsoft Excel | Data preparation and product categorization |
| Power Query | Data cleaning, transformation and merging |
| SQLite | Relational database and SQL analysis |
| SQL | Data validation, aggregations and analytical queries |
| Power BI | Interactive dashboards and data visualization |
| DAX | Business measures and dynamic KPIs |
| Git & GitHub | Version control and project documentation |

---

## Technical Skills Demonstrated

### SQL

SQL was used to explore, validate and analyze the dataset.

Concepts applied:

- SELECT, WHERE, GROUP BY, HAVING
- Aggregate functions: AVG, MIN, MAX, COUNT
- Common Table Expressions (CTEs)
- INNER JOIN
- Window Functions
- LAG()
- AVG() OVER()
- PARTITION BY
- ORDER BY
- ROWS BETWEEN
- COALESCE()
- CASE expressions where applicable
- Percentage calculations
- Data validation

Examples of business analyses developed:

- Price increases between January 2020 and September 2026
- Annual average price evolution
- Three-month and twelve-month moving averages
- Historical minimum and maximum prices
- Identification of historical price peaks
- Price corrections following historical peaks

SQL scripts are available in the `sql/` directory.

### Microsoft Excel

Excel was used to prepare and enrich the dataset.

Skills applied:

- Data cleaning
- Excel Tables
- XLOOKUP (RECHERCHEX)
- UNIQUE
- Product classification
- Data validation
- CSV export

A product classification reference table was created to assign
each of the 110 products to one of 16 categories.

XLOOKUP was then used to associate each observation with
its corresponding product category.

### Power Query

Power Query was used to transform and integrate data.

Operations performed:

- Importing CSV files
- Removing unnecessary metadata
- Unpivoting columns
- Changing data types
- Standardizing dates
- Handling decimal separators
- Merging queries using multiple keys
- Enriching the main dataset with SQL-generated moving averages

### Power BI and DAX

Power BI was used to create interactive analytical dashboards.

DAX concepts applied:

- CALCULATE()
- FILTER()
- DIVIDE()
- SELECTEDVALUE()
- HASONEVALUE()
- ISBLANK()
- BLANK()
- VAR / RETURN
- MAX() and MIN()
- AVERAGE()
- DISTINCTCOUNT()
- TOPN()
- MAXX() and MINX()
- ADDCOLUMNS()
- CONCATENATEX()

These functions were used to create dynamic business indicators,
including:

- Initial product price
- Latest observed product price
- Historical minimum and maximum prices
- Date of historical price peak
- Price change since January 2020
- Percentage decline from historical peak
- Average prices by category
- Annual product rankings

---

## Data Preparation

### Step 1: Raw Data

The original dataset was imported into Excel using Power Query.

Unnecessary metadata and footnote references were removed.

### Step 2: Data Transformation

The original wide-format dataset was transformed into a
long-format analytical dataset.

Example:

| Product | Date | Price |
|---|---|---:|
| Ground beef | 2020-01-01 | 9.56 |
| Ground beef | 2020-02-01 | 9.48 |
| Ground beef | 2020-03-01 | 10.10 |

Additional attributes were created:

- Year
- Month
- Quarter
- Date

### Step 3: Product Categorization

A reference table was created to classify products into
16 business categories.

Examples include:

- Meat
- Poultry
- Fish and seafood
- Dairy products
- Fruits
- Vegetables
- Frozen vegetables
- Cereal products
- Beverages
- Canned products
- Oils and condiments
- Nuts and seeds
- Plant-based proteins
- Baby products
- Hygiene products
- Basic ingredients

### Step 4: SQL Database

The cleaned dataset was imported into SQLite.

SQL queries were developed to validate the data and answer
business questions.

### Step 5: Power BI Integration

The cleaned dataset was imported into Power BI.

SQL-generated moving averages were exported to CSV and
merged with the main dataset using Power Query.

The merge used two matching keys:

- Product
- Date

---

## Power BI Dashboard

The Power BI report contains four interactive pages.

### 01 - Inflation Analysis

![Inflation Analysis](screenshots/01_inflation_analysis.png)

**Objective:** Analyze the price evolution of individual products.

Features:

- Monthly price evolution
- Product selection
- Initial and latest observed prices
- Historical minimum and maximum prices
- Date of historical price peak
- Percentage increase since January 2020
- Percentage decline from historical peak

### 02 - Category Analysis

![Category Analysis](screenshots/02_category_analysis.png)

**Objective:** Compare price trends across product categories.

Features:

- Average prices by category
- Comparison between 2020 and 2026
- Annual average price evolution
- Percentage change in average category prices
- Interactive category and year filters

### 03 - Yearly Trends

![Yearly Trends](screenshots/03_yearly_trends.png)

**Objective:** Identify the most and least expensive products
for a selected year.

Features:

- Top 10 most expensive products
- Top 10 least expensive products
- Dynamic year selection
- Highest annual average product price
- Lowest annual average product price
- Product rankings based on annual average prices

### 04 - Product Seasonality

![Product Seasonality](screenshots/04_product_seasonality.png)

**Objective:** Explore monthly price fluctuations and trends.

Features:

- Monthly observed prices
- Three-month moving average (MM3)
- Twelve-month moving average (MM12)
- Seasonal price profiles
- Interactive product selection

The seasonal analysis uses complete years from 2020 to 2025
to ensure consistent month-to-month comparisons.

---

## Key Findings

### 1. Significant Price Increases

Several products experienced substantial price increases
between January 2020 and September 2026.

Examples:

- Vegetable oil (3 litres): +117.41%
- Ground beef (per kilogram): +76.99%

### 2. Categories with Strong Price Growth

The following categories experienced increases exceeding
40% in their average prices:

- Baby products
- Beverages
- Meat
- Oils and condiments

The 40% threshold is an analytical criterion defined
for this project.

### 3. Seasonal Price Patterns

Fresh tomatoes exhibit recurring seasonal price fluctuations.

Prices generally tend to be higher during winter months
and lower during warmer months.

### 4. Corrections After Historical Peaks

Several products experienced significant price declines
after reaching their historical maximum.

Examples:

| Product | Decline from Historical Peak |
|---|---:|
| Celery | -43.12% |
| Cucumber | -38.40% |
| Cantaloupe | -36.13% |
| Olive oil | -35.59% |
| Broccoli | -33.63% |
| Avocado | -32.66% |
| Vegetable oil | -27.76% |

A decline from the historical maximum does not necessarily
mean that a product returned to its January 2020 price.

For more details, see [Business Conclusions](docs/conclusions.md).

---

## Methodological Limitations

Several limitations must be considered:

1. Products are sold in different quantities and units.
2. Absolute prices are not normalized per kilogram or litre.
3. Category averages are influenced by product price levels.
4. The analysis does not use consumer expenditure weights.
5. Data for 2026 is incomplete.
6. Seasonal patterns do not establish causation.
7. The calculated price changes are not official inflation rates.

The analysis describes price changes within the selected dataset
and should not be interpreted as an official Canadian
Consumer Price Index calculation.

---

## Repository Structure

```text
food-price-analysis-canada/
|
|-- data/
|   |-- raw/
|   |-- processed/
|
|-- database/
|
|-- sql/
|   |-- 01_create_table.sql
|   |-- 02_load_data.sql
|   |-- 03_data_validation.sql
|   |-- 03b_clean_price_column.sql
|   |-- 04_price_increase.sql
|   |-- 05_yearly_inflation.sql
|   |-- 06_moving_average.sql
|   |-- 07_ranking_products.sql
|
|-- excel/
|
|-- powerbi/
|   |-- food_price_dashboard.pbix
|
|-- screenshots/
|
|-- docs/
|   |-- business_questions.md
|   |-- conclusions.md
|   |-- data_dictionary.md
|
|-- README.md
|-- .gitignore
```

---

## How to Explore the Project

1. Review the dataset in `data/`.
2. Explore the SQL scripts in `sql/`.
3. Open the Excel workbook to review the preparation process.
4. Open `powerbi/food_price_dashboard.pbix` using Power BI Desktop.
5. Use the interactive filters to explore products, categories
   and yearly trends.
6. Review the business conclusions in `docs/conclusions.md`.

The SQLite database can be reconstructed from the processed
dataset using the SQL preparation scripts.

---

## Project Outcome

This project demonstrates an end-to-end analytical workflow:

Raw Data
→ Data Cleaning
→ Data Transformation
→ SQL Analysis
→ Business Intelligence
→ Data Visualization
→ Business Insights

The objective was not only to develop technical skills,
but also to translate real-world data into meaningful
business questions and understandable conclusions.