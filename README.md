# E-commerce Customer Behavior Analysis

This repository contains an initial data analysis of an e-commerce customer behavior dataset to extract key business insights on sales, product performance, and customer purchasing habits.

## 📁 Files in this Repository

* `ecommerce_customer_behavior_dataset_v2.csv`: The primary dataset used for this analysis.
* `**ecommerce_customer_behavior_dataset_v2.sql**`: Contains all the SQL queries used to extract the insights.

## 📊 Key Findings

1.  **Electronics Dominance:** The **Electronics** category is the largest revenue contributor, driving nearly **50%** of the total sales.
2.  **Mobile-First Shopping:** Over **56%** of all customer orders are placed via **Mobile devices**, highlighting the importance of the mobile user experience.
3.  **Gender Revenue Parity:** Revenue is almost equally split between Male and Female customers, suggesting a broad appeal across demographics.
4.  **Acceptable Delivery Times:** Delivery times between 3 and 7 days do not show a significant negative impact on average customer ratings, which remain consistently high (near 3.9/5).

## 🛠️ Tools and Technologies

* **SQL (SQLite dialect):** Used for querying and aggregating data to extract insights.
* **Python (Pandas, SQLite3):** Used for data loading and execution of SQL queries (as shown in the analysis code).

## 🚀 How to Replicate Analysis

1.  **Database Setup:** Import the `ecommerce_customer_behavior_dataset_v2.csv` file into your preferred relational database (e.g., PostgreSQL, SQLite, MySQL).
2.  **Table Name:** Ensure the table is named `ecommerce_customer_behavior_dataset_v2`.
3.  **Run Queries:** Execute the queries found in the `ecommerce_analysis.sql` file.
