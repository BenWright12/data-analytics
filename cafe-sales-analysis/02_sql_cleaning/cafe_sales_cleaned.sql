-- Full SQL code for the cleaning process of the cafe-sales dataset




-- ITEM COLUMN -- 

-- Reviewing the distinct values in the item column
SELECT DISTINCT item FROM `cafe-sales`.raw_cafe_sales_dataset;

-- Removing null or '' values in the item column
DELETE FROM `cafe-sales`.raw_cafe_sales_dataset 
WHERE item IS NULL 
OR item = '';

-- There is a large sum of 'UNKNOWN' items in the table
-- Further analysing the UNKNOWN values
SELECT * FROM `cafe-sales`.raw_cafe_sales_dataset
WHERE item = 'UNKNOWN';
-- I have discovered that along with the 'UNKNOWN' value in the item column, there are multiple other errors in the table associated with them spanning across the 'Total Spent', 'Payment Method' and 'Location' columns
-- Counting how many rows compared to the whole table are UNKNOWN
SELECT COUNT(item) FROM `cafe-sales`.raw_cafe_sales_dataset
WHERE item = 'UNKNOWN';

SELECT COUNT(item) FROM `cafe-sales`.raw_cafe_sales_dataset;

-- This means that 304 rows (events) out of 8713 are very likely errors within the table and need removing as corresponding information in other columns don't add up.
-- Instead of keeping them in the table I shall remove them to make sure the data is clean for more accurate results when analysing the data
DELETE FROM `cafe-sales`.raw_cafe_sales_dataset 
WHERE item ='UNKNOWN';

-- Reviewing the dataset on the 'ERROR' value basis for further insight
SELECT * FROM `cafe-sales`.raw_cafe_sales_dataset
WHERE item = 'ERROR';
-- I am choosing to keep the values where 'ERROR' is present due to insights on a technical stand point of view, meaning the cafe's system could require frequent updates throughout the year. 
-- Alternatively making sure on a staffing aspect that when the transactions go through, there are no error warning as the payments might not go through causing loss of income.



-- QUANTITY COLUMN --

-- Reviewing the distinct values in the item column
SELECT DISTINCT Quantity FROM `cafe-sales`.raw_cafe_sales_dataset;
-- All values appear correct

-- PRICE PER UNIT COLUMN --
-- Reviewing the distinct values in the item column
SELECT DISTINCT `Price Per Unit` FROM `cafe-sales`.raw_cafe_sales_dataset;
-- All values appear correct



-- TOTAL SPENT COLUMN -- 

-- Reviewing the distinct values in the item column
SELECT DISTINCT `Total Spent` FROM `cafe-sales`.raw_cafe_sales_dataset;
-- There are multiple 'UNKNOWN', blank spaces and 'ERROR' values in this column

-- Removing all blank space values
DELETE FROM `cafe-sales`.raw_cafe_sales_dataset 
WHERE `Total Spent` IS NULL 
OR `Total Spent` = '';

-- Removing all "UNKNOWN" values
DELETE FROM `cafe-sales`.raw_cafe_sales_dataset 
WHERE `Total Spent` = 'UNKNOWN';

-- Removing all "ERROR" values
DELETE FROM `cafe-sales`.raw_cafe_sales_dataset 
WHERE `Total Spent` = 'ERROR';



-- PAYMENT METHOD COLUMN --

-- Reviewing the distinct values in the item column
SELECT DISTINCT `payment method` FROM `cafe-sales`.raw_cafe_sales_dataset;

-- Removing null or '' values in the item column
DELETE FROM `cafe-sales`.raw_cafe_sales_dataset 
WHERE `Payment Method` IS NULL 
OR `Payment Method` = '';

-- Removing all 'UNKNOWN' values in this column
DELETE FROM `cafe-sales`.raw_cafe_sales_dataset 
WHERE `Payment Method` = 'UNKNOWN';

-- Reviewing all rows where the value in this column is 'ERROR'
-- I am choosing to keep the 'ERROR' values in this table as this can show potential profit loss, either due to system malfunction, customer insufficient funds or human error
SELECT * FROM `cafe-sales`.raw_cafe_sales_dataset
where `payment method` = 'ERROR';



-- LOCATION COLUMN -- 

-- Reviewing the distinct values in the item column
SELECT distinct Location FROM `cafe-sales`.raw_cafe_sales_dataset;

-- Removing all values that are not either 'In-store' or 'Takeaway'
DELETE FROM `cafe-sales`.raw_cafe_sales_dataset 
WHERE Location IS NULL 
OR Location = '';

DELETE FROM `cafe-sales`.raw_cafe_sales_dataset 
WHERE Location = 'UNKNOWN';

DELETE FROM `cafe-sales`.raw_cafe_sales_dataset 
WHERE Location = 'ERROR';



-- TRANSACTION DATE COLUMN -- 

-- Reviewing the distinct values in the item column
SELECT distinct `Transaction Date` FROM `cafe-sales`.raw_cafe_sales_dataset;

-- Removing all 'UNKNOWN' values in this column
DELETE FROM `cafe-sales`.raw_cafe_sales_dataset 
WHERE `Transaction Date` = 'UNKNOWN';

-- Removing all '' values in this column
DELETE FROM `cafe-sales`.raw_cafe_sales_dataset 
WHERE `Transaction Date` = '';

-- Removing all 'ERROR' values in this column
DELETE FROM `cafe-sales`.raw_cafe_sales_dataset 
WHERE `Transaction Date` = 'ERROR';

-- REVIEWING THE DATASET --
SELECT * FROM `cafe-sales`.raw_cafe_sales_dataset;
-- Dataset cleaned and ready for analysis