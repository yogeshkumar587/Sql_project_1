CREATE DATABASE Sql_project_1;

USE Sql_project_1;
 
CREATE TABLE retail_sales_clean (
    transactions_id INT PRIMARY KEY,
    sale_date DATE NOT NULL,
    sale_time TIME NOT NULL,
    customer_id INT NOT NULL,
    gender VARCHAR(10) NOT NULL,
    age INT NULL,
    category VARCHAR(20) NOT NULL,
    quantity INT NULL,
    price_per_unit DECIMAL(10,2) NULL,
    cogs DECIMAL(10,2) NULL,
    total_sale DECIMAL(10,2) NULL
);

SELECT COUNT(*) AS total_records
FROM retail_sales_clean;

-- Data Exploration

-- How Many Sales We have?
SELECT COUNT(*) AS total_sale FROM retail_sales_clean;

-- How Many Customers We have ?
SELECT COUNT(DISTINCT customer_id) as total_customers FROM retail_sales_clean;

-- Data Analysis & Business Key Problems & Answers
-- My analysis & Findings 
-- My Analysis & Findings
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05'
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales
-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05'
SELECT *
FROM retail_sales_clean
WHERE sale_date = '2022-11-05' ;

-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022
SELECT *
FROM retail_sales_clean 
WHERE category = 'Clothing'
AND quantity>= 4 
AND MONTH(sale_date) = 11
AND YEAR(sale_date)= 2022;

-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
SELECT category,COUNT(total_sale)
FROM retail_sales_clean
GROUP BY category;

-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
SELECT 
AVG(age) 
FROM retail_sales_clean 
WHERE category = 'Beauty'
GROUP BY Category;

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
SELECT * FROM retail_sales_clean 
WHERE total_sale > 1000;

-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
SELECT COUNT(transactions_id),gender,category
FROM retail_sales_clean 
GROUP BY gender,category;

-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year

WITH monthly_sales AS
(
    SELECT
        YEAR(sale_date) AS year,
        MONTH(sale_date) AS month,
        AVG(total_sale) AS avg_sales
    FROM retail_sales_clean
    GROUP BY
        YEAR(sale_date),
        MONTH(sale_date)
),
ranked_sales AS
(
    SELECT
        year,
        month,
        avg_sales,
        RANK() OVER (
            PARTITION BY year
            ORDER BY avg_sales DESC
        ) AS sales_rank
    FROM monthly_sales
)

SELECT
    year,
    month,
    avg_sales
FROM ranked_sales
WHERE sales_rank = 1
ORDER BY year;

-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales
SELECT customer_id, 
SUM(total_sale) AS total_sales
 FROM retail_sales_clean 
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5 ;

-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
SELECT COUNT(DISTINCT customer_id) AS no_of_customers ,category
FROM retail_sales_clean
GROUP BY category ;

-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)
SELECT
    CASE
        WHEN HOUR(sale_time) <= 12 THEN 'Morning'
        WHEN HOUR(sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift,

    COUNT(*) AS total_orders

FROM retail_sales_clean
GROUP BY shift
ORDER BY total_orders DESC;

-- End of the Project

