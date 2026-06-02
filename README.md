🚀 📊 E-COMMERCE BUSINESS INTELLIGENCE PROJECT (SQL)

🧠 PROJECT OVERVIEW

This project analyzes real-world e-commerce data using SQL to extract meaningful business insights.
The goal is to transform raw transactional data into actionable business intelligence for decision-making.

🎯 BUSINESS OBJECTIVE

The analysis focuses on answering key business questions:

📈 How is overall sales performance trending?

🛍️ Which products generate the most revenue?

👥 Who are the most valuable customers?

📣 Which marketing channels drive sales?

💳 What are the preferred payment methods?

🚚 How efficient are order operations?

🧱 DATASET OVERVIEW

Dataset Name: ecommerce_orders

📌 Columns:

OrderID → Unique order identifier

Date → Order date

CustomerID → Unique customer ID

Product → Product name

Quantity → Number of units purchased

UnitPrice → Price per unit

PaymentMethod → Mode of payment

OrderStatus → Status of order (Completed, Cancelled, etc.)

ItemsInCart → Number of items in cart

CouponCode → Discount code used

ReferralSource → Marketing channel/source

TotalPrice → Final order value


📊 KEY BUSINESS KPIs

-- Total Revenue

SELECT ROUND(SUM(TotalPrice),2) AS Total_Revenue

FROM ecommerce_orders;

-- Total Orders

SELECT COUNT(*) AS Total_Orders

FROM ecommerce_orders;

-- Unique Customers

SELECT COUNT(DISTINCT CustomerID) AS Unique_Customers

FROM ecommerce_orders;

-- Average Order Value

SELECT ROUND(AVG(TotalPrice),2) AS Avg_Order_Value

FROM ecommerce_orders;

-- Total Units Sold

SELECT SUM(Quantity) AS Units_Sold

FROM ecommerce_orders;


🛍️ PRODUCT PERFORMANCE ANALYSIS

-- Revenue by Product

SELECT Product,

       ROUND(SUM(TotalPrice),2) AS Revenue

FROM ecommerce_orders

GROUP BY Product

ORDER BY Revenue DESC;

-- Quantity Sold by Product

SELECT Product,

       SUM(Quantity) AS UnitsSold

FROM ecommerce_orders

GROUP BY Product

ORDER BY UnitsSold DESC;


👥 CUSTOMER ANALYSIS

-- Top Customers

SELECT CustomerID,

       ROUND(SUM(TotalPrice),2) AS TotalSpent

FROM ecommerce_orders

GROUP BY CustomerID

ORDER BY TotalSpent DESC

LIMIT 10;


-- Customer Ranking

SELECT CustomerID,

       SUM(TotalPrice) AS Revenue,
       
       DENSE_RANK() OVER(ORDER BY SUM(TotalPrice) DESC) AS CustomerRank

FROM ecommerce_orders

GROUP BY CustomerID;


📣 MARKETING CHANNEL ANALYSIS

-- Revenue by Referral Source

SELECT ReferralSource,

       COUNT(*) AS Orders,
       
       ROUND(SUM(TotalPrice),2) AS Revenue

FROM ecommerce_orders

GROUP BY ReferralSource

ORDER BY Revenue DESC;


💳 PAYMENT ANALYSIS

-- Payment Method Usage

SELECT PaymentMethod,

       COUNT(*) AS Orders

FROM ecommerce_orders

GROUP BY PaymentMethod

ORDER BY Orders DESC;


🚚 ORDER OPERATIONS ANALYSIS

-- Order Status Distribution

SELECT OrderStatus,

       COUNT(*) AS Orders

FROM ecommerce_orders

GROUP BY OrderStatus;


📈 MONTHLY SALES TREND

-- Monthly Revenue Trend

SELECT YEAR(STR_TO_DATE(Date,'%d %M %Y')) AS Year,

       MONTH(STR_TO_DATE(Date,'%d %M %Y')) AS Month,
       
       ROUND(SUM(TotalPrice),2) AS Revenue

FROM ecommerce_orders

GROUP BY YEAR(STR_TO_DATE(Date,'%d %M %Y')),

         MONTH(STR_TO_DATE(Date,'%d %M %Y'))

ORDER BY Year, Month;


💡 KEY BUSINESS INSIGHTS

Revenue is highly concentrated in a few top products

A small group of customers contributes majority of revenue

Marketing channels show uneven performance

Sales follow seasonal/monthly patterns

Payment preferences are dominated by a few methods


📌 BUSINESS RECOMMENDATIONS

Focus marketing on top-performing referral channels

Promote high-revenue products

Improve weak payment methods

Implement customer retention strategies

Optimize operations to reduce cancellations

📁 PROJECT STRUCTURE

Ecommerce-SQL-Analytics/

│

├── queries.sql

├── dataset.csv

├── README.md

└── dashboard_screenshots/


🚀 PROJECT IMPACT

✔ Real-world SQL analytics experience

✔ Business KPI tracking

✔ Customer & product segmentation

✔ Marketing performance evaluation

✔ Data-driven decision making mindset


👤 AUTHOR

K. Durga Nageswararao

Aspiring Data Analyst | M.Sc. Statistics

LinkedIn: (www.linkedin.com/in/
durganageswararao)

GitHub: https://github.com/Nageswararaokakarapathi

Data Analytics Project | SQL Portfolio Case Study

⭐ NOTE

If you like this project, please star the repository ⭐
