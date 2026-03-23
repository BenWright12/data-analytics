-- country_wise_latest dataset cleaning.


-- Reviewing this table.
SELECT * FROM `covid-19`.country_wise_latest;
-- To do:
-- The column names need to be standardised, check for null entries and make sure Country/Region and WHO Region columns are unified.

-- Altering lower case column headings so the table is more presentable.
ALTER TABLE `covid-19`.country_wise_latest
RENAME COLUMN `New cases` TO `New Cases`,
RENAME COLUMN `New deaths` TO `New Deaths`,
RENAME COLUMN `New recovered` TO `New Recovered`,
RENAME COLUMN `confirmed last week` TO `Confirmed Last Week`,
RENAME COLUMN `1 week change` TO `1 Week Change`,
RENAME COLUMN `1 Week % Increase` TO `1 Week % Increase`;

-- Checking Country/Region standardisation.
SELECT `Country/Region`, COUNT(*)
FROM `covid-19`.country_wise_latest
GROUP BY `Country/Region`
ORDER BY `Country/Region`;
-- Taiwan* needs to be altered for analysis purposes. 
UPDATE `covid-19`.country_wise_latest
SET `Country/Region` = 'Taiwan'
WHERE `Country/Region` = 'Taiwan*';

-- Making sure spelling is correct for the WHO Region column.
SELECT `WHO Region`, COUNT(*)
FROM `covid-19`.country_wise_latest
GROUP BY `WHO Region`
ORDER BY `WHO Region`;
-- All correct.

-- Analysing numeric columns for null values.
SELECT 
    SUM(CASE WHEN Confirmed IS NULL THEN 1 ELSE 0 END) AS Missing_Confirmed_Data,
    SUM(CASE WHEN Deaths IS NULL THEN 1 ELSE 0 END) AS Missing_Deaths_Data,
    SUM(CASE WHEN Recovered IS NULL THEN 1 ELSE 0 END) AS Missing_Recovered_Data,
    SUM(CASE WHEN `Active` IS NULL THEN 1 ELSE 0 END) AS Missing_Active_Data,
    SUM(CASE WHEN `New Cases` IS NULL THEN 1 ELSE 0 END) AS Missing_New_Cases_Data,
    SUM(CASE WHEN `New Deaths` IS NULL THEN 1 ELSE 0 END) AS Missing_New_Deaths_Data,
    SUM(CASE WHEN `New Recovered` IS NULL THEN 1 ELSE 0 END) AS Missing_New_Recovered_Data,
    SUM(CASE WHEN `Deaths / 100 Cases` IS NULL THEN 1 ELSE 0 END) AS Missing_Deaths_100_cases_Data,
    SUM(CASE WHEN `Recovered / 100 Cases` IS NULL THEN 1 ELSE 0 END) AS Missing_Recovered_100_cases_Data,
    SUM(CASE WHEN `Deaths / 100 Recovered` IS NULL THEN 1 ELSE 0 END) AS Missing_Deaths_100_Recovered_Data,
    SUM(CASE WHEN `Confirmed Last Week` IS NULL THEN 1 ELSE 0 END) AS Missing_Confirmed_Last_Week_Data,
    SUM(CASE WHEN `1 Week Change` IS NULL THEN 1 ELSE 0 END) AS Missing_1_Week_Change_Data,
    SUM(CASE WHEN `1 Week % Increase` IS NULL THEN 1 ELSE 0 END) AS Missing_1_Week_Percent_Increase_Data
FROM `covid-19`.country_wise_latest;
-- All rows in this dataset contain values.

-- Final review of the dataset.
SELECT * FROM `covid-19`.country_wise_latest;
-- This dataset is ready to use for analysis.


-- full_grouped dataset cleaning.


-- Reviewing this table.
SELECT * FROM `covid-19`.full_grouped;
-- To do:
-- Column names need formatting, making sure both Country/Region and WHO Region are standardised and checking for null values.

-- Formatting column titles.
ALTER TABLE `covid-19`.full_grouped
	RENAME COLUMN `New cases` TO `New Cases`,
    RENAME COLUMN `New deaths` TO `New Deaths`,
    RENAME COLUMN `New recovered` TO `New Recovered`;
    
