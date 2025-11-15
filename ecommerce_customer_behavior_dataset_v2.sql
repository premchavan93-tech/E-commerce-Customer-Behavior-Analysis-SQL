select*from ecommerce_customer_behavior_dataset_v2;
select count(*)from ecommerce_customer_behavior_dataset_v2;
select count(distinct Customer_ID) from ecommerce_customer_behavior_dataset_v2;
select count(distinct Order_ID) from ecommerce_customer_behavior_dataset_v2;
select count(Order_ID) as Total_Orders from ecommerce_customer_behavior_dataset_v2;
select sum(Total_Amount) as Total_Revenue from  ecommerce_customer_behavior_dataset_v2;
select avg(Total_Amount) as Average_Order_Value from ecommerce_customer_behavior_dataset_v2;

Top 5 Product Categories by Revenue
SELECT
    Product_Category,
    SUM(Total_Amount) AS Category_Revenue,
    SUM(Quantity) AS Total_Quantity_Sold
FROM
    ecommerce_customer_behavior_dataset_v2
GROUP BY
    Product_Category
ORDER BY
    Category_Revenue DESC
LIMIT 5;

-- Revenue Distribution by Gender
SELECT
    Gender,
    SUM(Total_Amount) AS Total_Revenue,
    ROUND(SUM(Total_Amount) * 100.0 / (SELECT SUM(Total_Amount) FROM ecommerce_customer_behavior_dataset_v2), 2) AS Revenue_Percentage
FROM
   ecommerce_customer_behavior_dataset_v2
GROUP BY
    Gender;


-- Device Type Preference (By Total Orders)
SELECT
    Device_Type,
    COUNT(Order_ID) AS Total_Orders
FROM
    ecommerce_customer_behavior_dataset_v2
GROUP BY
    Device_Type
ORDER BY
    Total_Orders DESC;


--  Customer Behavior - Impact of Delivery Time on Rating (Top 5 Delivery Times)
SELECT
    Delivery_Time_Days,
    ROUND(AVG(Customer_Rating), 2) AS Average_Rating,
    COUNT(Order_ID) AS Total_Orders
FROM
    ecommerce_customer_behavior_dataset_v2
GROUP BY
    Delivery_Time_Days
ORDER BY
    Total_Orders DESC
LIMIT 5;
