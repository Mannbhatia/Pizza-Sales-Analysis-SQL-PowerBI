SELECT *
FROM   pizza_sales;

SELECT   pizza_id,
         count(*)
FROM     pizza_sales
GROUP BY pizza_id
HAVING   count(*) > 1;


SELECT format (
           sum (total_price),
           'C0',
           'en-IN'
       ) AS total_revenue
FROM   pizza_sales;

select round(sum(total_price) / count(distinct order_id),2) as avg_order_value from pizza_sales;

select sum(quantity) as total_pizza_sold from pizza_sales; 

select count(distinct order_id) as total_orders from pizza_sales;

SELECT * FROM   pizza_sales;

select cast(sum(quantity) * 1.0 / count(distinct order_id) as decimal(10,1))  as avg_pizza_per_order 
from pizza_sales;

select * from pizza_sales;

;with cte as 
(
select 
datename(weekday,order_date) as day_of_week,
count(distinct order_id) as total_orders,
round(sum(total_price),1) as total_sales,
sum(quantity) as total_quantity
from pizza_sales 
group by datename(weekday,order_date)
)
select * from cte 
order by case 
            when day_of_week = 'Monday' then 1 
            when day_of_week = 'Tuesday' then 2 
            when day_of_week = 'Wednesday' then 3 
            when day_of_week = 'Thursday' then 4 
            when day_of_week = 'Friday' then 5
            when day_of_week = 'Saturday' then 6
            else 7
end

select 
datename(MONTH,order_date) as order_month,
count(distinct order_id) as total_orders,
round(sum(total_price),1) as total_sales,
sum(quantity) as total_quantity
from pizza_sales 
group by datename(MONTH,order_date)
order by total_orders desc;

select * from pizza_sales;

select distinct pizza_category from pizza_sales;

;with cte as 
(
select 
pizza_category,
round(sum(total_price),2) as total_sales,
(select round(sum(total_price),2) from pizza_sales) as overall_total_sales
from pizza_sales 
group by pizza_category
)
select 
*,
concat(cast(total_sales * 100.0 / overall_total_sales as decimal(10,1)),'%') as percentage_contribution
from cte 


;with cte as 
(
select 
pizza_category,
round(sum(total_price),2) as total_sales,
round(sum(sum(total_price)) over(),2) as overall_total_sales
from pizza_sales 
group by pizza_category
)
select 
*,
concat(cast(total_sales * 100.0 / overall_total_sales as decimal(10,1)),'%') as percentage_contribution
from cte 

select * from pizza_sales 

select distinct pizza_size from pizza_sales

select 
pizza_size ,
round(sum(total_price),1) as total_sales,
round(sum(sum(total_price)) over(),2) as overall_sales,
concat(cast(sum(total_price) * 100.0 / sum(sum(total_price)) over() as decimal(10,2)),'%') as percentage_contribution
from pizza_sales 
group by pizza_size 


select 
pizza_category,
sum(quantity) as total_pizza_sold 
from pizza_sales 
group by pizza_category 
order by total_pizza_sold desc;

select top 5
pizza_name,
sum(total_price) as total_revenue 
from pizza_sales 
group by pizza_name 
order by total_revenue;


select top 5
pizza_name,
sum(quantity) as total_quantity 
from pizza_sales 
group by pizza_name 
order by total_quantity ;

select top 5
pizza_name,
count(distinct order_id) as total_orders 
from pizza_sales 
where pizza_category = 'Classic'
group by pizza_name
order by total_orders desc;

select 
datepart(hour,order_time) as order_time ,
count(distinct order_id) as total_orders 
from pizza_sales 
group by datepart(hour,order_time)
order by total_orders desc;