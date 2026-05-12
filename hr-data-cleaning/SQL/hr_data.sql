-- DATA CLEANING (MySQL)
-- HR Data

-- 1. Find and remove duplicates
-- 2. Standardize the data
-- 3. Handle null/blank values
-- 4. Remove any unnecessary rows/columns

SELECT *
FROM hr_data;

-- Creating another table and keep the original safe for reference
CREATE TABLE hr_data1
LIKE hr_data;

INSERT hr_data1
SELECT * FROM hr_data;

SELECT *
FROM hr_data1;

-- Finding and removing duplicates
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY EmployeeID, `Name`, Phone, Department, Salary, HireDate
) as row_num
FROM hr_data1;

WITH duplicate_cte AS
(
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY EmployeeID, `Name`, Phone, Department, Salary, HireDate
) as row_num
FROM hr_data1
)

SELECT *
FROM duplicate_cte
WHERE row_num > 1;

SELECT *
FROM duplicate_cte 
WHERE EmployeeID = 1032;

-- Creating another table with an additional column 'row_num' to perform the 'delete' operation for duplicates
CREATE TABLE `hr_data2` (
  `EmployeeID` int DEFAULT NULL,
  `Name` text,
  `Phone` text,
  `Department` text,
  `Salary` int DEFAULT NULL,
  `HireDate` text,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT hr_data2
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY EmployeeID, `Name`, Phone, Department, Salary, HireDate
) as row_num
FROM hr_data1;

DELETE
FROM hr_data2
WHERE row_num > 1;

-- Confirm (should return 0 rows!
SELECT *
FROM hr_data2
WHERE row_num > 1;





-- 2. Standardize the data
SELECT *
FROM hr_data2;
-- Handling the inconsistencies in the Department Column

SELECT DISTINCT Department
FROM hr_data2
;

SELECT Department
FROM hr_data2
WHERE Department LIKE "%H.R%" OR Department LIKE "HR"
;

UPDATE hr_data2
SET Department = "Human Resources"
WHERE Department LIKE "%H.R%" OR Department LIKE "HR"
;

SELECT Department
FROM hr_data2
WHERE Department = '' OR Department = '-'
;

UPDATE hr_data2
SET Department = NULL
WHERE Department = '' OR Department = '-'
;

SELECT DISTINCT Department
FROM hr_data2;

-- NULLIFYING blank 'Name' values
SELECT *
FROM hr_data2;

SELECT *
FROM hr_data2
WHERE `Name` = '' OR `Name` = 'N/A';

UPDATE hr_data2
SET `Name` = NULL 
WHERE `Name` = '' OR `Name` = 'N/A';

-- Fixing date formats
SELECT HireDate
FROM hr_data2;

SELECT
    SUM(CASE WHEN STR_TO_DATE(HireDate, '%Y-%m-%d') IS NOT NULL THEN 1 ELSE 0 END) AS YYYY_MM_DD,
    SUM(CASE WHEN STR_TO_DATE(HireDate, '%m/%d/%Y') IS NOT NULL THEN 1 ELSE 0 END) AS MM_DD_YYYY,
    SUM(CASE WHEN STR_TO_DATE(HireDate, '%d/%m/%Y') IS NOT NULL THEN 1 ELSE 0 END) AS DD_MM_YYYY,
    SUM(CASE WHEN STR_TO_DATE(HireDate, '%M %d, %Y') IS NOT NULL THEN 1 ELSE 0 END) AS Month_DD_YYYY
FROM hr_data2;

SELECT HireDate
FROM hr_data2
WHERE HireDate <> STR_TO_DATE(HireDate, '%Y-%m-%d')
;

SELECT HireDate
FROM hr_data2
WHERE HireDate = '' OR HireDate = 'N/A';

UPDATE hr_data2
SET HireDate = NULL 
WHERE HireDate = '' OR HireDate = 'N/A';

SELECT *
FROM hr_data2;

-- Handling the 'Phone' format
SELECT Phone
FROM hr_data2;

ALTER TABLE hr_data2 
ADD COLUMN valid_phone VARCHAR(50);

UPDATE hr_data2
SET valid_phone = Phone;

UPDATE hr_data2
SET Phone = NULL 
WHERE TRIM(Phone) = 'N/A' OR TRIM(Phone) = ''
;

SELECT *
FROM hr_data2
WHERE Phone = REGEXP_REPLACE(phone, '[^0-9]', '') OR Phone IS NOT NULL;

UPDATE hr_data2
SET Phone = REGEXP_REPLACE(Phone, '[^0-9]', '')
WHERE Phone IS NOT NULL;

SELECT *
FROM hr_data2;














