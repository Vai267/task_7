select * from sales

----------- RUNNING_SUM_OF_SALES_&_QTY

select order_date,qty,sum(sales)
over(order by order_date) as running_sum_sales
from sales
order by order_date;

select order_id ,order_date,sales,sum(qty)
over(PARTITION by order_id order by  order_date) as running_sum_qty
from sales
order by order_id,order_date;
--------------------------------------

--------- RUNNING_AVG_OF_SALES_&_QTY

select order_id,ship_date, qty, avg(sales)
over(order by ship_date) as running_avg_sales
from sales
order by ship_date;

select order_id, ship_date,sales, avg(qty)
over(PARTITION by order_id order by ship_date) as running_avg_qty
from sales
order by order_id,ship_date;