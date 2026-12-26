
-- Create our project database
CREATE DATABASE ecommerce_analysis;

-- Select the database
USE ecommerce_analysis;

-- Create the main sales table
CREATE TABLE ecommerce_sales (
    order_id VARCHAR(20),
    order_date VARCHAR(20),
    customer_name VARCHAR(100),
    state VARCHAR(100),
    city VARCHAR(100),
    amount DECIMAL(12,2),
    profit DECIMAL(12,2),
    quantity INT,
    category VARCHAR(50),
    sub_category VARCHAR(100)
);

USE ecommerce_analysis;

SHOW TABLES;


-- Select the database where our project data is stored
USE ecommerce_analysis;

-- Count all records (rows) in the sales table
-- This helps us verify whether all 1,500 records were imported
SELECT COUNT(*) AS total_records
FROM ecommerce_sales;

-- Display the first 10 records from our sales table
-- This helps us check whether the imported values
-- are stored in the correct columns

SELECT *
FROM ecommerce_sales
LIMIT 10;

-- Display all records from the e-commerce sales table
-- This allows us to view the complete imported dataset

SELECT *
FROM ecommerce_sales;




-- Display the structure of our e-commerce sales table
-- This shows column names, data types and other properties

DESCRIBE ecommerce_sales;



-- Count total records and missing values in each column
-- This helps us identify incomplete data

SELECT
    COUNT(*) AS total_records,
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(order_date IS NULL) AS missing_order_date,
    SUM(customer_name IS NULL) AS missing_customer_name,
    SUM(state IS NULL) AS missing_state,
    SUM(city IS NULL) AS missing_city,
    SUM(amount IS NULL) AS missing_amount,
    SUM(profit IS NULL) AS missing_profit,
    SUM(quantity IS NULL) AS missing_quantity,
    SUM(category IS NULL) AS missing_category,
    SUM(sub_category IS NULL) AS missing_sub_category
FROM ecommerce_sales;



-- Check the total number of completely duplicate records

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT CONCAT_WS('|',
        order_id,
        order_date,
        customer_name,
        state,
        city,
        amount,
        profit,
        quantity,
        category,
        sub_category
    )) AS unique_records
FROM ecommerce_sales;



-- Find the earliest and latest order dates
-- This tells us the date range of our sales data

SELECT
    MIN(STR_TO_DATE(order_date, '%d-%m-%Y')) AS first_order_date,
    MAX(STR_TO_DATE(order_date, '%d-%m-%Y')) AS last_order_date
FROM ecommerce_sales;



-- Find all unique product categories

SELECT DISTINCT category
FROM ecommerce_sales;



-- Find all unique product sub-categories

SELECT DISTINCT sub_category
FROM ecommerce_sales;




-- Find all unique states in our sales dataset

SELECT DISTINCT state
FROM ecommerce_sales;



-- Find all unique cities in our sales dataset

SELECT DISTINCT city
FROM ecommerce_sales;



-- Count the number of unique customers

SELECT
    COUNT(DISTINCT customer_name) AS total_customers
FROM ecommerce_sales;



-- Count the number of unique orders

SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM ecommerce_sales;



-- Calculate total sales revenue

SELECT
    SUM(amount) AS total_revenue
FROM ecommerce_sales;


-- Calculate total profit

SELECT
    SUM(profit) AS total_profit
FROM ecommerce_sales;


-- Calculate the total quantity of products sold

SELECT
    SUM(quantity) AS total_quantity_sold
FROM ecommerce_sales;

-- Calculate average order value

SELECT
    SUM(amount) / COUNT(DISTINCT order_id) AS average_order_value
FROM ecommerce_sales;


-- Calculate average profit per order

SELECT
    SUM(profit) / COUNT(DISTINCT order_id) AS average_profit_per_order
FROM ecommerce_sales;

-- Find the highest sales amount in a single record

SELECT
    MAX(amount) AS highest_sales_amount