-- Checking Country/Region column.
SELECT `Country/Region`, COUNT(*)
FROM `covid-19`.country_wise_latest
GROUP BY `Country/Region`
ORDER BY `Country/Region`;
-- Standardising Country Names to match Worldometer. My plan here is to use a 'left join' where I will use the Country/Region column as the ID.
UPDATE full_grouped SET `Country/Region` = 'USA' WHERE `Country/Region` = 'US';
UPDATE full_grouped SET `Country/Region` = 'S. Korea' WHERE `Country/Region` = 'South Korea';
UPDATE full_grouped SET `Country/Region` = 'UK' WHERE `Country/Region` = 'United Kingdom';
UPDATE full_grouped SET `Country/Region` = 'UAE' WHERE `Country/Region` = 'United Arab Emirates';
UPDATE full_grouped SET `Country/Region` = 'Taiwan' WHERE `Country/Region` = 'Taiwan*';
UPDATE full_grouped SET `Country/Region` = 'Ivory Coast' WHERE `Country/Region` = "Cote d'Ivoire";
UPDATE full_grouped SET `Country/Region` = 'Congo' WHERE `Country/Region` = 'Congo (Brazzaville)';
UPDATE full_grouped SET `Country/Region` = 'DRC' WHERE `Country/Region` = 'Congo (Kinshasa)';
UPDATE full_grouped SET `Country/Region` = 'Palestine' WHERE `Country/Region` = 'West Bank and Gaza';
UPDATE full_grouped SET `Country/Region` = 'Myanmar' WHERE `Country/Region` = 'Burma';
UPDATE full_grouped SET `Country/Region` = 'St. Vincent Grenadines' WHERE `Country/Region` = 'Saint Vincent and the Grenadines';
UPDATE full_grouped SET `Country/Region` = 'CAR' WHERE `Country/Region` = 'Central African Republic';
UPDATE full_grouped SET `Country/Region` = 'Brunei ' WHERE `Country/Region` = 'Brunei'; -- Adding the hidden space

-- Checking WHO Region column.
SELECT `WHO Region`, COUNT(*)
FROM `covid-19`.full_grouped
GROUP BY `WHO Region`
ORDER BY `WHO Region`;
-- All correct.

-- Analysing numeric values for null entires.
SELECT 
    SUM(CASE WHEN Confirmed IS NULL THEN 1 ELSE 0 END) AS Missing_Confirmed_Data,
    SUM(CASE WHEN Deaths IS NULL THEN 1 ELSE 0 END) AS Missing_Deaths_Data,
    SUM(CASE WHEN Recovered IS NULL THEN 1 ELSE 0 END) AS Missing_Recovered_Data,
    SUM(CASE WHEN `Active` IS NULL THEN 1 ELSE 0 END) AS Missing_Active_Data,
    SUM(CASE WHEN `New Cases` IS NULL THEN 1 ELSE 0 END) AS Missing_New_Cases_Data,
    SUM(CASE WHEN `New Deaths` IS NULL THEN 1 ELSE 0 END) AS Missing_New_Deaths_Data,
    SUM(CASE WHEN `New Recovered` IS NULL THEN 1 ELSE 0 END) AS Missing_New_Recovered_Data
FROM `covid-19`.full_grouped;
-- No missing data.

-- Final dataset review.
SELECT * FROM `covid-19`.full_grouped;
-- All data is now formetted correctly.


-- usa_county_wise cleaning.

-- Reviewing the dataset.
SELECT * FROM `covid-19`.usa_county_wise;
-- To do:
-- Column headings need formatting correctly, "Admin2" has missing values,  Alter Country_Region to ISO3, double check the whole table for missing values and spelling errors. 

-- Correctly formatting column titles.
ALTER TABLE `covid-19`.usa_county_wise
RENAME COLUMN `iso2` TO `ISO 2`,
RENAME COLUMN `iso3` TO `ISO 3`,
RENAME COLUMN `code3` TO `Code 3`,
RENAME COLUMN `Admin2` TO `Admin 2`,
RENAME COLUMN `Province_State` TO `Province/State`,
RENAME COLUMN `Country_Region` TO `Country/Region`,
RENAME COLUMN long_ TO `Long`,
RENAME COLUMN `Combined_Key` TO `Combined Key`;
-- Column titles are now corrected.

