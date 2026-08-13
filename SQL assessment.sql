-- Section A: Concept Application
-- Q1. Functional difference between SELECT * and specifying column names.
-- ans- select *: fetches all the columns present in the table. it is good for quickly
--  checking or exploring the data.specifying column names: fetches only the specific columns
--  you ask for. it makes queries run faster, saves memory, and is preferred for actual projects.
-- Q2. Column rename keyword and database table structure change.
-- ans-- keyword: the as keyword is used to rename a column in the query result (e.g., select sales as total_sales).
-- table structure: no, using an alias does not change the original table in 
-- the database. it only changes how the column name looks in your output screen
-- Q3. Data type conflict with numeric value in quotes ('5000').
-- ans-- putting numbers inside quotes (like '5000') turns them into text (string).
-- if the database column stores actual numbers, comparing text with numbers forces 
-- sql to do extra conversion work, which can slow down your query or trigger a data type error.
-- Q4. ORDER BY Profit DESC vs ASC for top 10 most profitable orders.
-- ans- order by profit desc: sorts data from highest to lowest. this gives you the top 10 most profitable orders.
-- order by profit asc: sorts data from lowest to highest. this gives you the orders with the lowest profit or highest loss.
-- Q5. T-SQL equivalent of LIMIT clause in MS SQL Server.
-- ans- equivalent: in ms sql server, you use top instead of limit (for example: select top 10 * from orders).why syntax varies: different
 -- database engines (like mysql, ms sql server, postgresql) were created by different companies, so they built their own custom rules and keywords. 
-- Q6. Logical execution order of SQL query.
-- ans-sql executes it in this step-by-step order behind the scenes:
-- from: first, it locates the table.
-- where: next, it filters out unwanted rows.
-- select: then, it picks the requested columns.
-- order by: after that, it sorts the remaining data.
-- limit: finally, it cuts off the result to show only the specified number of rows.

-- Section B: Practical Task
-- Q1. Retrieve the first 20 records.
 select * from orders limit 20;
 -- Q2. Select specific columns with alias.
 select order_id, 
order_date, 
sales as total_sales, 
profit from orders;
 -- Q3. Filter high-value transactions (> 5000).
 select * from orders 
where sales > 5000;
 -- Q4. Top 10 most profitable orders.
 select * from orders 
order by profit desc 
limit 10;
 
 -- Section C: Mini Project.
-- 1
 create database if not exists superstore_db;
use superstore_db;
create table if not exists orders (
    row_id int primary key,
    order_id varchar(50),
    order_date date,
    ship_date date,
    ship_mode varchar(50),
    customer_id varchar(50),
    customer_name varchar(100),
    segment varchar(50),
    country varchar(50),
    city varchar(50),
    state varchar(50),
    postal_code varchar(20),
    region varchar(50),
    product_id varchar(50),
    category varchar(50),
    sub_category varchar(50),
    product_name varchar(255),
    sales decimal(10, 2),
    quantity int,
    discount decimal(4, 2),
    profit decimal(10, 2));
    
    -- 2
    select order_id, category, 
    sub_category, region, 
    sales, discount, profit from orders
where discount > 0.20 and profit < 0;

-- 3
select region,
count(order_id) as total_orders,
(sum(sales), 2) as total_sales,
(sum(profit), 2) as total_profit,
(avg(discount) * 100, 2) as avg_discount_percentage
from orders
group by region
order by total_profit desc;

-- 4
select category,sub_category,
count(order_id) as loss_orders_count,
(sum(profit), 2) as total_loss_amount,
(avg(discount) * 100, 2) as avg_discount_rate
from orders where profit < 0
group by category, sub_category
order by total_loss_amount asc;