FROM ecommerce_sales;

-- Find the lowest sales amount in a single record

SELECT
    MIN(amount) AS lowest_sales_amount
FROM ecommerce_sales;

-- Find the highest profit in a single record

SELECT
    MAX(profit) AS highest_profit
FROM ecommerce_sales;

-- Find the lowest profit in a single record

SELECT
    MIN(profit) AS lowest_profit
FROM ecommerce_sales;


-- Count profitable and loss-making records

SELECT
    COUNT(CASE WHEN profit > 0 THEN 1 END) AS profitable_records,
    COUNT(CASE WHEN profit < 0 THEN 1 END) AS loss_records
FROM ecommerce_sales;


-- Count sales records in each category

SELECT
    category,
    COUNT(*) AS total_records
FROM ecommerce_sales
GROUP BY category;


-- Calculate total revenue for each category

SELECT
    category,
    SUM(amount) AS total_revenue
FROM ecommerce_sales
GROUP BY category;


-- Calculate total profit for each category

SELECT
    category,
    SUM(profit) AS total_profit
FROM ecommerce_sales
GROUP BY category;


-- Calculate total revenue for each sub-category

SELECT
    sub_category,
    SUM(amount) AS total_revenue
FROM ecommerce_sales
GROUP BY sub_category;

-- Find the sub-category with the highest revenue

SELECT
    sub_category,
    SUM(amount) AS total_revenue
FROM ecommerce_sales
GROUP BY sub_category
ORDER BY total_revenue DESC
LIMIT 1;

-- Find the sub-category with the lowest revenue

SELECT
    sub_category,
    SUM(amount) AS total_revenue
FROM ecommerce_sales
GROUP BY sub_category
ORDER BY total_revenue ASC
LIMIT 1;

-- Calculate total revenue for each state

SELECT
    state,
    SUM(amount) AS total_revenue
FROM ecommerce_sales
GROUP BY state
ORDER BY total_revenue DESC;


-- Find the state with the highest revenue

SELECT
    state,
    SUM(amount) AS total_revenue
FROM ecommerce_sales
GROUP BY state
ORDER BY total_revenue DESC
LIMIT 1;

-- Find the state with the lowest revenue

SELECT
    state,
    SUM(amount) AS total_revenue
FROM ecommerce_sales
GROUP BY state
ORDER BY total_revenue ASC
LIMIT 1;

-- Calculate total revenue for each city

SELECT
    city,
    SUM(amount) AS total_revenue
FROM ecommerce_sales
GROUP BY city
ORDER BY total_revenue DESC;

-- Find the city with the highest revenue

SELECT
    city,
    SUM(amount) AS total_revenue
FROM ecommerce_sales
GROUP BY city
ORDER BY total_revenue DESC
LIMIT 1;

-- Find the city with the lowest revenue

SELECT
    city,
    SUM(amount) AS total_revenue
FROM ecommerce_sales
GROUP BY city
ORDER BY total_revenue ASC
LIMIT 1;

-- Calculate total revenue for each customer

SELECT
    customer_name,
    SUM(amount) AS total_revenue
FROM ecommerce_sales
GROUP BY customer_name
ORDER BY total_revenue DESC;

-- Find the top 5 customers by total revenue

SELECT
    customer_name,
    SUM(amount) AS total_revenue
FROM ecommerce_sales
GROUP BY customer_name
ORDER BY total_revenue DESC
LIMIT 5;

-- Find the customer with the lowest revenue

SELECT
    customer_name,
    SUM(amount) AS total_revenue
FROM ecommerce_sales
GROUP BY customer_name
ORDER BY total_revenue ASC
LIMIT 1;


-- Calculate total revenue for each order date

SELECT
    order_date,
    SUM(amount) AS total_revenue
FROM ecommerce_sales
GROUP BY order_date
ORDER BY order_date;

-- Display daily revenue in correct date order

