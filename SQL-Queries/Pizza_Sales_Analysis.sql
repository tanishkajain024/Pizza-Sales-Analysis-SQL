/*
Pizza Sales Analysis - SQL Server
*/

SELECT SUM(total_price) AS Total_Revenue 
FROM pizza_sales;

SELECT SUM(total_price) / COUNT(DISTINCT(order_id)) AS average_order_value 
FROM pizza_sales;

SELECT SUM(quantity) AS Total_Pizzas_Sold 
FROM pizza_sales;

SELECT COUNT(DISTINCT(order_id)) AS Total_Orders 
FROM pizza_sales;

SELECT CAST(CAST(SUM(quantity) AS DECIMAL(10,2))/CAST(COUNT(DISTINCT(order_id)) AS DECIMAL(10,2)) AS DECIMAL(10,2)) AS Average_Pizzas_Per_Order 
FROM pizza_sales;

SELECT DATENAME(DW, order_date) AS order_day, COUNT(DISTINCT order_id) AS total_orders 
FROM pizza_sales 
GROUP BY DATENAME(DW, order_date);

SELECT DATENAME(MONTH, order_date) AS order_month, COUNT(DISTINCT order_id) AS total_orders 
FROM pizza_sales 
GROUP BY DATENAME(Month, order_date);

SELECT pizza_category, SUM(total_price) AS total_sales, SUM(total_price)*100 / 
(SELECT SUM(total_price) FROM pizza_sales) AS PCT 
FROM pizza_sales
GROUP BY pizza_category;

SELECT pizza_size, CAST(SUM(total_price) AS DECIMAL(10,2)) AS total_sales, CAST(SUM(total_price)*100 / 
(SELECT SUM(total_price) FROM pizza_sales) AS DECIMAL(10,2))AS PCT
FROM pizza_sales
GROUP BY pizza_size
ORDER BY PCT;

SELECT pizza_category, SUM(quantity) AS Total_Pizzas 
FROM pizza_sales 
GROUP BY pizza_category;

SELECT TOP 5 pizza_name, SUM(total_price) AS Total_Revenue 
FROM pizza_sales 
GROUP BY pizza_name
ORDER BY Total_Revenue DESC;

SELECT TOP 5 pizza_name, SUM(quantity) AS Total_Quantity
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Quantity DESC;

SELECT TOP 5 pizza_name, COUNT(DISTINCT(order_id)) AS Total_Orders 
FROM pizza_sales 
GROUP BY pizza_name
ORDER BY Total_Orders DESC;

SELECT TOP 5 pizza_name, CAST(SUM(total_price) AS DECIMAL(10,2)) AS Total_Revenue 
FROM pizza_sales 
GROUP BY pizza_name
ORDER BY Total_Revenue ASC;

SELECT TOP 5 pizza_name, SUM(quantity) AS Total_Quantity
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Quantity;

SELECT TOP 5 pizza_name, COUNT(DISTINCT order_id) AS Total_Orders 
FROM pizza_sales 
GROUP BY pizza_name
ORDER BY Total_Orders;