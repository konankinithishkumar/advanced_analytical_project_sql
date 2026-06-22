/*
analyze change over time trends..
*/
/* -- here we have analyzed year wise sales amount.. */
select year(order_date) as year_order_placed,sum(sales_amount) as revenue_by_year,count(distinct customer_key) as total_customers from fact_sales where year(order_date) is not null group by year(order_date) order by year(order_date);