-- Checking null values in the `Admin 2` column.
SELECT `Admin 2`, COUNT(*)
FROM `covid-19`.usa_county_wise
GROUP BY `Admin 2`
ORDER BY `Admin 2`;
-- There are 88 null values
-- For analysis purposes I will fill these values in with "Unknown Admin".
UPDATE `covid-19`.usa_county_wise
SET `Admin 2` = 'Unknown Admin'
WHERE `Admin 2` is null or `Admin 2` = '';
-- Null values have now been filled.

-- Checking the whole table for blank values.
SELECT 
    SUM(CASE WHEN UID IS NULL or UID = '' THEN 1 ELSE 0 END) AS Missing_UID_Data,
    SUM(CASE WHEN `ISO 2` IS NULL or `ISO 2` = '' THEN 1 ELSE 0 END) AS Missing_ISO_2_Data,
    SUM(CASE WHEN `ISO 3` IS NULL or `ISO 3` = '' THEN 1 ELSE 0 END) AS Missing_ISO_3_Data,
    SUM(CASE WHEN `Code 3` IS NULL or `Code 3` = '' THEN 1 ELSE 0 END) AS Missing_Code_3_Data,
    SUM(CASE WHEN `FIPS` IS NULL or `FIPS` = '' THEN 1 ELSE 0 END) AS Missing_FIPS_Data,
    SUM(CASE WHEN `Admin 2` IS NULL or `Admin 2` = '' THEN 1 ELSE 0 END) AS Missing_Admin_2_Data,
    SUM(CASE WHEN `Province/State` IS NULL or `Province/State` = '' THEN 1 ELSE 0 END) AS Missing_Province_State_Data,
    SUM(CASE WHEN `Country/Region` IS NULL or `Country/Region` = '' THEN 1 ELSE 0 END) AS Missing_Country_Region_Data,
    SUM(CASE WHEN Lat IS NULL or Lat = '' THEN 1 ELSE 0 END) AS Missing_Lat_Data,
    SUM(CASE WHEN `Long` IS NULL or `Long` = '' THEN 1 ELSE 0 END) AS Missing_Long_Data,
    SUM(CASE WHEN `Combined Key` IS NULL or `Combined Key` = '' THEN 1 ELSE 0 END) AS Missing_Combined_Key_Data,
    SUM(CASE WHEN `Date` IS NULL or `Date` = '' THEN 1 ELSE 0 END) AS Missing_Date_Data,
    SUM(CASE WHEN Confirmed IS NULL or Confirmed = '' THEN 1 ELSE 0 END) AS Missing_Confirmed_Data,
    SUM(CASE WHEN Deaths IS NULL or Deaths = '' THEN 1 ELSE 0 END) AS Missing_Deaths_Data
FROM `covid-19`.usa_county_wise;
-- The table is correctly populated.

-- Reviewing this table one last time.
SELECT * FROM `covid-19`.usa_county_wise;
-- Table is ready for analysis.


-- worldometer_data cleaning.

-- Reviewing the dataset.
SELECT * FROM `covid-19`.worldometer_data;
-- To do:
-- Column headings need formatting, Country/Region column needs standarising, the following columns need null values formatting: NewCases, NewDeaths and NewRecovered, and general spelling and null values evaluation table wide needs auditing.

-- Correctly formatting column titles.
ALTER TABLE `covid-19`.worldometer_data
RENAME COLUMN TotalCases TO `Total Cases`,
RENAME COLUMN NewCases TO `New Cases`,
RENAME COLUMN TotalDeaths TO `Total Deaths`,
RENAME COLUMN NewDeaths TO `New Deaths`,
RENAME COLUMN TotalRecovered TO `Total Recovered`,
RENAME COLUMN NewRecovered To `New Recovered`,
RENAME COLUMN ActiveCases TO `Active Cases`,
RENAME COLUMN `Serious,Critical` TO `Serious/Critical`,
RENAME COLUMN `Tot Cases/1M pop` TO `Tot Cases/1M Pop`,
RENAME COLUMN `Deaths/1M pop` TO `Deaths/1M Pop`,
RENAME COLUMN TotalTests TO `Total Tests`,
RENAME COLUMN `Tests/1M pop` TO `Tests/1M Pop`;
-- Titles are now more readable.

-- Standardising the Country/Region column values.
UPDATE `covid-19`.worldometer_data
SET `Country/Region` = 'Reunion'
WHERE `Country/Region` = 'RÃ©union';

