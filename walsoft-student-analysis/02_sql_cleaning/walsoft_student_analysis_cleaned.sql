SELECT * FROM walsoft.walsoft_raw_dataset;
-- The column names need to be altered to make it more readable.
-- There appears to be inconsistencies in the following columns; 'gender' name values, 'country' name values, 'prevEducation' value spelling mistakes and missing values in multiple integer columns.

-- Altering the column names first for ease throughout cleaning.
ALTER TABLE walsoft.walsoft_raw_dataset
RENAME COLUMN `fNAME` TO `First_Name`,
RENAME COLUMN `lNAME` TO `Last_Name`,
RENAME COLUMN `gender` TO `Gender`,
RENAME COLUMN `country` TO `Country`,
RENAME COLUMN `residence` TO `Residence`,
RENAME COLUMN `entryEXAM` TO `Entry_Exam`,
RENAME COLUMN `prevEducation` TO `Previous_Education`,
RENAME COLUMN `studyHOURS` TO `Study_Hours`,
RENAME COLUMN `DB` TO `Database_Skills`;

-- Checking for duplicate names as these should be distinct.
SELECT First_Name, Last_Name, COUNT(*)
FROM walsoft.walsoft_raw_dataset
GROUP BY First_Name, Last_Name
HAVING COUNT(*) >1;
-- No duplicate names are in this dataset.

-- Cleaning 'Male' and 'Female' entries in the Gender column.
SELECT distinct Gender FROM walsoft.walsoft_raw_dataset;
-- Changing 'M' to 'MALE' and 'F' to 'FEMALE' values.
UPDATE walsoft.walsoft_raw_dataset
SET Gender = CASE 
    WHEN UPPER(Gender) IN ('M', 'MALE') THEN 'Male'
    WHEN UPPER(Gender) IN ('F', 'FEMALE') THEN 'Female'
    ELSE Gender 
END
WHERE UPPER(Gender) IN ('M', 'MALE', 'F', 'FEMALE');
-- Reviewing alterations.
SELECT * FROM walsoft.walsoft_raw_dataset;

-- Viewing Country column.
SELECT Country, COUNT(*)
FROM walsoft.walsoft_raw_dataset
GROUP BY Country
ORDER BY Country;
-- Multiple spelling mistakes and abbreviations for the same countries.
-- Placing all of the 'Country' names in caps as so they are unified and easier to clean.
UPDATE walsoft.walsoft_raw_dataset
SET Country = UPPER(Country);
-- Altering abbreviations and alternative names.
-- 'NORGE' alteration.
UPDATE walsoft.walsoft_raw_dataset
SET Country = 'NORWAY'
WHERE Country ='NORGE';
-- 'RSA' alteration.
UPDATE walsoft.walsoft_raw_dataset
SET Country = 'SOUTH AFRICA'
WHERE Country ='RSA';
-- 'UK' alteration.
UPDATE walsoft.walsoft_raw_dataset
SET Country = 'UNITED KINGDOM'
WHERE Country ='UK';
-- Formatting 'Country' names.
UPDATE walsoft.walsoft_raw_dataset
SET Country = CONCAT(
    UPPER(LEFT(Country, 1)), 
    LOWER(SUBSTRING(Country, 2, LOCATE(' ', Country) - 1)),
    UPPER(SUBSTRING(Country, LOCATE(' ', Country) + 1, 1)),
    LOWER(SUBSTRING(Country, LOCATE(' ', Country) + 2))
)
WHERE Country LIKE '% %';

-- Altering spelling mistakes in the 'Residence' column.
SELECT Residence, COUNT(*)
FROM walsoft.walsoft_raw_dataset
GROUP BY Residence
ORDER BY Residence;
-- There are three rows under different 'BI Residence' spellings.
UPDATE walsoft.walsoft_raw_dataset
SET Residence = 'BI Residence'
WHERE Residence ='BI_Residence';

UPDATE walsoft.walsoft_raw_dataset
SET Residence = 'BI Residence'
WHERE Residence ='BI-Residence';

UPDATE walsoft.walsoft_raw_dataset
SET Residence = 'BI Residence'
WHERE Residence ='BIResidence';
-- All instances have been updated and this column is now clean.

