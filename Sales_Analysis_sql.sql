SHOW VARIABLES LIKE 'local_infile';
LOAD DATA LOCAL INFILE 'C:/Users/pagad/OneDrive/Desktop/Ecommerce_sales_Analysis/Dataset/cleaned_sales.csv'
INTO TABLE sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(InvoiceNo, StockCode, Description, Quantity, InvoiceDate, UnitPrice, CustomerID, Country, Revenue);
SELECT COUNT(*) FROM sales;
SELECT InvoiceNo, Quantity, UnitPrice, Revenue
FROM sales
LIMIT 10;
SELECT
    COUNT(*) AS Total_Rows,
    SUM(Revenue) AS Total_Revenue,
    MIN(Revenue) AS Minimum_Revenue,
    MAX(Revenue) AS Maximum_Revenue
FROM sales;
TRUNCATE TABLE sales;
TRUNCATE TABLE sales;
SELECT COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM sales;
SELECT COUNT(*) AS Total_Rows,
       COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM sales;
LOAD DATA LOCAL INFILE 'C:/Users/pagad/OneDrive/Desktop/Ecommerce_sales_Analysis/Dataset/cleaned_sales.csv'
INTO TABLE sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(InvoiceNo, StockCode, Description, Quantity, InvoiceDate, UnitPrice, CustomerID, Country, Revenue);
SHOW CREATE TABLE sales;
SHOW WARNINGS LIMIT 10;
SELECT
    COUNT(*) AS Total_Rows,
    SUM(Revenue) AS Total_Revenue,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    COUNT(DISTINCT CustomerID) AS Total_Customers
FROM sales;
SELECT
    Country,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM sales
GROUP BY Country
ORDER BY Total_Revenue DESC
LIMIT 10;
SELECT
    Description,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM sales
GROUP BY Description
ORDER BY Total_Revenue DESC
LIMIT 10;
SELECT
    DATE_FORMAT(
        STR_TO_DATE(InvoiceDate, '%m/%d/%Y %H:%i'),
        '%Y-%m'
    ) AS Month,
    ROUND(SUM(Revenue), 2) AS Monthly_Revenue
FROM sales
GROUP BY Month
ORDER BY Month;
SELECT InvoiceDate
FROM sales
LIMIT 5;
SELECT
    DATE_FORMAT(InvoiceDate, '%Y-%m') AS Month,
    ROUND(SUM(Revenue), 2) AS Monthly_Revenue
FROM sales
GROUP BY DATE_FORMAT(InvoiceDate, '%Y-%m')
ORDER BY Month;