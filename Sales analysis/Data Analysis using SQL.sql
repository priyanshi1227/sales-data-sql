/* =========================================================
   Project: Sales Data Analysis using SQL
   Level: Basic
   Database: sales
   ========================================================= */


/* ---------------------------------------------------------
   1. Database Overview – Tables and Row Counts
   --------------------------------------------------------- */
SELECT 
    TABLE_SCHEMA,
    TABLE_NAME,
    TABLE_ROWS
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'sales';


/* ---------------------------------------------------------
   2. First and Last Transaction Date
   --------------------------------------------------------- */
SELECT 'First Date' AS label, MIN(order_date) AS date_value
FROM sales.transactions
UNION
SELECT 'Last Date', MAX(order_date)
FROM sales.transactions;


/* ---------------------------------------------------------
   3. Year-wise Sales (2019 & 2020)
   --------------------------------------------------------- */
SELECT 
    d.year,
    SUM(t.sales_amount) AS total_sales
FROM sales.transactions t
JOIN sales.date d
    ON t.order_date = d.date
WHERE d.year IN (2019, 2020)
GROUP BY d.year
ORDER BY d.year;


/* ---------------------------------------------------------
   4. Currency-wise Transaction Count
   --------------------------------------------------------- */
SELECT 
    currency,
    COUNT(*) AS transaction_count
FROM sales.transactions
GROUP BY currency;


/* ---------------------------------------------------------
   5. Market-wise Total Sales
   --------------------------------------------------------- */
SELECT 
    m.markets_name,
    SUM(t.sales_amount) AS total_sales
FROM sales.transactions t
JOIN sales.markets m
    ON t.market_code = m.markets_code
GROUP BY m.markets_name
ORDER BY total_sales DESC;


/* ---------------------------------------------------------
   6. Year-wise Revenue and Cost
   --------------------------------------------------------- */
SELECT 
    YEAR(order_date) AS year,
    SUM(sales_amount) AS total_revenue,
    SUM(cost_price) AS total_cost
FROM sales.transactions
GROUP BY YEAR(order_date)
ORDER BY year;


/* ---------------------------------------------------------
   7. Top Performing Market by Sales (CTE)
   --------------------------------------------------------- */
WITH market_sales AS (
    SELECT 
        m.markets_name,
        SUM(t.sales_amount) AS total_sales
    FROM sales.transactions t
    JOIN sales.markets m
        ON t.market_code = m.markets_code
    GROUP BY m.markets_name
)
SELECT 
    markets_name,
    total_sales
FROM market_sales
WHERE total_sales = (SELECT MAX(total_sales) FROM market_sales);
