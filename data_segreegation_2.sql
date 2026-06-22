/*
This is also data segmentation..
*/

select grouped_based_on_spending_behaviour,count(*) as count_of_customers_based_on_spending_behaviour from
(select c.customer_key,sum(f.sales_amount) as total_spending,
min(order_date) as first_order,
max(order_date) as last_order ,
case when timestampdiff(month,min(order_date),max(order_date))>=12 and sum(f.sales_amount)>5000 then 'VIP'
when timestampdiff(month,min(order_date),max(order_date))>=12 and sum(f.sales_amount)<=5000 then 'Regular'
else 'New' end as grouped_based_on_spending_behaviour
from fact_sales as f
left join dim_customers as c
on f.customer_key=c.customer_key 
group by c.customer_key)t
group by grouped_based_on_spending_behaviour;