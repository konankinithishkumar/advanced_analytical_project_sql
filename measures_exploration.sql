/*measures exploration..*/
/*
-- find the total sales
-- find how many items are sold
-- find the average selling price
-- find the total no of orders
-- find the total no of products
-- find the total no of customers;
-- find the total no of customers that has placed an order..
*/
/*
-- by using the above metrics we need to create the complete report.
-- generate a report that shows all key metrics of the bussiness..
*/

select 'total_sales' as measure_name,sum(sales_amount) as measure_value from fact_sales
union all
select 'total_quantity' as measure_name,sum(quantity) as measure_value from fact_sales
union all
select 'avg_selling_price' as measure_name,avg(sales_amount) as measure_value from fact_sales
union all
select 'total_orders' as measure_name,count(distinct order_number) as measure_value from fact_sales
union all
select 'total_products' as measure_name ,count(distinct product_key) as measure_value from dim_products
union all
select 'total_customers' as measure_name,count(customer_key) as measure_value from dim_customers
union all
select 'total_no_of_customers_with_orders' as measure_name,count(distinct customer_key) as measure_value from dim_customers;