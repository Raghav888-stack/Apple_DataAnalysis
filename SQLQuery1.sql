USE apple_retail_db;
GO

-- 1. SET UP PRIMARY KEYS
-- Make sure the unique identifier columns cannot contain empty values, then declare them as Primary Keys.
ALTER TABLE category ALTER COLUMN category_id VARCHAR(50) NOT NULL;
ALTER TABLE category ADD CONSTRAINT PK_category PRIMARY KEY (category_id);

ALTER TABLE products ALTER COLUMN product_id VARCHAR(50) NOT NULL;
ALTER TABLE products ADD CONSTRAINT PK_products PRIMARY KEY (product_id);

ALTER TABLE stores ALTER COLUMN store_id VARCHAR(50) NOT NULL;
ALTER TABLE stores ADD CONSTRAINT PK_stores PRIMARY KEY (store_id);

ALTER TABLE sales ALTER COLUMN sale_id VARCHAR(50) NOT NULL;
ALTER TABLE sales ADD CONSTRAINT PK_sales PRIMARY KEY (sale_id);

ALTER TABLE warranty ALTER COLUMN claim_id VARCHAR(50) NOT NULL;
ALTER TABLE warranty ADD CONSTRAINT PK_warranty PRIMARY KEY (claim_id);
GO

-- 2. SET UP FOREIGN KEYS (Linking the tables together)
-- Link Products to Category
ALTER TABLE products ADD CONSTRAINT FK_products_category 
FOREIGN KEY (category_id) REFERENCES category(category_id);

-- Link Sales to Products
ALTER TABLE sales ADD CONSTRAINT FK_sales_products 
FOREIGN KEY (product_id) REFERENCES products(product_id);

-- Link Sales to Stores
ALTER TABLE sales ADD CONSTRAINT FK_sales_stores 
FOREIGN KEY (store_id) REFERENCES stores(store_id);

-- Link Warranty back to the specific Sale execution record
ALTER TABLE warranty ADD CONSTRAINT FK_warranty_sales 
FOREIGN KEY (sale_id) REFERENCES sales(sale_id);
GO

USE apple_retail_db;
GO

-- ===================================================
-- 1. FORCE ALL ID COLUMNS TO HAVE IDENTICAL DATA TYPES
-- ===================================================
-- Fixing the category relationship columns
ALTER TABLE category ALTER COLUMN category_id VARCHAR(50) NOT NULL;
ALTER TABLE products ALTER COLUMN category_id VARCHAR(50) NOT NULL;

-- Fixing the products relationship columns
ALTER TABLE products ALTER COLUMN product_id VARCHAR(50) NOT NULL;
ALTER TABLE sales ALTER COLUMN product_id VARCHAR(50) NOT NULL;

-- Fixing the stores relationship columns
ALTER TABLE stores ALTER COLUMN store_id VARCHAR(50) NOT NULL;
ALTER TABLE sales ALTER COLUMN store_id VARCHAR(50) NOT NULL;

-- Fixing the sales/warranty relationship columns
ALTER TABLE sales ALTER COLUMN sale_id VARCHAR(50) NOT NULL;
ALTER TABLE warranty ALTER COLUMN sale_id VARCHAR(50) NOT NULL;

-- Ensuring claim_id is set up correctly
ALTER TABLE warranty ALTER COLUMN claim_id VARCHAR(50) NOT NULL;
GO

-- ===================================================
-- 2. SET UP PRIMARY KEYS
-- ===================================================
ALTER TABLE category ADD CONSTRAINT PK_category PRIMARY KEY (category_id);
ALTER TABLE products ADD CONSTRAINT PK_products PRIMARY KEY (product_id);
ALTER TABLE stores ADD CONSTRAINT PK_stores PRIMARY KEY (store_id);
ALTER TABLE sales ADD CONSTRAINT PK_sales PRIMARY KEY (sale_id);
ALTER TABLE warranty ADD CONSTRAINT PK_warranty PRIMARY KEY (claim_id);
GO

-- ===================================================
-- 3. SET UP FOREIGN KEYS (Links will now pass perfectly!)
-- ===================================================
-- Link Products to Category
ALTER TABLE products ADD CONSTRAINT FK_products_category 
FOREIGN KEY (category_id) REFERENCES category(category_id);

-- Link Sales to Products
ALTER TABLE sales ADD CONSTRAINT FK_sales_products 
FOREIGN KEY (product_id) REFERENCES products(product_id);

-- Link Sales to Stores
ALTER TABLE sales ADD CONSTRAINT FK_sales_stores 
FOREIGN KEY (store_id) REFERENCES stores(store_id);

-- Link Warranty to Sales
ALTER TABLE warranty ADD CONSTRAINT FK_warranty_sales 
FOREIGN KEY (sale_id) REFERENCES sales(sale_id);
GO

USE apple_retail_db;
GO

