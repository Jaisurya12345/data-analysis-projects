use sampledh;
CREATE TABLE sales (
id INT,
salesperson Varchar(50),
region Varchar(50),
sale_amount Decimal(10, 2),
sale_date Date
);

INSERT INTO sales Values
(1, 'Alice', 'East', 500, '2025-08-01'),
(2, 'Bob', 'West', 300, '2025-08-01'),
(3, 'Alice', 'East', 700, '2025-08-02'),
(4, 'Bob', 'West', 400, '2025-08-02'),
(5, 'Charlie', 'East', 600, '2025-08-02');

 --  order by sale_amount desc sale gets rank 1
 
select
salesperson,
region,
sale_amount,
ROW_NUMBER() OVER (PARTITION By region ORDER By sale_amount DESC) AS rank_in_region
FROM sales;

 -- 2. running total of sales
 SELECT
salesperson,
sale_date,
sale_amount,
SUM(sale_amount) OVER (PARTITION BY salesperson ORDER BY sale_date) AS running_total
FROM sales;

-- 3. Average Sale per Region Without Grouping (AVG)
SELECT 
    salesperson,
    region,
    sale_amount,
    AVG(sale_amount) OVER (PARTITION BY region) AS avg_sale_in_region
FROM sales;


SELECT
    salesperson,
    region,
    sale_date,
    sale_amount,

    -- 1️⃣ Rank within region by sale amount
    ROW_NUMBER() OVER (
        PARTITION BY region 
        ORDER BY sale_amount DESC
    ) AS rank_in_region

FROM sales
ORDER BY region, rank_in_region

M K, [8/8/2025 1:06 PM]
SELECT
    salesperson,
    region,
    sale_date,
    sale_amount,

    -- 1️⃣ Rank within region by sale amount
    ROW_NUMBER() OVER (
        PARTITION BY region 
        ORDER BY sale_amount DESC
    ) AS rank_in_region,

M K, [8/8/2025 1:06 PM]
FROM sales
ORDER BY region, rank_in_region


-- Step 1: Create the table
use sampledh;
CREATE TABLE employee_sales (
    emp_id INT,
    emp_name VARCHAR(50),
    sales_date DATE,
    sales_amount INT
);

-- Step 2: Insert sample data
use sampledh;
INSERT INTO employee_sales (emp_id, emp_name, sales_date, sales_amount) VALUES
(1, 'Alice', '2025-08-01', 1000),
(2, 'Alice', '2025-08-02', 1200),
(3, 'Alice', '2025-08-03', 1100),
(4, 'Bob',   '2025-08-01', 900),
(5, 'Bob',   '2025-08-02', 950),
(6, 'Bob',   '2025-08-03', 1000);

-- Step 3: Query using LAG and LEAD
SELECT 
    emp_name,
    sales_date,
    sales_amount,
    LAG(sales_amount) OVER (
        PARTITION BY emp_name 
        ORDER BY sales_date
    ) AS previous_day_sales,
    LEAD(sales_amount) OVER (
        PARTITION BY emp_name 
        ORDER BY sales_date
    ) AS next_day_sales
FROM 
    employee_sales;