SELECT
    STR_TO_DATE(order_date, '%d-%m-%Y') AS sales_date,
    SUM(amount) AS total_revenue
FROM ecommerce_sales
GROUP BY STR_TO_DATE(order_date, '%d-%m-%Y')
ORDER BY sales_date;

-- Calculate total revenue for each month

SELECT
    DATE_FORMAT(
        STR_TO_DATE(order_date, '%d-%m-%Y'),
        '%Y-%m'
    ) AS sales_month,
    SUM(amount) AS monthly_revenue
FROM ecommerce_sales
GROUP BY sales_month
ORDER BY sales_month;

-- Find the month with the highest revenue

SELECT
    DATE_FORMAT(
        STR_TO_DATE(order_date, '%d-%m-%Y'),
        '%Y-%m'
    ) AS sales_month,
    SUM(amount) AS monthly_revenue
FROM ecommerce_sales
GROUP BY sales_month
ORDER BY monthly_revenue DESC
LIMIT 1;

-- Find the month with the lowest revenue

SELECT
    DATE_FORMAT(
        STR_TO_DATE(order_date, '%d-%m-%Y'),
        '%Y-%m'
    ) AS sales_month,
    SUM(amount) AS monthly_revenue
FROM ecommerce_sales
GROUP BY sales_month
ORDER BY monthly_revenue ASC
LIMIT 1;

-- Calculate total profit for each month

SELECT
    DATE_FORMAT(
        STR_TO_DATE(order_date, '%d-%m-%Y'),
        '%Y-%m'
    ) AS sales_month,
    SUM(profit) AS monthly_profit
FROM ecommerce_sales
GROUP BY sales_month
ORDER BY sales_month;


-- Find the month with the highest profit

SELECT
    DATE_FORMAT(
        STR_TO_DATE(order_date, '%d-%m-%Y'),
        '%Y-%m'
    ) AS sales_month,
    SUM(profit) AS monthly_profit
FROM ecommerce_sales
GROUP BY sales_month
ORDER BY monthly_profit DESC
LIMIT 1;

-- Find the month with the biggest loss

SELECT
    DATE_FORMAT(
        STR_TO_DATE(order_date, '%d-%m-%Y'),
        '%Y-%m'
    ) AS sales_month,
    SUM(profit) AS monthly_profit
FROM ecommerce_sales
GROUP BY sales_month
ORDER BY monthly_profit ASC
LIMIT 1;

-- Calculate monthly profit margin as a percentage

SELECT
    DATE_FORMAT(
        STR_TO_DATE(order_date, '%d-%m-%Y'),
        '%Y-%m'
    ) AS sales_month,
    SUM(amount) AS monthly_revenue,
    SUM(profit) AS monthly_profit,
    ROUND(
        (SUM(profit) / SUM(amount)) * 100,
        2
    ) AS profit_margin_percentage
FROM ecommerce_sales
GROUP BY sales_month
ORDER BY sales_month;

-- Compare monthly revenue, profit, and profit margin

SELECT
    DATE_FORMAT(
        STR_TO_DATE(order_date, '%d-%m-%Y'),
        '%Y-%m'
    ) AS sales_month,

    SUM(amount) AS monthly_revenue,

    SUM(profit) AS monthly_profit,

    ROUND(
        SUM(profit) / SUM(amount) * 100,
        2
    ) AS profit_margin_percentage

FROM ecommerce_sales

GROUP BY sales_month

ORDER BY sales_month;


-- Calculate yearly revenue and profit

SELECT
    YEAR(STR_TO_DATE(order_date, '%d-%m-%Y')) AS sales_year,
    SUM(amount) AS yearly_revenue,
    SUM(profit) AS yearly_profit,
    ROUND(
        SUM(profit) / SUM(amount) * 100,
        2
    ) AS profit_margin_percentage
FROM ecommerce_sales
GROUP BY sales_year
ORDER BY sales_year;


