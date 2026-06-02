-- =========================================
-- E-COMMERCE SALES ANALYTICS PROJECT
-- SQL QUERIES FILE
-- =========================================
-- =========================
-- KPI METRICS
-- =========================
-- Total Revenue
SELECT ROUND(SUM(TotalPrice),2) AS Total_Revenue
FROM ecom.data;

-- Total Orders
SELECT COUNT(*) AS Total_Orders
FROM ecom.data;

-- Unique Customers
SELECT COUNT(DISTINCT CustomerID) AS Unique_Customers
FROM ecom.data;

-- Average Order Value
SELECT ROUND(AVG(TotalPrice),2) AS Avg_Order_Value
FROM ecom.data;

-- Total Units Sold
SELECT SUM(Quantity) AS Units_Sold
FROM ecom.data;

-- =========================
-- PRODUCT ANALYSIS
-- =========================

-- Revenue by Product
SELECT Product,
       ROUND(SUM(TotalPrice),2) AS Revenue
FROM ecom.data
GROUP BY Product
ORDER BY Revenue DESC;

-- Quantity Sold by Product
SELECT Product,
       SUM(Quantity) AS UnitsSold
FROM ecom.data
GROUP BY Product
ORDER BY UnitsSold DESC;

-- Product Ranking
SELECT Product,
       SUM(TotalPrice) AS Revenue,
       RANK() OVER(ORDER BY SUM(TotalPrice) DESC) AS ProductRank
FROM ecom.data
GROUP BY Product;

-- =========================
-- CUSTOMER ANALYSIS
-- =========================

-- Top Customers
SELECT CustomerID,
       ROUND(SUM(TotalPrice),2) AS TotalSpent
FROM ecom.data
GROUP BY CustomerID
ORDER BY TotalSpent DESC
LIMIT 10;

-- Customer Ranking
SELECT CustomerID,
       SUM(TotalPrice) AS Revenue,
       DENSE_RANK() OVER(ORDER BY SUM(TotalPrice) DESC) AS CustomerRank
FROM ecom.data
GROUP BY CustomerID;

-- =========================
-- MARKETING ANALYSIS
-- =========================

-- Revenue by Referral Source
SELECT ReferralSource,
       COUNT(*) AS Orders,
       ROUND(SUM(TotalPrice),2) AS Revenue
FROM ecom.data
GROUP BY ReferralSource
ORDER BY Revenue DESC;

-- Average Order Value by Channel
SELECT ReferralSource,
       ROUND(AVG(TotalPrice),2) AS AvgOrderValue
FROM ecom.data
GROUP BY ReferralSource;

-- =========================
-- PAYMENT ANALYSIS
-- =========================

-- Payment Method Usage
SELECT PaymentMethod,
       COUNT(*) AS Orders
FROM ecom.data
GROUP BY PaymentMethod
ORDER BY Orders DESC;

-- Revenue by Payment Method
SELECT PaymentMethod,
       ROUND(SUM(TotalPrice),2) AS Revenue
FROM ecom.Data
GROUP BY PaymentMethod;

-- =========================
-- ORDER OPERATIONS
-- =========================

-- Order Status Count
SELECT OrderStatus,
       COUNT(*) AS Orders
FROM ecom.data
GROUP BY OrderStatus;

-- Revenue by Order Status
SELECT OrderStatus,
       ROUND(SUM(TotalPrice),2) AS Revenue
FROM ecom.data
GROUP BY OrderStatus;

-- =========================
-- MONTHLY SALES TREND
-- =========================
SELECT 
    YEAR(STR_TO_DATE(Date, '%d %M %Y')) AS Year,
    MONTH(STR_TO_DATE(Date, '%d %M %Y')) AS Month,
    ROUND(SUM(TotalPrice),2) AS Revenue
FROM ecom.data
GROUP BY 
    YEAR(STR_TO_DATE(Date, '%d %M %Y')),
    MONTH(STR_TO_DATE(Date, '%d %M %Y'))
ORDER BY Year, Month;
