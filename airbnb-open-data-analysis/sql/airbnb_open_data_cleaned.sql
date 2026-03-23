-- Due to the import process running into multiple errors, all columns data types were changed to text.


-- Cleaning the price and service fee (removing '$', commas and spaces).
UPDATE `airbnb`.airbnb_open_data_raw SET 
    price = TRIM(REPLACE(REPLACE(price, '$', ''), ',', '')),
    `service fee` = TRIM(REPLACE(REPLACE(`service fee`, '$', ''), ',', ''));

-- Cleaning dates to real sql dates if not they are set to null.
UPDATE airbnb_open_data_raw SET 
    `last review` = STR_TO_DATE(`last review`, '%m/%d/%Y')
WHERE `last review` != '' AND `last review` IS NOT NULL;

-- Empty values didn't set to null.
-- Reattempting through a different process.
-- Convert empty strings to NULL so they don't break the date conversion.
UPDATE `airbnb`.airbnb_open_data_raw 
SET `last review` = NULL 
WHERE `last review` = '' OR `last review` REGEXP '^[[:space:]]*$';
-- Note: this worked and empty values are now null.

-- Null handling for all numeric spaces in the table.
UPDATE `airbnb`.airbnb_open_data_raw SET 
    price = CASE WHEN price REGEXP '[0-9]' THEN price ELSE NULL END,
    `service fee` = CASE WHEN `service fee` REGEXP '[0-9]' THEN `service fee` ELSE NULL END,
    `lat` = CASE WHEN `lat` = '' OR `lat` = 'nan' THEN NULL ELSE `lat` END,
    `long` = CASE WHEN `long` = '' OR `long` = 'nan' THEN NULL ELSE `long` END,
    `Construction year` = CASE WHEN `Construction year` = '' OR `Construction year` = 'nan' THEN NULL ELSE `Construction year` END,
    `minimum nights` = CASE WHEN `minimum nights` = '' OR `minimum nights` = 'nan' THEN NULL ELSE `minimum nights` END,
    `number of reviews` = CASE WHEN `number of reviews` = '' OR `number of reviews` = 'nan' THEN NULL ELSE `number of reviews` END,
    `reviews per month` = CASE WHEN `reviews per month` = '' OR `reviews per month` = 'nan' THEN NULL ELSE `reviews per month` END,
    `review rate number` = CASE WHEN `review rate number` = '' OR `review rate number` = 'nan' THEN NULL ELSE `review rate number` END,
    `calculated host listings count` = CASE WHEN `calculated host listings count` = '' OR `calculated host listings count` = 'nan' THEN NULL ELSE `calculated host listings count` END,
    `availability 365` = CASE WHEN `availability 365` = '' OR `availability 365` = 'nan' THEN NULL ELSE `availability 365` END;
    
-- Correcting data types in the table.
ALTER TABLE `airbnb`.airbnb_open_data_raw MODIFY COLUMN price INT;
ALTER TABLE `airbnb`.airbnb_open_data_raw MODIFY COLUMN `service fee` INT;
ALTER TABLE `airbnb`.airbnb_open_data_raw MODIFY COLUMN lat DECIMAL(10,8);
ALTER TABLE `airbnb`.airbnb_open_data_raw MODIFY COLUMN `long` DECIMAL(11,8);
ALTER TABLE `airbnb`.airbnb_open_data_raw MODIFY COLUMN `reviews per month` DECIMAL(10,2);
ALTER TABLE `airbnb`.airbnb_open_data_raw MODIFY COLUMN `Construction year` INT;
ALTER TABLE `airbnb`.airbnb_open_data_raw MODIFY COLUMN `minimum nights` INT;
ALTER TABLE `airbnb`.airbnb_open_data_raw MODIFY COLUMN `number of reviews` INT;
ALTER TABLE `airbnb`.airbnb_open_data_raw MODIFY COLUMN `review rate number` INT;
ALTER TABLE `airbnb`.airbnb_open_data_raw MODIFY COLUMN `availability 365` INT;

-- Reviewing dataset.
SELECT * FROM `airbnb`.airbnb_open_data_raw;
-- All data types and numeric nulls are in the correct places.
-- Further analysis on blank spaces, duplicates, dropping irrelevant columns/rows, missing prices and neighbourhood's, filling in useful blanks and formatting headings required.

-- Checking if there are duplicates in the 'id' column.
SELECT 
    id, 
    COUNT(*) as times_seen
FROM `airbnb`.airbnb_open_data_raw
GROUP BY id
HAVING COUNT(*) > 1
ORDER BY times_seen DESC;
-- There are multiple duplicates within the dataset.

-- Removing duplicate id rows. 
-- Creating a separate table where there are distinct vales rather than copies.
-- Removed the old table and then renamed the new table to the original name.
CREATE TABLE airbnb_clean AS
SELECT DISTINCT * FROM airbnb_open_data_raw;

SELECT COUNT(*) FROM airbnb_open_data_raw;
SELECT COUNT(*) FROM airbnb_clean; 

DROP TABLE airbnb_open_data_raw;
RENAME TABLE airbnb_clean TO airbnb_open_data_raw;

