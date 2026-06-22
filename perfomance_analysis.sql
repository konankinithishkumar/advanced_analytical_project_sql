/*
perfomance analysis 
comparing the current value to a target values
helps measure success and compare perfomances..

analyze the yearly perfomance of the products by comapring
each products sales to both its avg sales perfomance and previous years sales

*/
with yearly_product_sales as(
select year(f.order_date) as order_year, sum(f.sales_amount) as current_sales,p.product_name from fact_sales f
left join dim_products p
on f.product_key=p.product_key
where order_date is not null
group by year(f.order_date),p.product_name)
select 
order_year,
product_name,
current_sales,
avg(current_sales) over(partition by product_name) avgsales,
current_sales-(avg(current_sales) over(partition by product_name)),
case when current_sales-(avg(current_sales) over(partition by product_name))>0 then 'Above Avg'
 when current_sales-(avg(current_sales) over(partition by product_name))<0 then 'Below Avg'
else 'Avg' end avg_change,
lag(current_sales,1,current_sales) over(partition by product_name order by order_year) as prev_year,
current_sales-lag(current_sales,1,0) over(partition by product_name order by order_year) as change_from_prev_year,
case when current_sales-lag(current_sales,1,0) over(partition by product_name order by order_year)>0 then 'Improved'
when current_sales-lag(current_sales,1,0) over(partition by product_name order by order_year)<0 then 'Declined'
else 'Same' end as change_from_prev_year
from yearly_product_sales
order by product_name,order_year