-- Calculate quarterly revenue and profit for FY 2018-19

SELECT
    CASE
        WHEN MONTH(STR_TO_DATE(order_date, '%d-%m-%Y')) BETWEEN 4 AND 6 THEN 'Q1'
        WHEN MONTH(STR_TO_DATE(order_date, '%d-%m-%Y')) BETWEEN 7 AND 9 THEN 'Q2'
        WHEN MONTH(STR_TO_DATE(order_date, '%d-%m-%Y')) BETWEEN 10 AND 12 THEN 'Q3'
        ELSE 'Q4'
    END AS financial_quarter,

    SUM(amount) AS quarterly_revenue,
    SUM(profit) AS quarterly_profit

FROM ecommerce_sales

GROUP BY financial_quarter

ORDER BY financial_quarter;

-- Calculate quarterly revenue and profit for FY 2018-19

SELECT
    CASE
        WHEN MONTH(STR_TO_DATE(order_date, '%d-%m-%Y')) BETWEEN 4 AND 6 THEN 'Q1'
        WHEN MONTH(STR_TO_DATE(order_date, '%d-%m-%Y')) BETWEEN 7 AND 9 THEN 'Q2'
        WHEN MONTH(STR_TO_DATE(order_date, '%d-%m-%Y')) BETWEEN 10 AND 12 THEN 'Q3'
        ELSE 'Q4'
    END AS financial_quarter,

    SUM(amount) AS quarterly_revenue,
    SUM(profit) AS quarterly_profit

FROM ecommerce_sales

GROUP BY financial_quarter

ORDER BY financial_quarter;

-- Calculate quarterly revenue and profit for FY 2018-19

SELECT
    CASE
        WHEN MONTH(STR_TO_DATE(order_date, '%d-%m-%Y')) BETWEEN 4 AND 6 THEN 'Q1'
        WHEN MONTH(STR_TO_DATE(order_date, '%d-%m-%Y')) BETWEEN 7 AND 9 THEN 'Q2'
        WHEN MONTH(STR_TO_DATE(order_date, '%d-%m-%Y')) BETWEEN 10 AND 12 THEN 'Q3'
        ELSE 'Q4'
    END AS financial_quarter,

    SUM(amount) AS quarterly_revenue,
    SUM(profit) AS quarterly_profit

FROM ecommerce_sales

GROUP BY financial_quarter

ORDER BY financial_quarter;

-- Test MySQL connection
SELECT 1;

-- Calculate quarterly revenue and profit

SELECT
    CASE
        WHEN MONTH(STR_TO_DATE(order_date, '%d-%m-%Y')) BETWEEN 4 AND 6 THEN 'Q1'
        WHEN MONTH(STR_TO_DATE(order_date, '%d-%m-%Y')) BETWEEN 7 AND 9 THEN 'Q2'
        WHEN MONTH(STR_TO_DATE(order_date, '%d-%m-%Y')) BETWEEN 10 AND 12 THEN 'Q3'
        ELSE 'Q4'
    END AS financial_quarter,

    SUM(amount) AS quarterly_revenue,
    SUM(profit) AS quarterly_profit

FROM ecommerce_sales

GROUP BY financial_quarter
ORDER BY financial_quarter;



-- Calculate quarterly profit margin

SELECT
    CASE
        WHEN MONTH(STR_TO_DATE(order_date, '%d-%m-%Y')) BETWEEN 4 AND 6 THEN 'Q1'
        WHEN MONTH(STR_TO_DATE(order_date, '%d-%m-%Y')) BETWEEN 7 AND 9 THEN 'Q2'
        WHEN MONTH(STR_TO_DATE(order_date, '%d-%m-%Y')) BETWEEN 10 AND 12 THEN 'Q3'
        ELSE 'Q4'
    END AS financial_quarter,

    SUM(amount) AS quarterly_revenue,
    SUM(profit) AS quarterly_profit,

    ROUND(
        SUM(profit) / SUM(amount) * 100,
        2
    ) AS profit_margin_percentage

