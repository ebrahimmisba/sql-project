-- create database olist_ecomerse;
use olist_ecomerse;

-- creating tables for storing the datasets

create table customer_data(
customer_id varchar (50), 
customer_unique_id varchar (50),
 customer_zip_code_prefix varchar(50), 
 customer_city varchar(50),
 customer_state varchar(50)
);

create table geolocation_data(
geolocation_zip_code_prefix int, 
geolocation_lat int,
 geolocation_lng int, 
 geolocation_city varchar(50),
geolocation_state varchar(50)
);

create table order_item_data(
order_id varchar(50), 
order_item_id int,
product_id varchar(50),
seller_id varchar(50), 
 shipping_limit_date date,
price int,
freight_value int
);

create table order_payments_data(
order_id varchar(50), 
payment_sequential int,
payment_type varchar(50),
payment_installments int, 
 payment_value int
);

create table order_review_data(
review_id varchar(50), 
order_id varchar(50),
review_score int,
review_comment_title varchar(50), 
 review_comment_message varchar(50),
 review_creation_date date,
 review_answer_timestamp date
);

create table order_data(
order_id varchar(50), 
customer_id varchar(50),
order_status varchar(50),
order_purchase_timestamp varchar(50), 
 order_approved_at varchar(50),
 order_delivered_carrier_date date,
 order_delivered_customer_date date,
 order_estimated_delivery_date date
);

create table product_data(
product_id varchar(50), 
product_name_lenght int,
product_description_lenght int,
product_photos_qty int, 
 product_weight_g int,
 product_length_cm int,
 product_height_cm int,
 product_width_cm int
);

create table sellers_data(
seller_id varchar(50), 
seller_zip_code_prefix int,
seller_city varchar(50),
seller_state varchar(50)
);

create table category_name_translation(
product_category_name varchar(50), 
product_category_name_english varchar(50)
);

			--  loading data in to customer table
LOAD DATA local infile  "C:/Users/Ebrahim/Desktop/D A/my dataset for projects/sql data/olist data sets/olist_customers_dataset.csv"
 INTO TABLE customer_data
 FIELDS TERMINATED BY ','   
 ENCLOSED BY '"'                      
 LINES TERMINATED BY '\n' 
 IGNORE 1 ROWS
  (customer_id, customer_unique_id, customer_zip_code_prefix, customer_city,customer_state);
   SELECT *
FROM customer_data
limit 10;
			-- loading data into geolocation table
LOAD DATA local infile  "C:/Users/Ebrahim/Desktop/D A/my dataset for projects/sql data/olist data sets/olist_geolocation_dataset.csv"
 INTO TABLE geolocation_data
 FIELDS TERMINATED BY ','   
 ENCLOSED BY '"'                     
 LINES TERMINATED BY '\n' 
 IGNORE 1 ROWS
 (geolocation_zip_code_prefix, geolocation_lat, geolocation_lng, geolocation_city,geolocation_state);

            -- loading data in to order_ data table
LOAD DATA local infile  "C:/Users/Ebrahim/Desktop/D A/my dataset for projects/sql data/olist data sets/olist_orders_dataset.csv"
 INTO TABLE order_data
 FIELDS TERMINATED BY ','   
 ENCLOSED BY '"'                     
 LINES TERMINATED BY '\n' 
 IGNORE 1 ROWS
 (order_id, customer_id, order_status, order_purchase_timestamp,order_approved_at,order_delivered_carrier_date,order_delivered_customer_date,order_estimated_delivery_date);
 
		  -- loading data in to order_item_data table

LOAD DATA local infile "C:/Users/Ebrahim/Desktop/D A/my dataset for projects/sql data/olist data sets/olist_order_items_dataset.csv"
 INTO TABLE order_item_data
 FIELDS TERMINATED BY ','   
 ENCLOSED BY '"'                     
 LINES TERMINATED BY '\n' 
 IGNORE 1 ROWS
  (order_id, order_item_id, product_id, seller_id,shipping_limit_date,price,freight_value);
  
--  loading data in to order_payments_data table

LOAD DATA local infile  "C:/Users/Ebrahim/Desktop/D A/my dataset for projects/sql data/olist data sets/olist_order_payments_dataset.csv" 
 INTO TABLE order_payments_data
 FIELDS TERMINATED BY ','   
 ENCLOSED BY '"'                     
 LINES TERMINATED BY '\n' 
 IGNORE 1 ROWS
   (order_id, payment_sequential, payment_type, payment_installments,payment_value);
   
   --  loading data in to order_review_data table
   
LOAD DATA local infile  "C:/Users/Ebrahim/Desktop/D A/my dataset for projects/sql data/olist data sets/olist_order_reviews_dataset.csv" 
 INTO TABLE order_review_data
 FIELDS TERMINATED BY ','   
 ENCLOSED BY '"'                     
 LINES TERMINATED BY '\n' 
 IGNORE 1 ROWS
  (review_id, order_id, review_score, review_comment_title,review_comment_message,review_creation_date,review_answer_timestamp);

   --  loading data in to product_data table