-- Altering spelling mistakes in the 'Previous_Education' column.
SELECT Previous_Education, COUNT(*)
FROM walsoft.walsoft_raw_dataset
GROUP BY Previous_Education
ORDER BY Previous_Education;
-- Multiple spelling mistakes are present.
-- Placing all of the 'Previous_Education' names in caps as so they are unified and easier to clean.
UPDATE walsoft.walsoft_raw_dataset
SET Previous_Education = UPPER(Previous_Education);
-- 'BARRRCHELORS' alteration.
UPDATE walsoft.walsoft_raw_dataset
SET Previous_Education = 'BACHELORS'
WHERE Previous_Education ='BARRRCHELORS';
-- 'DIPLOMAAA' alteration.
UPDATE walsoft.walsoft_raw_dataset
SET Previous_Education = 'DIPLOMA'
WHERE Previous_Education ='DIPLOMAAA';
-- 'NIGH SCHOOL' alteration.
UPDATE walsoft.walsoft_raw_dataset
SET Previous_Education = 'NIGHT SCHOOL'
WHERE Previous_Education ='NIGH SCHOOL';
-- 'SIGH SCHOOL' alteration.
UPDATE walsoft.walsoft_raw_dataset
SET Previous_Education = 'NIGHT SCHOOL'
WHERE Previous_Education ='SIGHT SCHOOL';
-- Checking that the count of all the 'Previous_Education' values equals the total count of rows.
SELECT Previous_Education, COUNT(*)
FROM walsoft.walsoft_raw_dataset
GROUP BY Previous_Education
ORDER BY Previous_Education;
SELECT COUNT(*) FROM walsoft.walsoft_raw_dataset;
-- This is correct, there are 77 rows rows in the table which equals the total count of 'Previous_Education' values.
-- Reformatting the names correctly.
-- Formatting single word values.
UPDATE walsoft.walsoft_raw_dataset
SET Previous_Education = CONCAT(
    UPPER(LEFT(Previous_Education, 1)), 
    LOWER(SUBSTRING(Previous_Education, 2))
);
-- Formatting two word values.
UPDATE walsoft.walsoft_raw_dataset
SET Previous_Education = CONCAT(
    UPPER(LEFT(Country, 1)), 
    LOWER(SUBSTRING(Previous_Education, 2, LOCATE(' ', Previous_Education) - 1)),
    UPPER(SUBSTRING(Previous_Education, LOCATE(' ', Previous_Education) + 1, 1)),
    LOWER(SUBSTRING(Previous_Education, LOCATE(' ', Previous_Education) + 2))
)
WHERE Previous_Education LIKE '% %';
-- Reviewing the column one last time.
SELECT Previous_Education, COUNT(*)
FROM walsoft.walsoft_raw_dataset
GROUP BY Previous_Education
ORDER BY Previous_Education;
-- All values have been correctly formatted.

-- Checking integer values for null or missing.
SELECT 
    COUNT(*) AS total_rows,
    SUM(CASE WHEN Entry_Exam IS NULL OR Entry_Exam = '' THEN 1 ELSE 0 END) AS Missing_Entry_Exam_Values,
    SUM(CASE WHEN Study_Hours IS NULL OR Study_Hours = '' THEN 1 ELSE 0 END) AS Missing_Study_Hours_Values,
    SUM(CASE WHEN Python IS NULL OR Python = '' THEN 1 ELSE 0 END) AS Missing_Python_Values,
    SUM(CASE WHEN Database_Skills IS NULL OR Database_Skills = '' THEN 1 ELSE 0 END) AS Missing_DB_Values
FROM walsoft.walsoft_raw_dataset;
-- There are two missing values in the 'Python' column.
-- Calculating averages based on pupils that have scored on / below 50 or above 50 in the 'Database_skills' column.
SELECT 
    ROUND(AVG(CASE WHEN Database_Skills >= 50 THEN Python END), 0) AS high_db_fill,
    ROUND(AVG(CASE WHEN Database_Skills < 50 THEN Python END), 0) AS low_db_fill
FROM walsoft.walsoft_raw_dataset
WHERE Python IS NOT NULL;
-- Applying these values to the two missing values.
UPDATE walsoft.walsoft_raw_dataset
SET Python = CASE 
    WHEN Database_Skills >= 50 THEN 76
    ELSE 60
END
WHERE Python IS NULL OR Python = '';

-- Making sure all columns add up to a total of 77 with the correct values in the rows (i.e. no misspelled words).
-- This method is slightly longer compared to counting rows,however, it ensures my accuracy for my analysis later.
SELECT First_Name, COUNT(*) 
FROM walsoft.walsoft_raw_dataset 
GROUP BY First_Name;

SELECT Last_Name, COUNT(*) 
FROM walsoft.walsoft_raw_dataset 
GROUP BY Last_Name;

SELECT Age, COUNT(*) 
FROM walsoft.walsoft_raw_dataset 
GROUP BY Age;

SELECT Gender, COUNT(*) 
FROM walsoft.walsoft_raw_dataset 
GROUP BY Gender;

SELECT Country, COUNT(*) 
FROM walsoft.walsoft_raw_dataset 
GROUP BY Country;

SELECT Residence, COUNT(*) 
FROM walsoft.walsoft_raw_dataset 
GROUP BY Residence;

SELECT Entry_Exam, COUNT(*) 
FROM walsoft.walsoft_raw_dataset 
GROUP BY Entry_Exam;

SELECT Previous_Education, COUNT(*) 
FROM walsoft.walsoft_raw_dataset 
GROUP BY Previous_Education;

SELECT Study_Hours, COUNT(*) 
FROM walsoft.walsoft_raw_dataset 
GROUP BY Study_Hours;

SELECT Python, COUNT(*) 
FROM walsoft.walsoft_raw_dataset 
GROUP BY Python;

SELECT Database_Skills, COUNT(*) 
FROM walsoft.walsoft_raw_dataset 
GROUP BY Database_Skills;
-- All values in the database are correct.
-- Database is ready to explore and be used for analysis.