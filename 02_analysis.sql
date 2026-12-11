USE shopsphere;

-- Q1. Overall return rate and impact
SELECT COUNT(*) AS orders,
       SUM(Return_Flag) AS returned_orders,
       ROUND(AVG(Return_Flag) * 100, 2) AS return_rate,
       SUM(Order_Value) AS gross_sales,
       SUM(Refund_Amount) AS refunds,
       SUM(Return_Cost) AS return_costs,
       SUM(Return_Impact) AS return_impact
FROM returns_data;

-- Q2. By category
SELECT Product_Category,
       COUNT(*) AS orders,
       SUM(Return_Flag) AS returned,
       ROUND(AVG(Return_Flag) * 100, 2) AS return_rate,
       SUM(Return_Impact) AS return_impact
FROM returns_data
GROUP BY Product_Category
ORDER BY return_impact DESC;

-- Q3. Return reasons and their financial impact
SELECT Return_Reason,
       COUNT(*) AS returned,
       SUM(Return_Impact) AS return_impact
FROM returns_data
WHERE Return_Flag = 1
GROUP BY Return_Reason
ORDER BY return_impact DESC;

-- Q4. Price bands
SELECT Price_Range, COUNT(*) AS orders,
       ROUND(AVG(Return_Flag) * 100, 2) AS return_rate
FROM returns_data
GROUP BY Price_Range
ORDER BY MIN(Product_Price);

-- Q5. Discount bands
SELECT Discount_Range, COUNT(*) AS orders,
       ROUND(AVG(Return_Flag) * 100, 2) AS return_rate
FROM returns_data
GROUP BY Discount_Range
ORDER BY MIN(Discount_Applied);

-- Q6. Shipping method
SELECT Shipping_Method, COUNT(*) AS orders,
       ROUND(AVG(Return_Flag) * 100, 2) AS return_rate
FROM returns_data
GROUP BY Shipping_Method
ORDER BY return_rate DESC;

-- Q7. Locations (at least 40 orders)
SELECT User_Location, COUNT(*) AS orders,
       ROUND(AVG(Return_Flag) * 100, 2) AS return_rate
FROM returns_data
GROUP BY User_Location
HAVING COUNT(*) >= 40
ORDER BY return_rate DESC
LIMIT 5;

-- Q8. Days taken to return
SELECT ROUND(AVG(Days_to_Return), 1) AS average_days,
       MIN(Days_to_Return) AS fastest,
       MAX(Days_to_Return) AS slowest
FROM returns_data
WHERE Return_Flag = 1;

-- Q9. Top reason in each category (CTE and window function)
WITH reason_counts AS (
    SELECT Product_Category, Return_Reason, COUNT(*) AS returned
    FROM returns_data
    WHERE Return_Flag = 1
    GROUP BY Product_Category, Return_Reason
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY Product_Category ORDER BY returned DESC) AS reason_rank
    FROM reason_counts
)
SELECT Product_Category, Return_Reason, returned
FROM ranked
WHERE reason_rank = 1;