LOAD DATA local infile  "C:/Users/Ebrahim/Desktop/D A/my dataset for projects/sql data/olist data sets/olist_products_dataset.csv" 
 INTO TABLE product_data
 FIELDS TERMINATED BY ','   
 ENCLOSED BY '"'                     
 LINES TERMINATED BY '\n' 
 IGNORE 1 ROWS
 (product_id, product_name_lenght, product_description_lenght, product_photos_qty,product_weight_g,product_length_cm,product_height_cm,product_width_cm);

   --  loading data in to sellers_data table

LOAD DATA local infile  "C:/Users/Ebrahim/Desktop/D A/my dataset for projects/sql data/olist data sets/olist_sellers_dataset.csv"
 INTO TABLE sellers_data
 FIELDS TERMINATED BY ','   
 ENCLOSED BY '"'                     
 LINES TERMINATED BY '\n' 
 IGNORE 1 ROWS
 (seller_id, seller_zip_code_prefix, seller_city, seller_state);
  
     --  loading data in to category_name_translation table

  LOAD DATA local infile  "C:/Users/Ebrahim/Desktop/D A/my dataset for projects/sql data/olist data sets/product_category_name_translation.csv"
INTO TABLE category_name_translation
FIELDS TERMINATED BY ','   
ENCLOSED BY '"'                     
LINES TERMINATED BY '\n' 
IGNORE 1 ROWS
(product_category_name, product_category_name_english);

-- exploratory data analysis

-- ------------------------------------------------------

-- calculating total revenue and number of distince order-- 
create view order_and_revenue as
	  with revenue as(
		    select oid.order_id,oid.price,od.order_status
			 from order_item_data oid
			 join order_data as od
			   on oid.order_id=od.order_id
               )
    select
		(select sum(price) 
		from revenue
		where order_status = 'delivered') as total_revenue,
		(select count(distinct order_id) 
			from revenue
			where order_status = 'delivered') as total_delivered_orders 
			;
	select *
    from order_and_revenue;
    
-- order_status analysis

create view order_status_analysis as
	select  order_status,
           COUNT(*) AS total_orders,
           ROUND(
              COUNT(*) * 100.0 /
              (SELECT COUNT(*) FROM order_data), 2 ) AS percentage
		FROM order_data
		GROUP BY order_status
		ORDER BY percentage DESC;
select *
from order_status_analysis;
        
        
        
-- Top 10 products by revenue (all order statuses)
create view top10_ordered_revenue as
    select p.product_id,sum(oid.price)  total_revenue 
	    from product_data as p
		join order_item_data as oid 
		on p.product_id = oid.product_id
		group by p.product_id 
		order by total_revenue desc
	   limit 10
       ;
select *
	from top10_ordered;
    
    -- Top 10 products by revenue (delivered orders only)
create view top10_deliverd_revenue as
    SELECT p.product_id, SUM(oid.price) AS total_revenue
        FROM product_data AS p
	    JOIN order_item_data AS oid
		ON p.product_id = oid.product_id
		JOIN order_data AS od
		ON oid.order_id = od.order_id
		WHERE od.order_status = 'delivered'
		GROUP BY p.product_id
        ORDER BY total_revenue DESC
        LIMIT 10
         ;
select *
from top10_deliverd_revenue;
    
    
    -- top 10 products by order number
select *
from order_item_data;
select product_id,count(*) number_of_order
from order_item_data
group by product_id
order by number_of_order desc
limit 10;

-- total number of potential customer

SELECT COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM customer_data;

-- Which payment methods are most commonly used by Olist customers

select payment_type, count(distinct order_id) total
from order_payments_data
group by payment_type
order by total desc;

-- top 10 sellers by revenue they generate

select *
from order_item_data;
with seller_revenue as(
      select seller_id,sum(price) total_revenue
      from order_item_data
	   group by seller_id
),
seller_ranking as (
       select seller_id,total_revenue,
	   rank() over( ORDER BY total_revenue DESC)AS revenue_rank
	   FROM seller_revenue
  )
SELECT *
   FROM seller_ranking
   WHERE revenue_rank <= 10
   ORDER BY revenue_rank;

-- Ranking Sellers by Number of Orders

with seller_total_product as (
   select seller_id,count(distinct order_id) no_order
         from order_item_data
         group by seller_id),
seller_rank as(
	select seller_id,no_order,
           rank() over(order by no_order desc) seller_rank
		   from seller_total_product
)
select *
  from seller_rank
  where seller_rank <= 10
  order by seller_rank
;

-- calculating Average delivery time.
SELECT
    ROUND(
        AVG(
            DATEDIFF(
                order_delivered_customer_date,
                order_purchase_timestamp
            )
        ), 2
    ) AS avg_delivery_days
FROM order_data
WHERE order_status = 'delivered';

-- calculating Average customer review score.

select 
      round(avg(review_score),2) avg_review
from order_review_data;









