/* =========================================================
   Project: Data Cleaning & Exploration using SQL
   Level: Basic
   Database: sales
   ========================================================= */


/* ---------------------------------------------------------
   1. Customer Table Overview
   --------------------------------------------------------- */
SELECT *
FROM sales.customers;


/* ---------------------------------------------------------
   2. Total Number of Customers
   --------------------------------------------------------- */
SELECT COUNT(*) AS total_customers
FROM sales.customers;


/* ---------------------------------------------------------
   3. Transactions from a Specific Market
   --------------------------------------------------------- */
SELECT *
FROM sales.transactions
WHERE market_code = 'Mark001';


/* ---------------------------------------------------------
   4. Unique Products Sold in a Specific Market
   --------------------------------------------------------- */
SELECT DISTINCT product_code
FROM sales.transactions
WHERE market_code = 'Mark001';


/* ---------------------------------------------------------
   5. Transactions in USD Currency
   --------------------------------------------------------- */
SELECT *
FROM sales.transactions
WHERE currency = 'USD';


/* ---------------------------------------------------------
   6. Transactions in Year 2020 (Using Date Table)
   --------------------------------------------------------- */
SELECT 
    t.*, 
    d.year,
    d.month_name
FROM sales.transactions t
JOIN sales.date d
    ON t.order_date = d.date
WHERE d.year = 2020;


/* ---------------------------------------------------------
   7. Total Sales Amount in 2020 (INR & USD)
   --------------------------------------------------------- */
SELECT 
    SUM(t.sales_amount) AS total_sales_2020
FROM sales.transactions t
JOIN sales.date d
    ON t.order_date = d.date
WHERE d.year = 2020
  AND t.currency IN ('INR', 'USD');


/* ---------------------------------------------------------
   8. Total Sales Amount in January 2020 (INR & USD)
   --------------------------------------------------------- */
SELECT 
    SUM(t.sales_amount) AS january_2020_sales
FROM sales.transactions t
JOIN sales.date d
    ON t.order_date = d.date
WHERE d.year = 2020
  AND d.month_name = 'January'
  AND t.currency IN ('INR', 'USD');


/* ---------------------------------------------------------
   9. Total Sales from a Specific Market in 2020
   --------------------------------------------------------- */
SELECT 
    SUM(t.sales_amount) AS market_sales_2020
FROM sales.transactions t
JOIN sales.date d
    ON t.order_date = d.date
WHERE d.year = 2020
  AND t.market_code = 'Mark001';
