-- Full SQL code for cleaning of each dataset




-- RAVENSTACK_ACCOUNTS --

-- Viewing 50 rows in the dataset 
SELECT * FROM ravenstack.ravenstack_accounts
limit 50;

-- FORMATTING THE 'COUNTRY' COLUMN FROM ALPHA 2 TO ALPHA 3 
-- Formatting 'US' to 'USA'
UPDATE ravenstack.ravenstack_accounts
SET country = CASE
WHEN country = 'US' THEN 'USA'
WHEN country = 'UK' THEN 'GBR'
WHEN country = 'DE' THEN 'DEU'
WHEN country = 'AU' THEN 'AUS'
WHEN country = 'IN' THEN 'IND'
WHEN country = 'CA' THEN 'CAD'
WHEN country = 'FR' THEN 'FRA'
ELSE country 
END
WHERE country IN ('US', 'UK', 'DE', 'AU', 'IN', 'CA', 'FR');

-- FORMATTING THE 'SIGNUP_DATE' COLUMN 
-- Adding a new varchar column exactly where the old one is
ALTER TABLE ravenstack.ravenstack_accounts 
ADD COLUMN signup_date_new VARCHAR(20) AFTER country; 

-- Populating the new column with the formatted dates from the old column
UPDATE ravenstack.ravenstack_accounts 
SET signup_date_new = DATE_FORMAT(signup_date, '%d/%m/%Y');

-- Removing the original date column
ALTER TABLE ravenstack.ravenstack_accounts 
DROP COLUMN signup_date;

-- Renaming the new column to the original name
ALTER TABLE ravenstack.ravenstack_accounts 
RENAME COLUMN signup_date_new TO signup_date;

-- REVIEWING THE DATASET AGAIN 
-- All alterations are correct
SELECT * FROM ravenstack.ravenstack_accounts;





-- RAVENSTACK_CHURN_EVENTS --

-- Viewing 50 row in the dataset 
SELECT * FROM ravenstack.ravenstack_churn_events
LIMIT 50;

-- FORMATTING THE 'CHURN_DATE' COLUMN 
-- Adding a new varchar column exactly where the old one is
ALTER TABLE ravenstack.ravenstack_churn_events 
ADD COLUMN churn_date_new VARCHAR(20) AFTER account_id; 

-- Populating the new column with the formatted dates from the old column
UPDATE ravenstack.ravenstack_churn_events 
SET churn_date_new = DATE_FORMAT(churn_date, '%d/%m/%Y');

-- Removing the original date column
ALTER TABLE ravenstack.ravenstack_churn_events 
DROP COLUMN churn_date;

-- Renaming the new column to the original name
ALTER TABLE ravenstack.ravenstack_churn_events 
RENAME COLUMN churn_date_new TO churn_date;

-- REVIEWING THE DATASET AGAIN 
SELECT * FROM ravenstack.ravenstack_churn_events;

-- FORMATTING THE 'REFUND_AMOUNT_USD' TO 2 DECIMAL PLACES
ALTER TABLE ravenstack.ravenstack_churn_events 
MODIFY COLUMN refund_amount_usd DECIMAL(13,2);





-- RAVENSTACK_FEATURE_USAGE --

-- Viewing 50 rows in the dataset 
SELECT * FROM ravenstack.ravenstack_feature_usage
LIMIT 50;

-- FORMATTING THE 'USAGE_DATE' COLUMN 
-- Adding a new varchar column exactly where the old one is
ALTER TABLE ravenstack.ravenstack_feature_usage 
ADD COLUMN usage_date_new VARCHAR(20) AFTER subscription_id; 

-- Populating the new column with the formatted dates from the old column
UPDATE ravenstack.ravenstack_feature_usage 
SET usage_date_new = DATE_FORMAT(usage_date, '%d/%m/%Y');

-- Removing the original date column
ALTER TABLE ravenstack.ravenstack_feature_usage 
DROP COLUMN usage_date;

-- Renaming the new column to the original name
ALTER TABLE ravenstack.ravenstack_feature_usage 
RENAME COLUMN usage_date_new TO usage_date;

-- REVIEWING THE DATASET AGAIN 
-- All alterations are correct
SELECT * FROM ravenstack.ravenstack_churn_events;





-- RAVENSTACK_SUBSCRIPTIONS --

-- Viewing 50 rows in the dataset 
SELECT * FROM ravenstack.ravenstack_subscriptions 
LIMIT 50;

-- FORMATTING THE 'START_DATE' COLUMN 
-- Adding a new varchar column exactly where the old one is
ALTER TABLE ravenstack.ravenstack_subscriptions  
ADD COLUMN start_date_new VARCHAR(20) AFTER account_id; 

-- Populating the new column with the formatted dates from the old column
UPDATE ravenstack.ravenstack_subscriptions 
SET start_date_new = DATE_FORMAT(start_date, '%d/%m/%Y');

-- Removing the original date column
ALTER TABLE ravenstack.ravenstack_subscriptions  
DROP COLUMN start_date;

-- Renaming the new column to the original name
ALTER TABLE ravenstack.ravenstack_subscriptions  
RENAME COLUMN start_date_new TO start_date;

