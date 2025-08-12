CREATE DATABASE Sales;
USE Sales;

Create table online_sales (
    order_id integer,
    product_id integer,
    order_date date,
    amount numeric(10,2)
);

Insert into online_sales (order_id, product_id, order_date, amount) values (1, 101, '2024-01-15', 500.00);
Insert into online_sales (order_id, product_id, order_date, amount) values (2, 102, '2024-01-20', 750.00);
commit;

Select
    extract(year  from order_date)::int as year,
    extract(month from order_date)::int as month,
    sum(amount) as total_revenue,
    count(distinct order_id) as total_orders
From online_sales
Where order_date between '2024-01-01' and '2024-12-31'
Group By 1, 2
Order By 1, 2;
