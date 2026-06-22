/*ranking analysis..*/
/*
Which 5 products generate the highest revnue..
*/
select dim_products.product_name,sum(fact_sales.sales_amount) as revenue_per_product from dim_products inner join fact_sales on dim_products.product_key=fact_sales.product_key group by dim_products.product_name order by sum(fact_sales.sales_amount) desc limit 5;

/* which 5 products generate the lowest revenue ..*/
select dim_products.product_name,sum(fact_sales.sales_amount) as revenue_per_product from dim_products inner join fact_sales on dim_products.product_key=fact_sales.product_key group by dim_products.product_name order by sum(fact_sales.sales_amount) asc limit 5;

