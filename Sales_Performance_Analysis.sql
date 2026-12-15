/*
=========================================================
PROJECT: SALES PERFORMANCE ANALYSIS
AUTHOR: Laura Fanjul
DATABASE: Snowflake
SCHEMA: SALES_ANALYSIS

DESCRIPTION:
Business analysis of sales performance, customer
profitability, geographical distribution and sales trends.

DATA:
Synthetic dataset containing 20 accounts and 200 sales
transactions.

TOOLS:
SQL | Snowflake

=========================================================
*/


-- =====================================================
-- 01. DATABASE AND SCHEMA CREATION
-- =====================================================

CREATE DATABASE IF NOT EXISTS PORTFOLIO_DB;

CREATE SCHEMA IF NOT EXISTS PORTFOLIO_DB.SALES_ANALYSIS;

USE DATABASE PORTFOLIO_DB;
USE SCHEMA SALES_ANALYSIS;

-- =====================================================
-- 02. TABLE CREATION
-- =====================================================

CREATE OR REPLACE TABLE ACCOUNTS (
    ACCOUNT_ID INTEGER PRIMARY KEY,
    ACCOUNT_NAME VARCHAR(100),
    INDUSTRY VARCHAR(50),
    COUNTRY VARCHAR(50),
    REGION VARCHAR(50),
    ACCOUNT_SIZE VARCHAR(20)
);

CREATE OR REPLACE TABLE SALES (
    SALE_ID INTEGER PRIMARY KEY,
    ACCOUNT_ID INTEGER,
    SALE_DATE DATE,
    PRODUCT VARCHAR(50),
    QUANTITY INTEGER,
    UNIT_PRICE DECIMAL(10,2),
    UNIT_COST DECIMAL(10,2),
    SALES_REP VARCHAR(50)
);

-- =====================================================
-- 03. DATA INSERTION
-- =====================================================

INSERT INTO ACCOUNTS (
    ACCOUNT_ID,
    ACCOUNT_NAME,
    INDUSTRY,
    COUNTRY,
    REGION,
    ACCOUNT_SIZE
)
VALUES
(1, 'TechNova', 'Technology', 'Spain', 'Europe', 'Large'),
(2, 'GreenEnergy', 'Energy', 'Germany', 'Europe', 'Large'),
(3, 'RetailPro', 'Retail', 'France', 'Europe', 'Medium'),
(4, 'DataSolutions', 'Technology', 'USA', 'North America', 'Large'),
(5, 'FoodMarket', 'Food', 'Spain', 'Europe', 'Medium'),
(6, 'AutoDrive', 'Automotive', 'Germany', 'Europe', 'Large'),
(7, 'HealthPlus', 'Healthcare', 'UK', 'Europe', 'Medium'),
(8, 'CloudSystems', 'Technology', 'USA', 'North America', 'Large'),
(9, 'FashionHub', 'Retail', 'Italy', 'Europe', 'Small'),
(10, 'BuildCorp', 'Construction', 'Spain', 'Europe', 'Large'),
(11, 'FinTechPro', 'Finance', 'UK', 'Europe', 'Large'),
(12, 'AgriWorld', 'Agriculture', 'France', 'Europe', 'Medium'),
(13, 'SmartLogistics', 'Logistics', 'Netherlands', 'Europe', 'Medium'),
(14, 'MediaGroup', 'Media', 'USA', 'North America', 'Large'),
(15, 'EcoProducts', 'Retail', 'Spain', 'Europe', 'Small'),
(16, 'BioHealth', 'Healthcare', 'Germany', 'Europe', 'Medium'),
(17, 'DigitalWorks', 'Technology', 'Italy', 'Europe', 'Small'),
(18, 'GlobalTrade', 'Logistics', 'USA', 'North America', 'Large'),
(19, 'UrbanLiving', 'Retail', 'France', 'Europe', 'Small'),
(20, 'PowerGrid', 'Energy', 'UK', 'Europe', 'Large');

-- =====================================================
-- 04. SALES DATA GENERATION
-- =====================================================