-- ===================================================
-- 1. FORCE ALL ID COLUMNS TO HAVE IDENTICAL DATA TYPES
-- ===================================================
PRINT 'Standardizing column data types...';
ALTER TABLE category ALTER COLUMN category_id VARCHAR(50) NOT NULL;
ALTER TABLE products ALTER COLUMN category_id VARCHAR(50) NOT NULL;
ALTER TABLE products ALTER COLUMN product_id VARCHAR(50) NOT NULL;
ALTER TABLE sales ALTER COLUMN product_id VARCHAR(50) NOT NULL;
ALTER TABLE stores ALTER COLUMN store_id VARCHAR(50) NOT NULL;
ALTER TABLE sales ALTER COLUMN store_id VARCHAR(50) NOT NULL;
ALTER TABLE sales ALTER COLUMN sale_id VARCHAR(50) NOT NULL;
ALTER TABLE warranty ALTER COLUMN sale_id VARCHAR(50) NOT NULL;
ALTER TABLE warranty ALTER COLUMN claim_id VARCHAR(50) NOT NULL;
GO

-- ===================================================
-- 2. SAFE PRIMARY KEYS SETUP
-- ===================================================
PRINT 'Setting up Primary Keys safely...';

IF NOT EXISTS (SELECT * FROM sys.key_constraints WHERE name = 'PK_category')
    ALTER TABLE category ADD CONSTRAINT PK_category PRIMARY KEY (category_id);

IF NOT EXISTS (SELECT * FROM sys.key_constraints WHERE name = 'PK_products')
    ALTER TABLE products ADD CONSTRAINT PK_products PRIMARY KEY (product_id);

IF NOT EXISTS (SELECT * FROM sys.key_constraints WHERE name = 'PK_stores')
    ALTER TABLE stores ADD CONSTRAINT PK_stores PRIMARY KEY (store_id);

IF NOT EXISTS (SELECT * FROM sys.key_constraints WHERE name = 'PK_sales')
    ALTER TABLE sales ADD CONSTRAINT PK_sales PRIMARY KEY (sale_id);

IF NOT EXISTS (SELECT * FROM sys.key_constraints WHERE name = 'PK_warranty')
    ALTER TABLE warranty ADD CONSTRAINT PK_warranty PRIMARY KEY (claim_id);
GO

-- ===================================================
-- 3. SAFE FOREIGN KEYS SETUP
-- ===================================================
PRINT 'Setting up Foreign Keys safely...';

-- Link Products to Category
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_products_category')
    ALTER TABLE products ADD CONSTRAINT FK_products_category FOREIGN KEY (category_id) REFERENCES category(category_id);

-- Link Sales to Products
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_sales_products')
    ALTER TABLE sales ADD CONSTRAINT FK_sales_products FOREIGN KEY (product_id) REFERENCES products(product_id);

-- Link Sales to Stores
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_sales_stores')
    ALTER TABLE sales ADD CONSTRAINT FK_sales_stores FOREIGN KEY (store_id) REFERENCES stores(store_id);

-- Link Warranty to Sales
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_warranty_sales')
    ALTER TABLE warranty ADD CONSTRAINT FK_warranty_sales FOREIGN KEY (sale_id) REFERENCES sales(sale_id);
GO

PRINT '🎉 Database Relationships Configured Perfectly!';

select * from sales



select * from sales


ORDER BY LEN(sale_id), sale_id;

USE apple_retail_db;
GO

-- Look up a unique ID from the bottom of your Excel sheet
SELECT * FROM sales 
WHERE sale_id = 'QY-2039';

use apple_retail_db
--1
select count(store_id) as total_stores,country
from stores
group by country
order by count(store_id) desc

select * from warranty
select * from sales

--2
use apple_retail_db
select store_id , sum(quantity) as sum_prod
from sales
group by store_id








USE apple_retail_db;
GO

SELECT 
    s.store_id,
    st.store_name,
    SUM(s.quantity) AS total_units_sold
FROM sales s
INNER JOIN stores st ON s.store_id = st.store_id
GROUP BY st.store_name,s.store_id
ORDER BY total_units_sold DESC;

--3
select  count(sale_id)
from sales
where sale_date  >= '2023-12-01' AND sale_date <= '2023-12-31';

USE apple_retail_db;
GO

SELECT 
    COUNT(sale_id) AS total_sales_dec_2023
FROM sales
WHERE sale_date LIKE '%-12-2023';


USE apple_retail_db;
GO

SELECT 
    st.store_name, 
    w.claim_date
FROM stores st
INNER JOIN sales s ON st.store_id = s.store_id
LEFT JOIN warranty w ON s.sale_id = w.sale_id
WHERE w.claim_date IS NULL;

USE apple_retail_db;
GO
select
* from sales
select (claim_id/sale_id) as warranty_id
from warranty





USE apple_retail_db;
GO

SELECT 
    (SELECT COUNT(claim_id) FROM warranty) AS total_claims,
    (SELECT COUNT(sale_id) FROM sales) AS total_sales,
    
    -- The actual percentage calculation
    ( (SELECT COUNT(claim_id) FROM warranty) * 100.0 ) / 
     (SELECT COUNT(sale_id) FROM sales) AS percentage_void;

    USE apple_retail_db;
GO

