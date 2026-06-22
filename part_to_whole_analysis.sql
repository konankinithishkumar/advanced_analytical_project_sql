/*
part to whole analysis
analyze how an individula part is perfoming compared to the overall allowing us to understand which category
has the greatest impact on the bussiness..
*/
/* Which category contribute most to the overall sales */
select category ,sales_per_category,
sales_per_category*100/(sum(sales_per_category) over()) as percentage_sales_per_category
from
(select d.category,sum(sales_amount) as sales_per_category from dim_products as d inner join fact_sales as f on d.product_key=f.product_key
group by d.category) t
order by sales_per_category*100/(sum(sales_per_category) over()) desc;