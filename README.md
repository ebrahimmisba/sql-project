# sql-project

# Olist E-Commerce Data Analysis Using SQL

## Project Overview

This project focuses on analyzing the Brazilian e-commerce dataset from Olist using MySQL. The main objective is to explore the company's e-commerce operations and answer business-related questions using SQL queries.

The analysis examines sales performance, order distribution, product performance, customer information, seller performance, payment methods, delivery performance, and customer satisfaction.

The project demonstrates the application of SQL for data exploration, aggregation, analysis, and reporting.

## Dataset Description

The project uses the Brazilian E-Commerce Public Dataset by Olist, available on Kaggle.

The dataset contains information about e-commerce transactions, customers, products, sellers, payments, reviews, and delivery.

The following nine tables were created and populated in MySQL:

Table Description  
 `customer_data` Customer IDs, unique customer IDs, locations, and states.  
 `geolocation_data` Geographic information, including postal codes, latitude, longitude, cities, and states.
`order_data` Order information, including order status and purchase and delivery dates.  
 `order_item_data` Products purchased in each order, sellers, prices, and freight values.  
 `order_payments_data` Payment methods, installments, and payment values.  
 `order_review_data` Customer review scores and comments.  
 `product_data` Product dimensions, weight, and other product characteristics.  
 `sellers_data` Seller IDs and location information.  
 `category_name_translation` Translation of product category names into English.

## &#x20;Tools Used

- MySQL: Database creation, data import, exploratory analysis, and SQL queries.
- MySQL Workbench: Writing and executing SQL queries and managing the database.

## &#x20;Data Import and Preparation

The project began by creating a MySQL database named `olist_ecomerse` and defining the tables required to store the dataset.

The CSV files were imported into their respective tables using MySQL's `LOAD DATA LOCAL INFILE` option.

Basic data exploration was then performed to understand the structure and contents of the imported tables.

## Business Questions and Analysis

The project investigates the following business questions:

### Sales and Order Analysis

- What is the total revenue generated from delivered orders?
- How many orders have been delivered?
- What is the distribution of orders across different order statuses?

### Product Analysis

- Which are the top 10 products by revenue?
- Which are the top 10 products by revenue among delivered orders?
- Which products have the highest number of order-item records?

### Customer Analysis

- How many unique customers are represented in the dataset?

### Payment Analysis

- Which payment methods are most commonly used by customers?

### Seller Analysis

- Which are the top 10 sellers by revenue?
- Which sellers have the highest number of distinct orders?

### Delivery Analysis

- What is the average delivery time from purchase to customer delivery?

### Customer Satisfaction Analysis

- What is the average customer review score?

## SQL Techniques Applied

The project applies several SQL concepts and techniques, including:

- Database and table creation
- CSV data import using `LOAD DATA LOCAL INFILE`
- SELECT statements and filtering
- Aggregate functions such as `SUM()`, `COUNT()`, and `AVG()`
- GROUP BY and ORDER BY
- INNER JOIN
- Subqueries
- Common Table Expressions (CTEs)
- Window functions, including `RANK()`
- Date calculations using `DATEDIFF()`
- Data aggregation and percentage calculations
- Creating and querying SQL views

## Analytical Views Created

The following views were created to organize and simplify access to selected analytical results:

View Purpose  
 order_and_revenue ....... Summarizes total revenue and delivered orders.  
 order_status_analysis...... Shows the number and percentage of orders by status.  
 top10_ordered_revenue..... Identifies the top 10 products by revenue across all order statuses.
top10_deliverd_revenue ......Identifies the top 10 products by revenue among delivered orders.

## Key Findings

The analysis is designed to provide insights into:

- Overall sales revenue and delivered order performance.
- The distribution of orders across different statuses.
- Products generating the highest sales revenue.
- Customer representation within the dataset.
- Customer payment method preferences.
- Sellers contributing the highest revenue and serving the most orders.
- Average order delivery time.
- Overall customer review scores.

## &#x20;Conclusion

This project demonstrates how SQL can be used to explore an e-commerce dataset, investigate business questions, and generate analytical insights.

By applying SQL techniques such as joins, aggregations, CTEs, subqueries, window functions, and views, the project provides an understanding of different aspects of e-commerce operations and business performance.