-- REVIEWING THE DATASET AGAIN FOR ERRORS
-- No errors found
SELECT * FROM ravenstack.ravenstack_subscriptions;

-- FORMATTING THE 'END_DATE' COLUMN 
-- Adding a new varchar column exactly where the old one is
ALTER TABLE ravenstack.ravenstack_subscriptions  
ADD COLUMN end_date_new VARCHAR(20) AFTER start_date; 

-- Populating the new column with the formatted dates from the old column
-- Null is taking the place of the 'on going' subscriptions that currently don't have an end date
UPDATE ravenstack.ravenstack_subscriptions 
SET end_date_new = CASE 
    -- If the date is available it will be formatted
    WHEN end_date IS NOT NULL AND end_date > '0000-00-00' 
		THEN DATE_FORMAT(end_date, '%d/%m/%Y')
    -- If there's a gap in the data, keep it as null
    ELSE NULL
    END;

-- Removing the original date column
ALTER TABLE ravenstack.ravenstack_subscriptions  
DROP COLUMN end_date;

-- Renaming the new column to the original name
ALTER TABLE ravenstack.ravenstack_subscriptions  
RENAME COLUMN end_date_new TO end_date;

-- REVIEWING THE DATASET AGAIN FOR ERRORS
-- No errors found
SELECT * FROM ravenstack.ravenstack_subscriptions;

-- FORMATTING THE 'MRR_AMOUNT' TO 2 DECIMAL PLACES
ALTER TABLE ravenstack.ravenstack_subscriptions  
MODIFY COLUMN mrr_amount DECIMAL(13,2);

-- FORMATTING THE 'ARR_AMOUNT' TO 2 DECIMAL PLACES
ALTER TABLE ravenstack.ravenstack_subscriptions  
MODIFY COLUMN arr_amount DECIMAL(13,2);

-- REVIEWING THE DATASET AGAIN
-- All alterations are correct
SELECT * FROM ravenstack.ravenstack_subscriptions 
LIMIT 51;





-- RAVENSTACK_SUPPORT_TICKETS --

-- Viewing 50 rows in the dataset 
SELECT * FROM ravenstack.ravenstack_support_tickets 
LIMIT 50;

-- FORMATTING THE 'SUBMITTED_AT' COLUMN 
-- Adding a new varchar column exactly where the old one is
ALTER TABLE ravenstack.ravenstack_support_tickets
ADD COLUMN submitted_at_new VARCHAR(20) AFTER account_id;

-- Populating the new column with the formatted dates from the old column
UPDATE ravenstack.ravenstack_support_tickets
SET submitted_at_new = DATE_FORMAT(submitted_at, '%d/%m/%Y');

-- Removing the original submitted at column
ALTER TABLE ravenstack.ravenstack_support_tickets
DROP submitted_at;

-- Renaming the new column to the original name
ALTER TABLE ravenstack.ravenstack_support_tickets
RENAME COLUMN submitted_at_new TO submitted_at;

-- REVIEWING THE DATASET
-- All alterations are correct
SELECT * FROM ravenstack.ravenstack_support_tickets;

-- FORMATTING THE 'CLOSED_AT' COLUMN 
-- Adding a new varchar column exactly where the old one is
ALTER TABLE ravenstack.ravenstack_support_tickets
ADD COLUMN closed_at_new VARCHAR(20) AFTER submitted_at;

-- Populating the new column with the formatted dates and time from the old column
UPDATE ravenstack.ravenstack_support_tickets
SET closed_at_new = CASE 
	WHEN closed_at IS NOT NULL AND closed_at > '0000-00-00 00:00:00'
		THEN date_format(closed_at, '%d/%m/%Y %H:%i:%s')
	ELSE NULL
END;

-- Removing the original closed at column
ALTER TABLE ravenstack.ravenstack_support_tickets
DROP COLUMN closed_at;

-- Renaming the new column to the original name
ALTER TABLE ravenstack.ravenstack_support_tickets
RENAME COLUMN closed_at_new TO closed_at;

-- FORMATTING THE 'SATISFACTION_SCORE' COLUMN
-- Adding a new float column to alter the format (more forgiving than a decimal)
ALTER TABLE ravenstack.ravenstack_support_tickets 
ADD COLUMN satisfaction_score_new FLOAT AFTER satisfaction_score;

-- Runing a math-based update as the text has gaps ' ' in the rows
UPDATE ravenstack.ravenstack_support_tickets 
SET satisfaction_score_new = (TRIM(satisfaction_score) + 0)
WHERE TRIM(satisfaction_score) != '';

-- Altering the type to decimal so there is a 1dp rating throughout the table
ALTER TABLE ravenstack.ravenstack_support_tickets  
MODIFY COLUMN satisfaction_score_new DECIMAL(2,1);

-- Removing the original satisfaction score column
ALTER TABLE ravenstack.ravenstack_support_tickets
DROP COLUMN satisfaction_score;

-- Renaming the new column to the original name
ALTER TABLE ravenstack.ravenstack_support_tickets
RENAME COLUMN satisfaction_score_new TO satisfaction_score;

-- FINAL REVIEW OF THE DATASET
-- All alterations are correct, no errors found
SELECT * FROM ravenstack.ravenstack_support_tickets;