-- 1. Create the variable and find the latest date in the dataset
DECLARE @MaxDate DATE;
SELECT @MaxDate = MAX(CONVERT(DATE, sale_date, 105)) FROM sales;

-- 2. Pull the top performing store over that trailing 12-month period
SELECT TOP 1
    s.store_id,
    st.store_name,
    SUM(s.quantity) AS total_quantity_sold
FROM sales s
JOIN stores st ON s.store_id = st.store_id
WHERE CONVERT(DATE, s.sale_date, 105) >= DATEADD(year, -1, @MaxDate)
GROUP BY s.store_id, st.store_name
ORDER BY total_quantity_sold DESC;


USE apple_retail_db;
GO

-- 1. Create the variable and find the latest date in the dataset
DECLARE @MaxDate DATE;
SELECT @MaxDate = MAX(CONVERT(DATE, sale_date, 105)) FROM sales;

-- 2. Pull the distinct product names sold in that trailing year
SELECT count(DISTINCT 
    product_id)
FROM sales 

WHERE CONVERT(DATE, sale_date, 105) >= DATEADD(year, -1, @MaxDate);

USE apple_retail_db;
GO

SELECT COUNT(claim_id) AS total_claims_2020
FROM warranty
WHERE YEAR(CONVERT(DATE, claim_date, 105)) = 2020;

USE apple_retail_db;
GO

SELECT COUNT(claim_id) AS total_claims_2020
FROM warranty
WHERE TRY_CONVERT(DATE, claim_date, 105) BETWEEN '2020-01-01' AND '2020-12-31';


USE apple_retail_db;
GO

SELECT claim_id, claim_date 
FROM warranty
WHERE TRY_CONVERT(DATE, claim_date, 105) IS NULL 
  AND claim_date IS NOT NULL;




  USE apple_retail_db;
GO

SELECT COUNT(claim_id) AS total_claims_2020
FROM warranty
WHERE YEAR(TRY_CONVERT(DATE, claim_date, 105)) = 2020;

USE apple_retail_db;
GO

SELECT 
    c.category_name,
    ROUND(AVG(p.price), 2) AS average_product_price
FROM products p 
JOIN category c ON c.category_id = p.category_id 
GROUP BY c.category_name;


USE apple_retail_db;
GO

SELECT 
    COUNT(w.claim_id) AS total_claims_for_2020_sales
FROM warranty w
JOIN sales s ON w.sale_id = s.sale_id
WHERE YEAR(TRY_CONVERT(DATE, s.sale_date)) = 2020;

USE apple_retail_db;
GO

SELECT 
    TRY_CONVERT(DATE, sale_date) AS clean_sale_date,
    SUM(quantity) AS total_quantity
FROM sales
GROUP BY TRY_CONVERT(DATE, sale_date)
ORDER BY total_quantity DESC;

SELECT 
    sale_id,        -- Grab the ID so you can track down the specific record
    sale_date AS raw_corrupt_date,
    quantity
FROM sales
WHERE sale_date IS NOT NULL 
  AND TRY_CONVERT(DATE, sale_date) IS NULL;

  USE apple_retail_db;
GO

SELECT 
    COUNT(claim_id) AS total_claims_filed_in_2020
FROM warranty
WHERE YEAR(
    COALESCE(
        TRY_CONVERT(DATE, claim_date),       -- Tries default YYYY-MM-DD
        TRY_CONVERT(DATE, claim_date, 105)  -- Tries DD-MM-YYYY if default fails
    )
) = 2020;


USE apple_retail_db;
GO

-- Step 1: Create a clean "virtual table" with properly parsed dates
WITH CleanedSales AS (
    SELECT 
        quantity,
        DAY(
            COALESCE(
                TRY_CONVERT(DATE, sale_date),       -- Try standard YYYY-MM-DD
                TRY_CONVERT(DATE, sale_date, 105)  -- Try British/Indian DD-MM-YYYY
            )
        ) AS sale_day
    FROM sales
)

-- Step 2: Run your aggregation on the clean data
SELECT 
    sale_day, 
    SUM(quantity) AS total_quantity_sold
FROM CleanedSales
WHERE sale_day IS NOT NULL  -- Excludes any truly corrupt rows
GROUP BY sale_day
ORDER BY total_quantity_sold DESC;

USE apple_retail_db;
GO

-- Step 1: Create the virtual table with cleaned dates and day names
WITH CleanedSales AS (
    SELECT 
        quantity,
        DATENAME(weekday, 
            COALESCE(
                TRY_CONVERT(DATE, sale_date),       -- Try standard YYYY-MM-DD
                TRY_CONVERT(DATE, sale_date, 105)  -- Try British/Indian DD-MM-YYYY
            )
        ) AS sale_day
    FROM sales
)

-- Step 2: Aggregate by the day name
SELECT 
    sale_day, 
    SUM(quantity) AS total_quantity_sold
FROM CleanedSales
WHERE sale_day IS NOT NULL  -- Drops any truly corrupt rows
GROUP BY sale_day
ORDER BY total_quantity_sold DESC;

