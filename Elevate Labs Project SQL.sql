CREATE DATABASE Sales;
USE Sales;
---------------------------------------------------------------------------------------------
select * from synthetic_data;

SHOW COLUMNS FROM synthetic_data;
---------------------------------------------------------------------------------------------
SELECT COUNT(*) AS total_orders
FROM synthetic_data;
---------------------------------------------------------------------------------------------
SELECT Return_Status, COUNT(*) AS count
FROM synthetic_data
GROUP BY Return_Status;
---------------------------------------------------------------------------------------------
SELECT 
ROUND(
    SUM(CASE WHEN Return_Status = 'Returned' THEN 1 ELSE 0 END) * 100.0 
    / COUNT(*), 2
) AS overall_return_rate_percentage
FROM synthetic_data;
---------------------------------------------------------------------------------------------
SELECT 
    Product_Category,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN Return_Status = 'Returned' THEN 1 ELSE 0 END) AS returned_orders,
    ROUND(
        SUM(CASE WHEN Return_Status = 'Returned' THEN 1 ELSE 0 END) * 100.0 
        / COUNT(*), 2
    ) AS return_rate_percentage
FROM synthetic_data
GROUP BY Product_Category
ORDER BY return_rate_percentage DESC;
---------------------------------------------------------------------------------------------
SELECT 
    Shipping_Method,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN Return_Status = 'Returned' THEN 1 ELSE 0 END) AS returned_orders,
    ROUND(
        SUM(CASE WHEN Return_Status = 'Returned' THEN 1 ELSE 0 END) * 100.0 
        / COUNT(*), 2
    ) AS return_rate_percentage
FROM synthetic_data
GROUP BY Shipping_Method
ORDER BY return_rate_percentage DESC;
---------------------------------------------------------------------------------------------
SELECT 
    Payment_Method,
    ROUND(
        SUM(CASE WHEN Return_Status = 'Returned' THEN 1 ELSE 0 END) * 100.0 
        / COUNT(*), 2
    ) AS return_rate_percentage
FROM synthetic_data
GROUP BY Payment_Method
ORDER BY return_rate_percentage DESC;
---------------------------------------------------------------------------------------------
SELECT 
    CASE 
        WHEN Discount_Applied = 0 THEN 'No Discount'
        WHEN Discount_Applied BETWEEN 1 AND 10 THEN 'Low Discount'
        WHEN Discount_Applied BETWEEN 11 AND 30 THEN 'Medium Discount'
        ELSE 'High Discount'
    END AS discount_band,
    ROUND(
        SUM(CASE WHEN Return_Status = 'Returned' THEN 1 ELSE 0 END) * 100.0 
        / COUNT(*), 2
    ) AS return_rate_percentage
FROM synthetic_data
GROUP BY discount_band
ORDER BY return_rate_percentage DESC;
---------------------------------------------------------------------------------------------
SELECT 
    Return_Reason,
    COUNT(*) AS return_count
FROM synthetic_data
WHERE Return_Status = 'Returned'
GROUP BY Return_Reason
ORDER BY return_count DESC;
---------------------------------------------------------------------------------------------
SELECT 
    Product_Category,
    ROUND(AVG(Days_to_Return), 1) AS avg_days_to_return
FROM synthetic_data
WHERE Return_Status = 'Returned'
GROUP BY Product_Category
ORDER BY avg_days_to_return DESC;
---------------------------------------------------------------------------------------------
SELECT 
    MONTH(Order_Date) AS order_month,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN Return_Status = 'Returned' THEN 1 ELSE 0 END) AS returned_orders
FROM synthetic_data
GROUP BY MONTH(Order_Date)
ORDER BY order_month;
---------------------------------------------------------------------------------------------
SELECT 
    Product_Category,
    Shipping_Method,
    Payment_Method,
    Discount_Applied,
    Days_to_Return,
    Return_Status
FROM synthetic_data;
---------------------------------------------------------------------------------------------