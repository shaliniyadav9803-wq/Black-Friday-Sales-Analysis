create database black_friday_project;

use black_friday_project;

CREATE TABLE black_friday_data (
    User_ID INT NOT NULL,
    Product_ID VARCHAR(20) NOT NULL,
    Gender VARCHAR(10),
    Age VARCHAR(10),
    Occupation INT,
    City_Category VARCHAR(5),
    Stay_In_Current_City_Years VARCHAR(5),
    Marital_Status TINYINT,
    Product_Category_1 INT,
    Product_Category_2 FLOAT NULL,
    Product_Category_3 FLOAT NULL,
    Purchase INT NOT NULL CHECK (Purchase > 0),
    PRIMARY KEY (User_ID, Product_ID)
);

describe black_friday_data;

show create table black_friday_data;

USE black_friday_project;

ALTER TABLE black_friday_data
MODIFY Product_Category_2 INT NULL;


ALTER TABLE black_friday_data
MODIFY Product_Category_3 INT NULL;

SELECT COUNT(*) AS total_rows
FROM black_friday_data;

select * from black_friday_data
limit 5;

describe black_friday_data;

show databases;
use black_friday_project;
show tables;

USE black_friday_project;

CREATE TABLE black_friday_staging (
    User_ID INT,
    Product_ID VARCHAR(20),
    Gender VARCHAR(10),
    Age VARCHAR(10),
    Occupation INT,
    City_Category VARCHAR(5),
    Stay_In_Current_City_Years VARCHAR(5),
    Marital_Status INT,
    Product_Category_1 INT,
    Product_Category_2 VARCHAR(10),
    Product_Category_3 VARCHAR(10),
    Purchase INT
);

SELECT COUNT(*) AS total_rows
FROM black_friday_staging;


show tables;


SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT User_ID) AS unique_customers,
    COUNT(DISTINCT Product_ID) AS unique_products
FROM black_friday_staging;

SELECT COUNT(*) AS duplicate_customer_product_pairs
FROM (
    SELECT User_ID, Product_ID
    FROM black_friday_staging
    GROUP BY User_ID, Product_ID
    HAVING COUNT(*) > 1
) AS duplicates;

show create table black_friday_data;

SELECT COUNT(*) AS main_table_rows
FROM black_friday_data;

describe black_friday_data;

SELECT
    SUM(Product_Category_2 IS NULL) AS missing_category_2,
    SUM(Product_Category_3 IS NULL) AS missing_category_3,
    SUM(Purchase IS NULL) AS missing_purchase
FROM black_friday_data;


START TRANSACTION;

DELETE FROM black_friday_data;

COMMIT;

INSERT INTO black_friday_data (
    User_ID,
    Product_ID,
    Gender,
    Age,
    Occupation,
    City_Category,
    Stay_In_Current_City_Years,
    Marital_Status,
    Product_Category_1,
    Product_Category_2,
    Product_Category_3,
    Purchase
)
SELECT
    User_ID,
    Product_ID,
    Gender,
    Age,
    Occupation,
    City_Category,
    Stay_In_Current_City_Years,
    Marital_Status,
    Product_Category_1,
    NULLIF(Product_Category_2, ''),
    NULLIF(Product_Category_3, ''),
    Purchase
FROM black_friday_staging;

SELECT COUNT(*) AS main_table_rows
FROM black_friday_data;

SHOW CREATE TABLE black_friday_data;

SELECT
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE
FROM information_schema.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = 'black_friday_project'
  AND TABLE_NAME = 'black_friday_data';
  
  SELECT
    CONSTRAINT_NAME,
    CHECK_CLAUSE
FROM information_schema.CHECK_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'black_friday_project'
  AND CONSTRAINT_NAME = 'black_friday_data_chk_1';
  
SHOW COLUMNS FROM black_friday_data;

SELECT
    COUNT(*) AS total_rows,
    SUM(User_ID IS NULL) AS missing_user_id,
    SUM(Product_ID IS NULL) AS missing_product_id,
    SUM(Purchase IS NULL) AS missing_purchase,
    SUM(Purchase <= 0) AS invalid_purchase
FROM black_friday_data;


show tables;


SELECT
    'Main Table' AS Table_Name,
    COUNT(*) AS Total_Rows
FROM black_friday_data

UNION ALL

SELECT
    'Staging Table',
    COUNT(*)
FROM black_friday_staging;


SELECT COUNT(*) AS Duplicate_Pairs
FROM (
    SELECT User_ID, Product_ID
    FROM black_friday_staging
    GROUP BY User_ID, Product_ID
    HAVING COUNT(*) > 1
) AS duplicates;

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT User_ID, Product_ID) AS Unique_User_Product_Pairs
FROM black_friday_staging;


TRUNCATE TABLE black_friday_staging;

SELECT COUNT(*) AS Duplicate_Pairs
FROM (
    SELECT User_ID, Product_ID
    FROM black_friday_staging
    GROUP BY User_ID, Product_ID
    HAVING COUNT(*) > 1
) AS duplicates;

SELECT COUNT(*) AS Duplicate_Pairs
FROM (
    SELECT User_ID, Product_ID
    FROM black_friday_staging
    GROUP BY User_ID, Product_ID
    HAVING COUNT(*) > 1
) AS duplicates;

show create table black_friday_data;

show index from black_friday_data;

SELECT
    (SELECT COUNT(*) FROM black_friday_data) AS Existing_Rows,
    (SELECT COUNT(*) FROM black_friday_staging) AS Staging_Rows,
    (
        SELECT COUNT(*)
        FROM black_friday_data b
        INNER JOIN black_friday_staging s
        ON b.User_ID = s.User_ID
        AND b.Product_ID = s.Product_ID
    ) AS Matching_Pairs;
    

SELECT COUNT(*) 
FROM black_friday_staging;


SELECT COUNT(*) AS Existing_Rows
FROM black_friday_data;

SELECT
    COUNT(*) AS Matching_Rows
FROM black_friday_data b
INNER JOIN black_friday_staging s
    ON b.User_ID = s.User_ID
    AND b.Product_ID = s.Product_ID;



