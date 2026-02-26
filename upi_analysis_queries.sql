-- End-to-End SQL Project on Indian UPI Transaction Analysis

-- DATABASE CREATED
CREATE DATABASE IF NOT EXISTS upi_project;
USE upi_project;


-- DATA PROFILING
-- Total Rows
SELECT COUNT(*) FROM upi_transactions;

-- First 10 Rows
SELECT * FROM upi_transactions LIMIT 10;

-- Table Structure
DESCRIBE upi_transactions;

-- Checking amount problems
SELECT COUNT(*)
FROM upi_transactions
WHERE amount = 0;

-- Checking Status 
SELECT DISTINCT status FROM upi_transactions;

-- Checking City Problems
SELECT COUNT(*) 
FROM upi_transactions
WHERE city = '' OR city IS NULL;

-- DATA CLEANING
-- Fixing Status Column
UPDATE upi_transactions
SET status = TRIM(UPPER(status));

UPDATE upi_transactions
SET status = 'FAILED'
WHERE status = 'FAIL';

SELECT DISTINCT status FROM upi_transactions;

-- Checking UPI 
SELECT DISTINCT upi_app 
FROM upi_transactions;

UPDATE upi_transactions
SET upi_app = TRIM(UPPER(upi_app));

UPDATE upi_transactions
SET upi_app = 'Google Pay'
WHERE upi_app = 'Gpay';

SELECT DISTINCT upi_app 
FROM upi_transactions;

-- Fixing Transaction Type
UPDATE upi_transactions 
SET transaction_type = TRIM(UPPER(transaction_type));

SELECT DISTINCT transaction_type
FROM upi_transactions;

-- Fixing City
UPDATE upi_transactions
SET city = 'UNKNOWN'
WHERE city IS NULL OR TRIM(city) = '';

SELECT COUNT(*) 
FROM upi_transactions
WHERE city = 'UNKNOWN';

-- Fixing Transaction Date
SELECT transaction_date 
FROM upi_transactions
LIMIT 5;

ALTER TABLE upi_transactions
ADD COLUMN transaction_datetime DATETIME;

UPDATE upi_transactions
SET transaction_datetime = STR_TO_DATE(transaction_date, '%Y-%m-%d %H:%i:%s');

SELECT transaction_date, transaction_datetime
FROM upi_transactions
LIMIT 5;

-- Business Analysis Queries

-- Total Transaction Amount
SELECT ROUND(SUM(amount),2) AS total_transaction_amount
FROM upi_transactions;

-- Count Total Transactions
SELECT COUNT(transaction_id) AS total_transaction
FROM upi_transactions;

-- Success vs Failed Transactions
SELECT status, COUNT(*) AS total
FROM upi_transactions
GROUP BY status;

-- Top UPI Apps by Transaction Count
SELECT upi_app, COUNT(*) AS total_transaction
FROM upi_transactions
GROUP BY upi_app
ORDER BY total_transaction DESC;

-- Total Amount by UPI App
SELECT upi_app, ROUND(SUM(amount),2) AS total_amount
FROM upi_transactions
GROUP BY upi_app;

-- Transactions Per Year
SELECT YEAR(transaction_datetime) AS year,
	   COUNT(*) AS total_transactions
FROM upi_transactions 
GROUP BY YEAR(transaction_datetime)
ORDER BY year;

-- Transactions Per Month
SELECT MONTH(transaction_datetime) AS month,
	   COUNT(*) AS total_transactions
FROM upi_transactions 
GROUP BY MONTH(transaction_datetime)
ORDER BY month;

-- Monthly Revenue Trend
SELECT YEAR(transaction_datetime) AS year,
       MONTH(transaction_datetime) AS month,
       ROUND(SUM(amount),2) AS total_amount
FROM upi_transactions
GROUP BY YEAR(transaction_datetime), MONTH(transaction_datetime)
ORDER BY year, month;

-- Peak Transaction Day
SELECT DATE(transaction_datetime) AS transaction_day,
       COUNT(*) AS total_transactions
FROM upi_transactions
GROUP BY DATE(transaction_datetime)
ORDER BY total_transactions DESC
LIMIT 5;

-- Success Rate %
SELECT
     COUNT(*) AS total_transactions,
     SUM(CASE WHEN status = 'SUCCESS' THEN 1 ELSE 0 END) AS successful_transactions,
     ROUND(SUM( CASE WHEN status = 'SUCCESS' THEN 1 ELSE 0 END) * 100/ COUNT(*),2)
     AS success_rate_percentage
FROM upi_transactions;

-- Banks with More Than 500 Transactions
SELECT bank_name,
       COUNT(*) AS total_transaction
FROM upi_transactions
GROUP BY bank_name
HAVING  total_transaction > 500
ORDER BY total_transaction DESC;

-- Average Transaction Amount by Status
SELECT status,
       ROUND(AVG(amount),2) AS average_amount
FROM upi_transactions
GROUP BY status;

-- Transactions Above Average Amount
SELECT transaction_id,
	    amount
FROM upi_transactions
WHERE amount > (SELECT AVG(amount)
           FROM upi_transactions)
ORDER BY amount DESC
LIMIT 5;

-- City with Highest Total Transactions
SELECT city, COUNT(*) AS total_transaction
FROM upi_transactions
WHERE city != 'UNKNOWN'
GROUP BY city
ORDER BY total_transaction DESC
LIMIT 1;

-- Each Transaction + Overall Average Amount
SELECT transaction_id,
	   amount,
       AVG(amount) OVER () AS overall_avg_amount
FROM upi_transactions;

-- Transactions Rank by Amount
SELECT transaction_id,
	   amount,
       RANK() OVER(ORDER BY amount DESC) AS rank_by_amount
FROM upi_transactions;

-- Top 3 Transactions Per Bank
SELECT *
FROM (
     SELECT 
          bank_name,
          transaction_id,
          amount,
          RANK() OVER(PARTITION BY bank_name ORDER BY amount DESC) AS rnk
	FROM upi_transactions
    ) AS ranked
    WHERE rnk <=3;
    
    -- Running Total of Transactions Over Time
    SELECT 
        transaction_datetime,
        amount,
        SUM(amount) OVER(ORDER BY transaction_datetime) AS  running_total
FROM upi_transactions;

-- Dense Rank
SELECT 
    upi_app,
    SUM(amount) AS total_amount,
    DENSE_RANK() OVER(ORDER BY SUM(amount) DESC) AS app_rank
FROM upi_transactions
GROUP BY upi_app;