-- Dropping irrelevant columns such as; 'license', 'country', 'country code' and 'house rules'.
ALTER TABLE airbnb_open_data_raw 
DROP COLUMN license,
DROP COLUMN country,
DROP COLUMN `country code`,
DROP COLUMN house_rules;

-- Dropping rows where the price is missing.
DELETE FROM airbnb_open_data_raw WHERE price IS NULL;

-- Fixing both the 'neighbourhood groups' and 'neighbourhood' columns. As both have missing values but not on the same line, they can be fixed.
-- Fixing Manhattan groups.
UPDATE `airbnb`.airbnb_open_data_raw 
SET `neighbourhood group` = 'Manhattan' 
WHERE `neighbourhood group` = "" AND neighbourhood IN ('Washington Heights', 'East Village', 'Upper East Side', 'Chelsea', 'East Harlem', 'Harlem', 'Chinatown', 'Upper West Side');

-- Fixing Brooklyn groups.
UPDATE `airbnb`.airbnb_open_data_raw 
SET `neighbourhood group` = 'Brooklyn' 
WHERE `neighbourhood group` = "" AND neighbourhood IN ('Clinton Hill', 'Williamsburg', 'Bushwick', 'Prospect Heights', 'Bedford-Stuyvesant');

-- Fixing Queens groups.
UPDATE `airbnb`.airbnb_open_data_raw SET `neighbourhood group` = 'Queens' 
WHERE `neighbourhood group` = "" AND neighbourhood IN ('Woodside', 'Queens Village');

-- Fixing Bronx groups.
UPDATE `airbnb`.airbnb_open_data_raw SET `neighbourhood group` = 'Bronx' 
WHERE `neighbourhood group` = "" AND neighbourhood IN ('Eastchester');

-- Editing the column names.
ALTER TABLE `airbnb`.airbnb_open_data_raw 
    RENAME COLUMN `id` TO `ID`,
    RENAME COLUMN `NAME` TO `Listing_Name`,
    RENAME COLUMN `host id` TO `Host_ID`,
    RENAME COLUMN `host_identity_verified` TO `Host_Identity_Verified`,
    RENAME COLUMN `host name` TO `Host_Name`,
    RENAME COLUMN `neighbourhood group` TO `Neighbourhood_Group`,
    RENAME COLUMN `neighbourhood` TO `Neighbourhood`,
    RENAME COLUMN `lat` TO `Latitude`,
    RENAME COLUMN `long` TO `Longitude`,
    RENAME COLUMN `instant_bookable` TO `Instant_Bookable`,
    RENAME COLUMN `cancellation_policy` TO `Cancellation_Policy`,
    RENAME COLUMN `room type` TO `Room_Type`,
    RENAME COLUMN `Construction year` TO `Construction_Year`,
    RENAME COLUMN `price` TO `Price`,
    RENAME COLUMN `service fee` TO `Service_Fee`,
    RENAME COLUMN `minimum nights` TO `Minimum_Nights`,
    RENAME COLUMN `number of reviews` TO `Number_Of_Reviews`,
    RENAME COLUMN `last review` TO `Last_Review`,
    RENAME COLUMN `reviews per month` TO `Reviews_Per_Month`,
    RENAME COLUMN `review rate number` TO `Review_Rate_Number`,
    RENAME COLUMN `calculated host listings count` TO `Host_Listings_Count`,
    RENAME COLUMN `availability 365` TO `Availability_365`;
    
-- Correcting final blanks in columns that are being kept.
-- Listing_Name column.
UPDATE `airbnb`.airbnb_open_data_raw
SET Listing_Name = 'Unknown Airbnb Listing Name'
WHERE Listing_Name IS NULL 
OR Listing_Name = '' 
OR TRIM(Listing_Name) = '';

-- Host_Identity_Verified column.
UPDATE `airbnb`.airbnb_open_data_raw
SET Host_Identity_Verified = 'Unconfirmed'
WHERE Host_Identity_Verified IS NULL 
OR Host_Identity_Verified = '' 
OR TRIM(Host_Identity_Verified) = '';

-- Host_Name column.
UPDATE `airbnb`.airbnb_open_data_raw
SET Host_Name = 'Unknown Host Name'
WHERE Host_Name IS NULL 
OR Host_Name = '' 
OR TRIM(Host_Name) = '';

-- Instant_Bookable column.
UPDATE `airbnb`.airbnb_open_data_raw
SET Instant_Bookable = 'UNKNOWN'
WHERE Instant_Bookable IS NULL 
OR Instant_Bookable = '' 
OR TRIM(Instant_Bookable) = '';

-- Cancellation_Policy.
UPDATE `airbnb`.airbnb_open_data_raw
SET Cancellation_Policy = 'Unknown'
WHERE Cancellation_Policy IS NULL 
OR Cancellation_Policy = '' 
OR TRIM(Cancellation_Policy) = '';

-- Reviewing the dataset one last time.
SELECT * FROM airbnb.airbnb_open_data_raw;
-- Data cleaning is now complete.