INSERT INTO SALES (
    SALE_ID,
    ACCOUNT_ID,
    SALE_DATE,
    PRODUCT,
    QUANTITY,
    UNIT_PRICE,
    UNIT_COST,
    SALES_REP
)
WITH GENERATED_SALES AS (
    SELECT
        ROW_NUMBER() OVER (ORDER BY SEQ4()) AS RN
    FROM TABLE(GENERATOR(ROWCOUNT => 200))
)
SELECT
    RN,
    MOD(RN - 1, 20) + 1,
    DATEADD(DAY, -MOD(RN * 7, 365), CURRENT_DATE())::DATE,
    CASE MOD(RN, 5)
        WHEN 0 THEN 'Software'
        WHEN 1 THEN 'Hardware'
        WHEN 2 THEN 'Consulting'
        WHEN 3 THEN 'Cloud Services'
        ELSE 'Data Analytics'
    END,
    MOD(RN * 3, 20) + 1,
    CASE MOD(RN, 5)
        WHEN 0 THEN 500 + MOD(RN * 17, 100)
        WHEN 1 THEN 300 + MOD(RN * 17, 100)
        WHEN 2 THEN 800 + MOD(RN * 17, 100)
        WHEN 3 THEN 200 + MOD(RN * 17, 100)
        ELSE 600 + MOD(RN * 17, 100)
    END,
    CASE MOD(RN, 5)
        WHEN 0 THEN 250
        WHEN 1 THEN 180
        WHEN 2 THEN 400
        WHEN 3 THEN 100
        ELSE 300
    END,
    CASE MOD(RN, 4)
        WHEN 0 THEN 'Laura'
        WHEN 1 THEN 'Carlos'
        WHEN 2 THEN 'Marta'
        ELSE 'Daniel'
    END
FROM GENERATED_SALES;

-- =====================================================
-- 05. DATA VALIDATION
-- =====================================================

SELECT COUNT(*) AS TOTAL_ACCOUNTS
FROM ACCOUNTS;

SELECT COUNT(*) AS TOTAL_SALES
FROM SALES;

SELECT DISTINCT PRODUCT
FROM SALES
ORDER BY PRODUCT;

SELECT *
FROM ACCOUNTS
ORDER BY ACCOUNT_ID;

SELECT *
FROM SALES
ORDER BY SALE_ID;

-- =====================================================
-- 06. SALES PERFORMANCE ANALYSIS
-- =====================================================

-- 6.1 Overall sales performance

SELECT
    COUNT(*) AS TOTAL_TRANSACTIONS,
    SUM(QUANTITY) AS TOTAL_UNITS_SOLD,
    SUM(QUANTITY * UNIT_PRICE) AS TOTAL_REVENUE,
    SUM(QUANTITY * UNIT_COST) AS TOTAL_COST,
    SUM(QUANTITY * (UNIT_PRICE - UNIT_COST)) AS TOTAL_PROFIT,
    ROUND(
        SUM(QUANTITY * (UNIT_PRICE - UNIT_COST))
        / NULLIF(SUM(QUANTITY * UNIT_PRICE), 0) * 100,
        2
    ) AS PROFIT_MARGIN_PCT
FROM SALES;


-- 6.2 Sales performance by product

SELECT
    PRODUCT,
    SUM(QUANTITY) AS TOTAL_UNITS_SOLD,
    SUM(QUANTITY * UNIT_PRICE) AS TOTAL_REVENUE
FROM SALES
GROUP BY PRODUCT
ORDER BY TOTAL_REVENUE DESC;


-- 6.3 Profitability by product

SELECT
    PRODUCT,
    SUM(QUANTITY) AS TOTAL_UNITS,
    SUM(QUANTITY * UNIT_PRICE) AS TOTAL_REVENUE,
    SUM(QUANTITY * UNIT_COST) AS TOTAL_COST,
    SUM(QUANTITY * (UNIT_PRICE - UNIT_COST)) AS TOTAL_PROFIT,
    ROUND(
        SUM(QUANTITY * (UNIT_PRICE - UNIT_COST))
        / NULLIF(SUM(QUANTITY * UNIT_PRICE), 0) * 100,
        2
    ) AS PROFIT_MARGIN_PCT
FROM SALES
GROUP BY PRODUCT
ORDER BY TOTAL_PROFIT DESC;

-- =====================================================
-- 07. GEOGRAPHICAL AND INDUSTRY ANALYSIS
-- =====================================================

-- 7.1 Sales performance by region

SELECT
    A.REGION,
    SUM(S.QUANTITY * S.UNIT_PRICE) AS TOTAL_REVENUE,
    SUM(S.QUANTITY * (S.UNIT_PRICE - S.UNIT_COST)) AS TOTAL_PROFIT,
    ROUND(
        SUM(S.QUANTITY * (S.UNIT_PRICE - S.UNIT_COST))
        / NULLIF(SUM(S.QUANTITY * S.UNIT_PRICE), 0) * 100,
        2
    ) AS PROFIT_MARGIN_PCT
FROM SALES S
INNER JOIN ACCOUNTS A
    ON S.ACCOUNT_ID = A.ACCOUNT_ID
GROUP BY A.REGION
ORDER BY TOTAL_REVENUE DESC;