FROM ecommerce_sales

GROUP BY financial_quarter
ORDER BY financial_quarter;



-- Analyse revenue and profit by product category

SELECT
    category,
    SUM(amount) AS total_revenue,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity_sold

FROM ecommerce_sales

GROUP BY category

ORDER BY total_revenue DESC;



-- Analyse sales and profit by product sub-category

SELECT
    sub_category,
    SUM(amount) AS total_revenue,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity_sold
FROM ecommerce_sales
GROUP BY sub_category
ORDER BY total_revenue DESC;



-- Identify product sub-categories generating losses

SELECT
    sub_category,
    SUM(amount) AS total_revenue,
    SUM(profit) AS total_loss
FROM ecommerce_sales
GROUP BY sub_category
HAVING SUM(profit) < 0
ORDER BY total_loss ASC;

-- Find the top 5 most profitable product sub-categories

SELECT
    sub_category,
    SUM(amount) AS total_revenue,
    SUM(profit) AS total_profit
FROM ecommerce_sales
GROUP BY sub_category
ORDER BY total_profit DESC
LIMIT 5;

-- Calculate profit margin for each product category

SELECT
    category,
    SUM(amount) AS total_revenue,
    SUM(profit) AS total_profit,
    ROUND(
        (SUM(profit) / SUM(amount)) * 100,
        2
    ) AS profit_margin_percentage
FROM ecommerce_sales
GROUP BY category
ORDER BY profit_margin_percentage DESC;

-- Find the top 5 customers by number of orders

SELECT
    customer_name,
    COUNT(DISTINCT order_id) AS total_orders
FROM ecommerce_sales
GROUP BY customer_name
ORDER BY total_orders DESC
LIMIT 5;

-- Find the top 5 customers by total spending

SELECT
    customer_name,
    SUM(amount) AS total_spending,
    COUNT(DISTINCT order_id) AS total_orders
FROM ecommerce_sales
GROUP BY customer_name
ORDER BY total_spending DESC
LIMIT 5;

-- Classify customers based on their purchase frequency

SELECT
    CASE
        WHEN total_orders = 1 THEN 'One-time'
        WHEN total_orders BETWEEN 2 AND 3 THEN 'Occasional'
        ELSE 'Frequent'
    END AS customer_segment,
    COUNT(*) AS total_customers
FROM (
    SELECT
        customer_name,
        COUNT(DISTINCT order_id) AS total_orders
    FROM ecommerce_sales
    GROUP BY customer_name
) AS customer_orders
GROUP BY customer_segment
ORDER BY total_customers DESC;


-- Calculate the percentage of repeat customers

SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END) AS repeat_customers,
    ROUND(
        SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END)
        / COUNT(*) * 100,
        2
    ) AS repeat_customer_percentage
FROM (
    SELECT
        customer_name,
        COUNT(DISTINCT order_id) AS total_orders
    FROM ecommerce_sales
    GROUP BY customer_name
) AS customer_orders;



-- Calculate the average number of orders per customer

SELECT
    ROUND(AVG(total_orders), 2) AS average_orders_per_customer
FROM (
    SELECT
        customer_name,
        COUNT(DISTINCT order_id) AS total_orders
    FROM ecommerce_sales
    GROUP BY customer_name
) AS customer_orders;

-- Calculate revenue and profit for each state

SELECT
    state,
    SUM(amount) AS total_revenue,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM ecommerce_sales
GROUP BY state
ORDER BY total_revenue DESC;

-- Calculate profit margin for each state

SELECT
    state,
    SUM(amount) AS total_revenue,
    SUM(profit) AS total_profit,
    ROUND(
        (SUM(profit) / SUM(amount)) * 100,
        2
    ) AS profit_margin_percentage
FROM ecommerce_sales
GROUP BY state
ORDER BY profit_margin_percentage DESC;

