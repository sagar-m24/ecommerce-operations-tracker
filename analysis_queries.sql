-- 1. Sanity Check: Verify order counts and total revenue by status
SELECT 
    Status,
    COUNT(*) AS total_orders,
    SUM(Order_Amount) AS total_revenue_inr
FROM master_orders
GROUP BY Status;

-- 2. Courier Partner SLA Audit: Check delay rates and average delay days
SELECT 
    Courier_Partner,
    COUNT(*) AS assigned_orders,
    SUM(CASE WHEN SLA_Status = 'Delayed' THEN 1 ELSE 0 END) AS delayed_orders,
    ROUND(100.0 * SUM(CASE WHEN SLA_Status = 'Delayed' THEN 1 ELSE 0 END) / COUNT(*), 1) AS delay_rate_pct,
    ROUND(AVG(Delay_Days), 2) AS avg_delay_days
FROM master_orders
WHERE Status != 'Cancelled'
GROUP BY Courier_Partner
ORDER BY delay_rate_pct DESC;

-- 3. Return Rate by City & Product Category
SELECT 
    Customer_City,
    Product_Category,
    COUNT(*) AS valid_orders,
    SUM(CASE WHEN Status = 'Returned' THEN 1 ELSE 0 END) AS returned_orders,
    ROUND(100.0 * SUM(CASE WHEN Status = 'Returned' THEN 1 ELSE 0 END) / COUNT(*), 1) AS return_rate_pct
FROM master_orders
WHERE Status != 'Cancelled'
GROUP BY Customer_City, Product_Category
HAVING returned_orders > 0
ORDER BY return_rate_pct DESC, returned_orders DESC;

-- 4. High-Value Returned Orders (>= 5,000 INR) for Escalation
SELECT 
    Order_ID,
    Order_Date,
    Customer_City,
    Product_Category,
    Order_Amount,
    Courier_Partner,
    Delay_Days
FROM master_orders
WHERE Status = 'Returned' 
  AND Order_Amount >= 5000
ORDER BY Order_Amount DESC;