-- 7.2 Sales performance by industry

SELECT
    A.INDUSTRY,
    COUNT(DISTINCT A.ACCOUNT_ID) AS TOTAL_CLIENTS,
    SUM(S.QUANTITY * S.UNIT_PRICE) AS TOTAL_REVENUE,
    SUM(S.QUANTITY * (S.UNIT_PRICE - S.UNIT_COST)) AS TOTAL_PROFIT,
    ROUND(
        SUM(S.QUANTITY * (S.UNIT_PRICE - S.UNIT_COST))
        / NULLIF(SUM(S.QUANTITY * S.UNIT_PRICE), 0) * 100,
        2
    ) AS PROFIT_MARGIN_PCT
FROM SALES S
INNER JOIN ACCOUNTS A
    ON S.ACCOUNT_ID = A.ACCOUNT_ID
GROUP BY A.INDUSTRY
ORDER BY TOTAL_REVENUE DESC;


-- 7.3 Sales performance by country

SELECT
    A.COUNTRY,
    COUNT(DISTINCT A.ACCOUNT_ID) AS TOTAL_CLIENTS,
    SUM(S.QUANTITY * S.UNIT_PRICE) AS TOTAL_REVENUE,
    SUM(S.QUANTITY * (S.UNIT_PRICE - S.UNIT_COST)) AS TOTAL_PROFIT,
    ROUND(
        SUM(S.QUANTITY * (S.UNIT_PRICE - S.UNIT_COST))
        / NULLIF(SUM(S.QUANTITY * S.UNIT_PRICE), 0) * 100,
        2
    ) AS PROFIT_MARGIN_PCT
FROM SALES S
INNER JOIN ACCOUNTS A
    ON S.ACCOUNT_ID = A.ACCOUNT_ID
GROUP BY A.COUNTRY
ORDER BY TOTAL_REVENUE DESC;

-- =====================================================
-- 08. TIME SERIES ANALYSIS
-- =====================================================

-- 8.1 Monthly sales performance

SELECT
    DATE_TRUNC('MONTH', SALE_DATE) AS SALES_MONTH,
    SUM(QUANTITY * UNIT_PRICE) AS TOTAL_REVENUE,
    SUM(QUANTITY * (UNIT_PRICE - UNIT_COST)) AS TOTAL_PROFIT,
    COUNT(*) AS TOTAL_TRANSACTIONS
FROM SALES
GROUP BY DATE_TRUNC('MONTH', SALE_DATE)
ORDER BY SALES_MONTH;


-- 8.2 Month-over-Month revenue growth

WITH MONTHLY_SALES AS (
    SELECT
        DATE_TRUNC('MONTH', SALE_DATE) AS SALES_MONTH,
        SUM(QUANTITY * UNIT_PRICE) AS TOTAL_REVENUE
    FROM SALES
    GROUP BY DATE_TRUNC('MONTH', SALE_DATE)
),
MONTHLY_COMPARISON AS (
    SELECT
        SALES_MONTH,
        TOTAL_REVENUE,
        LAG(TOTAL_REVENUE) OVER (
            ORDER BY SALES_MONTH
        ) AS PREVIOUS_MONTH_REVENUE
    FROM MONTHLY_SALES
)
SELECT
    SALES_MONTH,
    TOTAL_REVENUE,
    PREVIOUS_MONTH_REVENUE,
    TOTAL_REVENUE - PREVIOUS_MONTH_REVENUE AS REVENUE_VARIATION,
    ROUND(
        (TOTAL_REVENUE - PREVIOUS_MONTH_REVENUE)
        / NULLIF(PREVIOUS_MONTH_REVENUE, 0) * 100,
        2
    ) AS GROWTH_PCT
FROM MONTHLY_COMPARISON
ORDER BY SALES_MONTH;

-- =====================================================
-- 09. CUSTOMER ANALYSIS
-- =====================================================

-- 9.1 Customer ranking by revenue

WITH CUSTOMER_SALES AS (
    SELECT
        A.ACCOUNT_ID,
        A.ACCOUNT_NAME,
        A.INDUSTRY,
        A.COUNTRY,
        SUM(S.QUANTITY * S.UNIT_PRICE) AS TOTAL_REVENUE,
        SUM(S.QUANTITY * (S.UNIT_PRICE - S.UNIT_COST)) AS TOTAL_PROFIT
    FROM SALES S
    INNER JOIN ACCOUNTS A
        ON S.ACCOUNT_ID = A.ACCOUNT_ID
    GROUP BY
        A.ACCOUNT_ID,
        A.ACCOUNT_NAME,
        A.INDUSTRY,
        A.COUNTRY
)
SELECT
    *,
    RANK() OVER (ORDER BY TOTAL_REVENUE DESC) AS REVENUE_RANK
