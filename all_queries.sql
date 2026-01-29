USE pizza_db;
-- Top 5 Best-Selling Pizzas
SELECT 
    pt.name AS pizza_name,
    pt.category,
    SUM(od.quantity) AS total_sold
FROM order_details od
JOIN pizzas p ON od.pizza_id = p.pizza_id
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name, pt.category
ORDER BY total_sold DESC
LIMIT 5;

-- Daily Revenue Trend
SELECT 
    o.date,
    ROUND(SUM(od.quantity * p.price), 2) AS daily_revenue
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
JOIN pizzas p ON od.pizza_id = p.pizza_id
GROUP BY o.date
ORDER BY o.date;

-- Peak Order Hours
SELECT 
    HOUR(o.time) AS hour_of_day,
    COUNT(o.order_id) AS order_count
FROM orders o
GROUP BY HOUR(o.time)
ORDER BY order_count DESC
LIMIT 5;

-- Most Popular Pizza Category
SELECT 
    pt.category,
    SUM(od.quantity) AS total_sold,
    ROUND(SUM(od.quantity * p.price), 2) AS category_revenue
FROM pizza_types pt
JOIN pizzas p ON pt.pizza_type_id = p.pizza_type_id
JOIN order_details od ON p.pizza_id = od.pizza_id
GROUP BY pt.category
ORDER BY total_sold DESC;

-- Average Order Value (AOV)
SELECT 
    ROUND(AVG(order_total), 2) AS average_order_value
FROM (
    SELECT 
        o.order_id,
        SUM(od.quantity * p.price) AS order_total
    FROM orders o
    JOIN order_details od ON o.order_id = od.order_id
    JOIN pizzas p ON od.pizza_id = p.pizza_id
    GROUP BY o.order_id
) AS order_totals;

-- Size Preference Analysis
SELECT 
    p.size,
    SUM(od.quantity) AS total_sold,
    ROUND(SUM(od.quantity * p.price), 2) AS size_revenue
FROM pizzas p
JOIN order_details od ON p.pizza_id = od.pizza_id
GROUP BY p.size
ORDER BY total_sold DESC;

-- Monthly Growth Revenue
SELECT 
    YEAR(o.date) AS year,
    MONTH(o.date) AS month,
    ROUND(SUM(od.quantity * p.price), 2) AS monthly_revenue,
    ROUND(LAG(SUM(od.quantity * p.price), 1) OVER (ORDER BY YEAR(o.date), MONTH(o.date)), 2) AS previous_month_revenue,
    ROUND((SUM(od.quantity * p.price) - LAG(SUM(od.quantity * p.price), 1) OVER (ORDER BY YEAR(o.date), MONTH(o.date))) / 
          LAG(SUM(od.quantity * p.price), 1) OVER (ORDER BY YEAR(o.date), MONTH(o.date)) * 100, 2) AS growth_percentage
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
JOIN pizzas p ON od.pizza_id = p.pizza_id
GROUP BY YEAR(o.date), MONTH(o.date)
ORDER BY year, month;