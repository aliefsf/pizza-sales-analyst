# Pizza Sales Analysis | SQL Project

## Project Overview

This project focuses on analyzing pizza sales data throughout 2015 using SQL (MySQL). The analysis aims to evaluate overall sales performance, identify top and bottom-performing products, understand sales trends, and explore product preferences based on pizza size and category.

The results provide business insights into sales performance and purchasing patterns that can support data-driven decision-making.

## Business Objectives

This analysis addresses four main business questions:

1. Sales Performance: How is the overall sales performance based on revenue, pizzas sold, total orders, and average order value?
2. Product Performance: Which pizza products generate the highest and lowest sales quantities and revenue?
3. Sales Trends: How do sales patterns vary by hour, day, and month?
4. Product Preference: Which pizza sizes and categories are the most popular?

## Dataset Overview

- Dataset: Pizza Sales Dataset
- Source: Kaggle
- Period: January 1 – December 12, 2015
- Total Records: 48,620 rows
- Total Columns: 12
- Database: MySQL

The dataset contains transaction-level information, including order IDs, pizza names, quantities, prices, order dates, order times, sizes, and categories.

## Tools & Technologies

- MySQL: Data cleaning, data validation, and exploratory data analysis.
- phpMyAdmin: Database management and SQL query execution.

## Project Workflow

### 1. Data Validation
- Checked the total number of records.
- Identified NULL values across all columns.
- Checked duplicate pizza IDs.
- Reviewed data types and data consistency.

### 2. Data Cleaning
- Corrected data types for pizza IDs, order IDs, and quantities.
- Standardized inconsistent date formats.
- Converted order dates into DATE format.
- Converted order times into TIME format.
- Verified the cleaned dataset and ensured the total record count remained unchanged.

### 3. Exploratory Data Analysis (EDA)

Conducted analysis to answer the four main business questions:

- Overall Sales Performance
- Product Performance
- Sales Trends
- Product Preference

## Key Findings

### 1. Overall Sales Performance

| Metric | Result |
|---|---:|
| Total Revenue | 817,860.05 |
| Total Pizzas Sold | 49,574 |
| Total Orders | 21,350 |
| Average Order Value | 38.31 |

### 2. Product Performance

- The Classic Deluxe Pizza recorded the highest sales quantity with 2,453 pizzas sold.
- The Thai Chicken Pizza generated the highest revenue of 43,434.25.
- The Brie Carre Pizza had the lowest sales quantity and revenue.
- The Barbecue Chicken Pizza ranked among the top five products in both sales quantity and revenue.

### 3. Sales Trends

- By Hour: 12:00 PM recorded the highest number of orders, with 2,520 orders.
- By Day: Friday had the highest sales, generating revenue of 129,690.90.
- By Month: January recorded the highest monthly revenue of 71,620.15, while December recorded the lowest at 61,058.10.

### 4. Product Preference

- Large (L) was the most popular pizza size, with 18,956 pizzas sold.
- Classic was the leading pizza category, with 14,888 pizzas sold.
- Large size also generated the highest revenue among all pizza sizes.
- Classic category generated the highest revenue among all pizza categories.

## Conclusion

The analysis reveals that the business generated 817,860.05 in total revenue from 21,350 orders throughout the analyzed period.

The Classic Deluxe Pizza was the best-selling product by quantity, while the Thai Chicken Pizza generated the highest revenue. Sales activity peaked at 12:00 PM and on Fridays. In terms of product preferences, Large pizza size and Classic category showed the strongest sales performance.

These findings provide an overview of sales performance, product contribution, and purchasing patterns that can help support future business decisions.

## Project Files

- `pizza_sales_analysis.sql` — SQL queries for data validation, data cleaning documentation, and exploratory data analysis.
- `README.md` — Project documentation.
- `dashboard/` — Directory for the Power BI dashboard (to be added).

## Notes

The dataset does not contain customer identification information. Therefore, product preference analysis is based on transaction data rather than individual customer behavior.