FROM CUSTOMER_SALES
ORDER BY REVENUE_RANK;


-- 9.2 Customer revenue concentration

WITH CUSTOMER_REVENUE AS (
    SELECT
        A.ACCOUNT_ID,
        A.ACCOUNT_NAME,
        SUM(S.QUANTITY * S.UNIT_PRICE) AS TOTAL_REVENUE
    FROM SALES S
    INNER JOIN ACCOUNTS A
        ON S.ACCOUNT_ID = A.ACCOUNT_ID
    GROUP BY A.ACCOUNT_ID, A.ACCOUNT_NAME
)
SELECT
    ACCOUNT_NAME,
    TOTAL_REVENUE,
    ROUND(
        TOTAL_REVENUE / SUM(TOTAL_REVENUE) OVER () * 100,
        2
    ) AS REVENUE_SHARE_PCT,
    ROUND(
        SUM(TOTAL_REVENUE) OVER (
            ORDER BY TOTAL_REVENUE DESC
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) / SUM(TOTAL_REVENUE) OVER () * 100,
        2
    ) AS CUMULATIVE_REVENUE_SHARE_PCT
FROM CUSTOMER_REVENUE
ORDER BY TOTAL_REVENUE DESC;


-- 9.3 ABC customer classification

WITH CUSTOMER_REVENUE AS (
    SELECT
        A.ACCOUNT_ID,
        A.ACCOUNT_NAME,
        SUM(S.QUANTITY * S.UNIT_PRICE) AS TOTAL_REVENUE
    FROM SALES S
    INNER JOIN ACCOUNTS A
        ON S.ACCOUNT_ID = A.ACCOUNT_ID
    GROUP BY A.ACCOUNT_ID, A.ACCOUNT_NAME
),
CUSTOMER_CONCENTRATION AS (
    SELECT
        ACCOUNT_ID,
        ACCOUNT_NAME,
        TOTAL_REVENUE,
        ROUND(
            TOTAL_REVENUE / SUM(TOTAL_REVENUE) OVER () * 100,
            2
        ) AS REVENUE_SHARE_PCT,
        ROUND(
            SUM(TOTAL_REVENUE) OVER (
                ORDER BY TOTAL_REVENUE DESC
                ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
            ) / SUM(TOTAL_REVENUE) OVER () * 100,
            2
        ) AS CUMULATIVE_SHARE_PCT
    FROM CUSTOMER_REVENUE
)
SELECT
    ACCOUNT_NAME,
    TOTAL_REVENUE,
    REVENUE_SHARE_PCT,
    CUMULATIVE_SHARE_PCT,
    CASE
        WHEN CUMULATIVE_SHARE_PCT <= 80 THEN 'A'
        WHEN CUMULATIVE_SHARE_PCT <= 95 THEN 'B'
        ELSE 'C'
    END AS ABC_CATEGORY
FROM CUSTOMER_CONCENTRATION
ORDER BY TOTAL_REVENUE DESC;

-- =====================================================
-- 10. SALES REPRESENTATIVE PERFORMANCE
-- =====================================================

-- 10.1 Sales performance by representative

SELECT
    SALES_REP,
    COUNT(*) AS TOTAL_TRANSACTIONS,
    SUM(QUANTITY) AS TOTAL_UNITS_SOLD,
    SUM(QUANTITY * UNIT_PRICE) AS TOTAL_REVENUE,
    SUM(QUANTITY * (UNIT_PRICE - UNIT_COST)) AS TOTAL_PROFIT,
    ROUND(
        SUM(QUANTITY * (UNIT_PRICE - UNIT_COST))
        / NULLIF(SUM(QUANTITY * UNIT_PRICE), 0) * 100,
        2
    ) AS PROFIT_MARGIN_PCT
FROM SALES
GROUP BY SALES_REP
ORDER BY TOTAL_REVENUE DESC;


-- 10.2 Average transaction value by representative

SELECT
    SALES_REP,
    COUNT(*) AS TOTAL_TRANSACTIONS,
    SUM(QUANTITY * UNIT_PRICE) AS TOTAL_REVENUE,
    ROUND(
        SUM(QUANTITY * UNIT_PRICE) / COUNT(*),
        2
    ) AS AVERAGE_TICKET,
    ROUND(
        SUM(QUANTITY) / COUNT(*),
        2
    ) AS AVERAGE_UNITS_PER_TRANSACTION
FROM SALES
GROUP BY SALES_REP
ORDER BY AVERAGE_TICKET DESC;