UPDATE `covid-19`.worldometer_data
SET `Country/Region` = 'Central African Republic'
WHERE `Country/Region` = 'CAR';

UPDATE `covid-19`.worldometer_data
SET `Country/Region` = 'South Korea'
WHERE `Country/Region` = 'S. Korea';

UPDATE `covid-19`.worldometer_data
SET `Country/Region` = 'United States of America'
WHERE `Country/Region` = 'USA';
-- All values are now correct.

-- Replacing NULL values in the 'New Cases', 'New Deaths' and 'New Recovered' columns.
UPDATE `Covid-19`.worldometer_data
SET `New Cases` = 0
WHERE `New Cases` IS NULL OR `New Cases` = '';

UPDATE `Covid-19`.worldometer_data
SET `New Deaths` = 0
WHERE `New Deaths` IS NULL OR `New Deaths` = '';

UPDATE `Covid-19`.worldometer_data
SET `New Recovered` = 0
WHERE `New Recovered` IS NULL OR `New Recovered` = '';
-- These blank values now contian 0.

-- Checking the whole table for NULL values.
SELECT 
    SUM(CASE WHEN `Country/Region` IS NULL or `Country/Region` = '' THEN 1 ELSE 0 END) AS Missing_Country_Region_Data,
    SUM(CASE WHEN `Continent` IS NULL or `Continent` = '' THEN 1 ELSE 0 END) AS Missing_Continent_Data,
    SUM(CASE WHEN `Population` IS NULL or `Population` = '' THEN 1 ELSE 0 END) AS Missing_Population_Data,
    SUM(CASE WHEN `Total Cases` IS NULL or `Total Cases` = '' THEN 1 ELSE 0 END) AS Missing_Total_Cases_Data,
    SUM(CASE WHEN `New Cases` IS NULL or `New Cases` = '' THEN 1 ELSE 0 END) AS Missing_New_Cases_Data,
    SUM(CASE WHEN `Total Deaths` IS NULL or `Total Deaths` = '' THEN 1 ELSE 0 END) AS Missing_Total_Deaths_Data,
    SUM(CASE WHEN `New Deaths` IS NULL or `New Deaths` = '' THEN 1 ELSE 0 END) AS Missing_New_Deaths_Data,
    SUM(CASE WHEN `Total Recovered` IS NULL or `Total Recovered` = '' THEN 1 ELSE 0 END) AS Missing_Total_Recovered_Data,
    SUM(CASE WHEN `New Recovered` IS NULL or `New Recovered` = '' THEN 1 ELSE 0 END) AS Missing_New_Recovered_Data,
    SUM(CASE WHEN `Active Cases` IS NULL or `Active Cases` = '' THEN 1 ELSE 0 END) AS Missing_Active_Cases_Data,
    SUM(CASE WHEN `Serious/Critical` IS NULL or `Serious/Critical` = '' THEN 1 ELSE 0 END) AS Missing_Serious_Critical_Data,
    SUM(CASE WHEN `Tot Cases/1M Pop` IS NULL or `Tot Cases/1M Pop` = '' THEN 1 ELSE 0 END) AS Missing_Tot_Cases_1M_Pop_Data,
    SUM(CASE WHEN `Deaths/1M Pop` IS NULL or `Deaths/1M Pop` = '' THEN 1 ELSE 0 END) AS Missing_Deaths_1M_Pop_Data,
    SUM(CASE WHEN `Total Tests` IS NULL or `Total Tests` = '' THEN 1 ELSE 0 END) AS Missing_Total_Tests_Data,
	SUM(CASE WHEN `Tests/1M Pop` IS NULL or `Tests/1M Pop` = '' THEN 1 ELSE 0 END) AS Missing_Tests_1M_Pop_Data,
	SUM(CASE WHEN `WHO Region` IS NULL or `WHO Region` = '' THEN 1 ELSE 0 END) AS Missing_WHO_Region_Data
FROM `covid-19`.worldometer_data;
-- There are 8 missing values in the 'WHO Region' column.

