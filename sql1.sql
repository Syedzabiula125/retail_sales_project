use p1_retail_db;

create table  if not exists retail_sales (transactions_id int primary key,
	sale_date date,
	sale_time time,
	customer_id int,
	gender varchar(15),
	age int,
	category varchar(20),
	quantiy int,
	price_per_unit int,
	cogs float,
	total_sale int
);

select * from retail_sales;

select count(*) from retail_sales;

# finding null values at a time with OR:
select * from retail_sales;

select * from retail_sales where 
sale_date is null
or sale_time is null 
or gender is null
or age is null
or category is null
or quantiy is null
or price_per_unit is null
or cogs is null
or total_sale is null;

# count the null values in each columns using the sum aggeration:

select count(*) as total_sales ,sysum(age is null)as null_in_age,
sum(sale_date is null) as null_in_sale_time,
sum(sale_date is null) as null_in_sale_date,
sum(gender is null) as null_in_gender,
sum(category is null) as null_in_catrgory,
sum(quantiy is null) as null_in_quantiy,
sum(price_per_unit is null) as null_in_price_per_unit,
sum(cogs is null) as null_in_cogs,
sum(total_sale is null) as null_in_total_sales from retail_sales;

# Now delete the null values according to the problem statement:
set SQL_SAFE_UPDATES=0;
delete from retail_sales where sale_date is null
or sale_time is null 
or gender is null
or age is null
or category is null
or quantiy is null
or price_per_unit is null
or cogs is null
or total_sale is null;

select * from retail_sales where sale_date is null
or sale_time is null 
or gender is null
or age is null
or category is null
or quantiy is null
or price_per_unit is null
or cogs is null
or total_sale is null;

# how many sales we have:

select count(*) from retail_sales;
select * from retail_sales;

# how many unique costumers we have:

select count(distinct customer_id ) from retail_sales;
select count(distinct category ) from retail_sales;

select distinct category from retail_sales;



# write a qurey to retive all columns for sales  made on '2022-11-5',
select* from retail_sales where sale_date ='2022-11-5';

#2.write a qurey to retive all transcations where category is clothing and quality is more than 10 in the month of nov 2022	

select * from retail_sales where category ="Clothing"and sale_date between"2022-11-01" and '2022-11-30'and quantiy>=4;

select * from retail_sales;
select category,sum(quantiy) from retail_sales where category ="Clothing"and sale_date between '2022-11-01' and '2022-11-30' ;


#3. to calucalte the total sales for each category
select sum(total_sale),category from retail_sales group by category;


#4.to find the all transcations where total_sales is greater than 1000
select * from retail_sales where transactions_id>1000;

#5. to find the average age of customer who purchased the item "beauty" category
select  round(avg(age),2)as avg_age,customer_id from retail_sales where category ="beauty" group by 2 order by avg_age asc;

#6.to find total no of transcations made by each gender in each category
select * from retail_sales;
select count(transactions_id)as total_transactions ,gender ,category from retail_sales group by  category,gender;

#7.calucate avg sale for each month.find out best month selling in each year
#Finding the best month sales in each  year:

select * from (select year(sale_date) as Year_,month(sale_date)as Month_,round(avg(total_sale),2) as total,
rank() over(partition by year(sale_date) order by avg(total_sale) desc) as Rank_  from retail_sales group by Year_,Month_ )
as t1 where Rank_=1;


#8.to find the top5 customers based on the highest sales

select  customer_id,sum(total_sale) from  retail_sales group by 1 order by 2 desc limit 5;


#9.to find the no of unique customers who purchased item each category

select count(distinct customer_id)as customers,category from retail_sales group by 2;

#10. to create a new shift and no of order(ex: mrng <12 noon btw 12 n 17 evening >17)

with hour_sale 
as 
(select *, 
case when hour(sale_time)<12 then "Morning"
when hour(sale_time) between 12 and 17 then "Afternoon"
else "Evening"
end as  shift
from retail_sales)
select shift,count(*)
from hour_sale group by shift;