SELECT *
FROM workerinfo;

-- Create temporary table so you're not interfering with the raw dataset
CREATE TABLE infoStaging
LIKE workerinfo;

-- Verify data in temporary table
SELECT *
FROM infoStaging;

-- Populate temporary table with data from raw dataset
INSERT infoStaging
SELECT *
FROM workerinfo;

SELECT *,
ROW_NUMBER() 
OVER(PARTITION BY `NAME`, ADDRESS, BIRTHDAY, EMAIL, OCCUPATION)
AS row_num
FROM infoStaging;

-- CTE table used to look at duplicated items. Rows with a row_num > 1 are duplicates
WITH duplicate_cte AS 
(
SELECT *,
ROW_NUMBER() 
OVER(
PARTITION BY `NAME`, ADDRESS, BIRTHDAY, EMAIL, OCCUPATION)
AS row_num
FROM infoStaging
)

SELECT*
FROM duplicate_CTE
WHERE row_num > 1;

-- Table copy statement
CREATE TABLE `infostaging2` (
  `NAME` text,
  `ADDRESS` text,
  `BIRTHDAY` text,
  `EMAIL` text,
  `OCCUPATION` text,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Populate infostaging2
INSERT infostaging2
SELECT *,
ROW_NUMBER() 
OVER(
PARTITION BY `NAME`, ADDRESS, BIRTHDAY, EMAIL, OCCUPATION)
AS row_num
FROM infostaging;

-- Use select statement for dupes before deleting (to makes sure the deleted data is correct first)
SELECT *
FROM infostaging2
WHERE row_num >1;

-- Deletes duplicate rows
DELETE 
FROM infostaging2
WHERE row_num >1;

SELECT NAME, TRIM(NAME)
FROM infostaging2;

-- Trims whitespace error for the NAME column
UPDATE infostaging2
SET NAME = TRIM(NAME);

SELECT DISTINCT OCCUPATION 
from infostaging2
ORDER BY 1;

-- Numerous queries to remove redundancies in data
UPDATE infostaging2
SET OCCUPATION = 'Financial Analyst'
WHERE OCCUPATION LIKE 'Fin%';

UPDATE infostaging2
SET OCCUPATION = 'Data Scientist'
WHERE OCCUPATION LIKE 'Data%';

UPDATE infostaging2
SET OCCUPATION = 'Human Resources Manager'
WHERE OCCUPATION LIKE '%H%Manager%';

UPDATE infostaging2
SET OCCUPATION = 'Investment Banker'
WHERE OCCUPATION LIKE '%Investment%';

UPDATE infostaging2
SET OCCUPATION = 'Project Manager'
WHERE OCCUPATION LIKE '%Project%';

UPDATE infostaging2
SET OCCUPATION = 'Software Engineer'
WHERE OCCUPATION LIKE '%Software%';

-- Queries to remove columns with null/empty values
SELECT * 
FROM infostaging2
WHERE OCCUPATION = '';

DELETE FROM infostaging2 
WHERE OCCUPATION = '';

SELECT * 
FROM infostaging2
WHERE ADDRESS = '';

DELETE FROM infostaging2 
WHERE ADDRESS = '';

SELECT * 
FROM infostaging2
WHERE BIRTHDAY = '';

DELETE FROM infostaging2 
WHERE BIRTHDAY = '';

SELECT * 
FROM infostaging2
WHERE EMAIL = '';

DELETE FROM infostaging2 
WHERE EMAIL = '';

CREATE TABLE `infostaging3` (
  `NAME` text,
  `ADDRESS` text,
  `BIRTHDAY` text,
  `EMAIL` text,
  `OCCUPATION` text,
  `row_num` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT infoStaging3
SELECT *
FROM infostaging2;

SELECT BIRTHDAY 
STR_TO_DATE, (BIRTHDAY, '%m/%d/%Y')
FROM infostaging2;


-- Queries to standardize the format of the birthday column
SELECT 
  BIRTHDAY,
  DATE_FORMAT(STR_TO_DATE(BIRTHDAY, '%M %d, %Y'), '%Y-%m-%d') AS BIRTHDAY_ISO
FROM
  infostaging2
  WHERE BIRTHDAY LIKE '%,%';
  
UPDATE infostaging2
SET BIRTHDAY = DATE_FORMAT(STR_TO_DATE(BIRTHDAY, '%M %d, %Y'), '%Y-%m-%d')
WHERE BIRTHDAY LIKE '%,%';

-- Alters the metadata of that column to that of a date
ALTER TABLE infostaging2
MODIFY COLUMN BIRTHDAY DATE;

SELECT * FROM infostaging2;
-- Thank you :)