-- Drilling down on the missing values in the `WHO Region' column.
SELECT * FROM `covid-19`.worldometer_data
WHERE `WHO Region` IS NULL OR `WHO Region` = '';
-- Identified the blank values in this column.

UPDATE `covid-19`.worldometer_data
SET `WHO Region` = 'Americas'
WHERE `Country/Region` = 'French Guiana'
	AND (`WHO Region` IS NULL OR `WHO Region` = '');
    
UPDATE `covid-19`.worldometer_data
SET `WHO Region` = 'Africa'
WHERE `Country/Region` = 'Central African Republic'
	AND (`WHO Region` IS NULL OR `WHO Region` = '');
    
UPDATE `covid-19`.worldometer_data
SET `WHO Region` = 'Africa'
WHERE `Country/Region` = 'Mayotte'
	AND (`WHO Region` IS NULL OR `WHO Region` = '');
    
UPDATE `covid-19`.worldometer_data
SET `WHO Region` = 'Africa'
WHERE `Country/Region` = 'Reunion'
	AND (`WHO Region` IS NULL OR `WHO Region` = '');
    
UPDATE `covid-19`.worldometer_data
SET `WHO Region` = 'EasternMediterranean'
WHERE `Country/Region` = 'Martinique'
	AND (`WHO Region` IS NULL OR `WHO Region` = '');
    
UPDATE `covid-19`.worldometer_data
SET `WHO Region` = 'Americas'
WHERE `Country/Region` = 'Sint Maarten'
	AND (`WHO Region` IS NULL OR `WHO Region` = '');
    
UPDATE `covid-19`.worldometer_data
SET `WHO Region` = 'Americas'
WHERE `Country/Region` = 'Turks and Caicos'
	AND (`WHO Region` IS NULL OR `WHO Region` = '');

UPDATE `covid-19`.worldometer_data
SET `WHO Region` = 'Not Classified'
WHERE `Country/Region` = 'Saint Martin'
	AND (`WHO Region` IS NULL OR `WHO Region` = '');
-- All missing values have been populated.

-- Standardising the `WHO Region` column values.
UPDATE `covid-19`.worldometer_data
SET `WHO Region` = 'Southeast Asia'
Where `WHO Region` = 'South-EastAsia';

UPDATE `covid-19`.worldometer_data
SET `WHO Region` = 'Eastern Mediterranean'
Where `WHO Region` = 'EasternMediterranean';

UPDATE `covid-19`.worldometer_data
SET `WHO Region` = 'Western Pacific'
Where `WHO Region` = 'WesternPacific';
-- All values have now been updated.

-- Reviewing the table one last time.
SELECT * FROM `covid-19`.worldometer_data;
-- All data is correct and ready for analysis.


-- Left Join on 'full_grouped' with 'worldometer_data' to create a view 'v_global_resilience_trends'.
USE `covid-19`;

CREATE VIEW v_global_resilience_trends AS
SELECT 
    f.`Date`,
    f.`Country/Region`,
    f.Confirmed,
    f.Deaths,
    f.Recovered,
    w.Population,
    w.`Total Tests`,
    w.`Tests/1M Pop`,
    (CAST(w.`Total Tests` AS FLOAT) / NULLIF(f.Confirmed, 0)) AS `Testing Intensity`
FROM 
    full_grouped f
LEFT JOIN 
    worldometer_data w ON f.`Country/Region` = w.`Country/Region`;
-- I have discovered a few errors that need mending within this view.
-- Some of the data is missing within either tables, casusing a mass of NULL values.
-- To solve this I will replace them with 0 as I don't want this to affect my visualisations for my analysis.
-- I will note this within my analysis as I will have some data limitations for some regions like; China, and Algeria.

-- Updating the view to handle NULL values.
CREATE OR REPLACE VIEW v_global_resilience_trends AS
SELECT 
    f.`Date`,
    f.`Country/Region`,
    f.Confirmed,
    f.Deaths,
    f.Recovered,
    COALESCE(w.Population, 0) AS Population,
    COALESCE(w.`Total Tests`, 0) AS `Total Tests`,
    ROUND(COALESCE(CAST(w.`Total Tests` AS FLOAT) / NULLIF(f.Confirmed, 0), 0), 2) AS `Testing Intensity`
FROM 
    full_grouped f
LEFT JOIN 
    worldometer_data w 
    ON f.`Country/Region` = 
        CASE 
            WHEN w.`Country/Region` = 'United States of America' THEN 'USA'
            WHEN w.`Country/Region` = 'South Korea' THEN 'S. Korea'
            ELSE w.`Country/Region`
        END;
-- Table view is now ready to use.