-- Sales Performance Dashboard
-- Step 1: database setup, data load and cleaning (MySQL)

CREATE DATABASE IF NOT EXISTS sales_project;
USE sales_project;

CREATE TABLE IF NOT EXISTS superstore (
  row_id INT,
  order_id VARCHAR(20),
  order_date_raw VARCHAR(12),
  ship_date_raw VARCHAR(12),
  ship_mode VARCHAR(20),
  customer_id VARCHAR(15),
  customer_name VARCHAR(60),
  segment VARCHAR(20),
  country VARCHAR(40),
  city VARCHAR(50),
  state VARCHAR(40),
  postal_code VARCHAR(10),
  region VARCHAR(15),
  product_id VARCHAR(20),
  category VARCHAR(30),
  sub_category VARCHAR(30),
  product_name VARCHAR(255),
  sales DECIMAL(12,4)
);

-- Load the CSV (9,800 rows). Change the path to your MySQL Uploads folder.
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/train.csv'
INTO TABLE superstore
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

-- Check: should return 9800
SELECT COUNT(*) FROM superstore;

SET SQL_SAFE_UPDATES = 0;

-- Convert the text dates (day/month/year) into real DATE columns
ALTER TABLE superstore ADD COLUMN order_date DATE, ADD COLUMN ship_date DATE;

UPDATE superstore
SET order_date = STR_TO_DATE(order_date_raw, '%d/%m/%Y'),
    ship_date  = STR_TO_DATE(ship_date_raw,  '%d/%m/%Y');

-- Fix 11 missing postal codes (all Burlington, Vermont)
UPDATE superstore
SET postal_code = '05401'
WHERE city = 'Burlington' AND state = 'Vermont'
  AND (postal_code IS NULL OR postal_code = '');

-- Check: no failed dates, and shipping takes about 0 to 7 days
SELECT COUNT(*) AS bad_dates
FROM superstore
WHERE order_date IS NULL OR ship_date IS NULL;

SELECT MIN(order_date), MAX(order_date),
       MIN(DATEDIFF(ship_date, order_date)) AS min_days_to_ship,
       MAX(DATEDIFF(ship_date, order_date)) AS max_days_to_ship
FROM superstore;