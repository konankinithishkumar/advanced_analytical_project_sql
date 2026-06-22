/*cummulative analysis 
-- aggregate the data progeressively over time
--helps to understand whether our bussiness is growing or declining..
*/
select mnt,total_sales,sum(total_sales) over(rows between unbounded preceding and current row) as running_total
from
(select date_format(order_date,'%Y-%m') as mnt ,sum(sales_amount) as total_sales from fact_sales where order_date is not null
 group by date_format(order_date,'%Y-%m') order by date_format(order_date,'%Y-%m'))t;