-- Analyse revenue, profit, and orders by city

SELECT
    city,
    SUM(amount) AS total_revenue,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM ecommerce_sales
GROUP BY city
ORDER BY total_revenue DESC;


-- Find the top 5 cities by total profit

SELECT
    city,
    SUM(amount) AS total_revenue,
    SUM(profit) AS total_profit
FROM ecommerce_sales
GROUP BY city
ORDER BY total_profit DESC
LIMIT 5;

-- Identify cities generating an overall loss

SELECT
    city,
    SUM(amount) AS total_revenue,
    SUM(profit) AS total_loss
FROM ecommerce_sales
GROUP BY city
HAVING SUM(profit) < 0
ORDER BY total_loss ASC;


-- Find cities with negative total profit

SELECT
    city,
    SUM(amount) AS total_revenue,
    SUM(profit) AS total_profit
FROM ecommerce_sales
GROUP BY city
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;

-- Calculate profit margin for each city

SELECT
    city,
    SUM(amount) AS total_revenue,
    SUM(profit) AS total_profit,
    ROUND(
        (SUM(profit) / SUM(amount)) * 100,
        2
    ) AS profit_margin_percentage
FROM ecommerce_sales
GROUP BY city
ORDER BY profit_margin_percentage DESC;


-- Find the top 5 states by number of unique orders

SELECT
    state,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(amount) AS total_revenue
FROM ecommerce_sales
GROUP BY state
ORDER BY total_orders DESC
LIMIT 5;

-- Calculate average order value for each state

SELECT
    state,
    ROUND(
        SUM(amount) / COUNT(DISTINCT order_id),
        2
    ) AS average_order_value,
    COUNT(DISTINCT order_id) AS total_orders
FROM ecommerce_sales
GROUP BY state
ORDER BY average_order_value DESC;


-- Calculate average order value for each product category

SELECT
    category,
    ROUND(
        SUM(amount) / COUNT(DISTINCT order_id),
        2
    ) AS average_order_value,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(amount) AS total_revenue
FROM ecommerce_sales
GROUP BY category
ORDER BY average_order_value DESC;


-- Calculate total quantity sold by product category

SELECT
    category,
    SUM(quantity) AS total_quantity_sold,
    SUM(amount) AS total_revenue
FROM ecommerce_sales
GROUP BY category
ORDER BY total_quantity_sold DESC;


-- Calculate average selling price per unit by category

SELECT
    category,
    ROUND(SUM(amount) / SUM(quantity), 2) AS average_selling_price,
    SUM(quantity) AS total_quantity_sold
FROM ecommerce_sales
GROUP BY category
ORDER BY average_selling_price DESC;


-- Calculate average profit earned per unit by category

SELECT
    category,
    ROUND(SUM(profit) / SUM(quantity), 2) AS profit_per_unit,
    SUM(quantity) AS total_quantity_sold,
    SUM(profit) AS total_profit
FROM ecommerce_sales
GROUP BY category
ORDER BY profit_per_unit DESC;

-- Rank product categories based on total revenue

SELECT
    category,
    SUM(amount) AS total_revenue,
    RANK() OVER (ORDER BY SUM(amount) DESC) AS revenue_rank
FROM ecommerce_sales
GROUP BY category;


-- Rank customers based on their total spending

SELECT
    customer_name,
    SUM(amount) AS total_spending,
    RANK() OVER (ORDER BY SUM(amount) DESC) AS spending_rank
FROM ecommerce_sales
GROUP BY customer_name
ORDER BY spending_rank;

-- Calculate monthly revenue and cumulative running revenue

SELECT
    sales_month,
    monthly_revenue,
    SUM(monthly_revenue) OVER (
        ORDER BY sales_month
    ) AS running_revenue
