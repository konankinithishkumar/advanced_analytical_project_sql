/*
Data Segreggation.
group the data based on a specific range..
*/
/*
segment products into cost ranges and count how many products fall into each segment..
*/
select segmented_based_on_cost,count(*) as count_of_products_based_on_cost from
(select product_name,cost,
case when cost<100 then 'Below 100'
when cost between 100 and 500 then '100-500'
when cost between 500 and 1000 then '500-1000'
else 'Above 1000' end as segmented_based_on_cost
from dim_products) t
group by segmented_based_on_cost;