FROM (
    SELECT
        DATE_FORMAT(
            STR_TO_DATE(order_date, '%d-%m-%Y'),
            '%Y-%m'
        ) AS sales_month,
        SUM(amount) AS monthly_revenue
    FROM ecommerce_sales
    GROUP BY sales_month
) AS monthly_sales
ORDER BY sales_month;


-- Assign row numbers to customers based on total spending
-- Return only the top 3 customers

SELECT
    customer_name,
    total_spending,
    customer_rank
FROM (
    SELECT
        customer_name,
        SUM(amount) AS total_spending,
        ROW_NUMBER() OVER (
            ORDER BY SUM(amount) DESC
        ) AS customer_rank
    FROM ecommerce_sales
    GROUP BY customer_name
) AS ranked_customers
WHERE customer_rank <= 3
ORDER BY customer_rank;

-- Compare monthly revenue with the previous month

SELECT
    sales_month,
    monthly_revenue,
    LAG(monthly_revenue) OVER (
        ORDER BY sales_month
    ) AS previous_month_revenue
FROM (
    SELECT
        DATE_FORMAT(
            STR_TO_DATE(order_date, '%d-%m-%Y'),
            '%Y-%m'
        ) AS sales_month,
        SUM(amount) AS monthly_revenue
    FROM ecommerce_sales
    GROUP BY sales_month
) AS monthly_sales
ORDER BY sales_month;


-- Compare monthly revenue with the previous month

SELECT
    sales_month,
    monthly_revenue,
    LAG(monthly_revenue) OVER (
        ORDER BY sales_month
    ) AS previous_month_revenue
FROM (
    SELECT
        DATE_FORMAT(
            STR_TO_DATE(order_date, '%d-%m-%Y'),
            '%Y-%m'
        ) AS sales_month,
        SUM(amount) AS monthly_revenue
    FROM ecommerce_sales
    GROUP BY sales_month
) AS monthly_sales
ORDER BY sales_month;


-- Calculate month-over-month revenue growth percentage

SELECT
    sales_month,
    monthly_revenue,
    previous_month_revenue,
    ROUND(
        (monthly_revenue - previous_month_revenue)
        / previous_month_revenue * 100,
        2
    ) AS revenue_growth_percentage
FROM (
    SELECT
        sales_month,
        monthly_revenue,
        LAG(monthly_revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue
    FROM (
        SELECT
            DATE_FORMAT(
                STR_TO_DATE(order_date, '%d-%m-%Y'),
                '%Y-%m'
            ) AS sales_month,
            SUM(amount) AS monthly_revenue
        FROM ecommerce_sales
        GROUP BY sales_month
    ) AS monthly_sales
) AS revenue_comparison
ORDER BY sales_month;


-- Rank months based on monthly revenue

SELECT
    sales_month,
    monthly_revenue,
    DENSE_RANK() OVER (
        ORDER BY monthly_revenue DESC
    ) AS revenue_rank
FROM (
    SELECT
        DATE_FORMAT(
            STR_TO_DATE(order_date, '%d-%m-%Y'),
            '%Y-%m'
        ) AS sales_month,
        SUM(amount) AS monthly_revenue
    FROM ecommerce_sales
    GROUP BY sales_month
) AS monthly_sales
ORDER BY revenue_rank;


-- Calculate each category's percentage contribution to total revenue

SELECT
    category,
    SUM(amount) AS category_revenue,
    ROUND(
        SUM(amount) * 100 /
        SUM(SUM(amount)) OVER (),
        2
    ) AS revenue_contribution_percentage
FROM ecommerce_sales
GROUP BY category
ORDER BY category_revenue DESC;


-- Calculate each customer's contribution to total revenue

SELECT
    customer_name,
    SUM(amount) AS customer_revenue,
    ROUND(
        SUM(amount) * 100 /
        SUM(SUM(amount)) OVER (),
        2
    ) AS revenue_contribution_percentage
FROM ecommerce_sales
GROUP BY customer_name
ORDER BY customer_revenue DESC
LIMIT 10;