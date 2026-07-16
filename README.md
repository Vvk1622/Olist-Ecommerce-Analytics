# 🛒 Olist E-Commerce Sales Analytics | End-to-End Data Analytics Project

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Power BI](https://img.shields.io/badge/PowerBI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Pandas](https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas)
![NumPy](https://img.shields.io/badge/NumPy-013243?style=for-the-badge&logo=numpy)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github)

---

# 📌 Project Overview

This project presents an end-to-end data analytics solution for the Brazilian Olist E-Commerce dataset.

The objective is to transform raw transactional data into meaningful business insights using SQL, Python, and Power BI.

The project simulates the workflow of a Data Analyst working in an analytics consulting team—from database creation and data validation to dashboard development and business recommendations.

---

# 🎯 Business Problem

Olist is a Brazilian e-commerce marketplace connecting customers with sellers across multiple product categories.

Management wants to answer key business questions:

- How much revenue is generated?
- Which products perform best?
- Which states generate maximum sales?
- Who are the best sellers
- How are deliveries performing?
- Which payment methods are preferred?
- What business improvements can increase profitability?

---

# 🎯 Business Objectives

- Analyze overall sales performance
- Understand customer behavior
- Identify high-performing product categories
- Evaluate seller performance
- Monitor delivery performance
- Analyze payment trends
- Build an interactive Power BI dashboard
- Generate business recommendations

---

# 📂 Dataset Information

**Dataset:** Brazilian E-Commerce Public Dataset by Olist

The dataset contains information about

- Customers
- Orders
- Products
- Sellers
- Payments
- Reviews
- Geolocation
- Order Items

Total Records: **100K+**

---

# 🛠 Tech Stack

- PostgreSQL
- pgAdmin
- SQL
- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Power BI
- VS Code
- Git & GitHub

---

# 🏗 Project Architecture

```

CSV Files
↓

PostgreSQL Database
↓

SQL Analysis

↓

Python EDA

↓

Power BI Dashboard

↓

Business Insights

↓

Recommendations

```

---

# 📁 Project Structure

```

01_Business_Problem/

02_Dataset/

03_Database_Design/

04_SQL/

05_Python_EDA/

06_PowerBI/

07_Business_Insights/

Dashboard_Images/

README.md

```

---

# 🗄 Database Design

The database consists of the following tables:

- Customers
- Orders
- Order Items
- Products
- Sellers
- Payments
- Reviews
- Geolocation
- Product Categories

Relationships were established using Primary Keys and Foreign Keys to maintain referential integrity.

---

# 🔍 SQL Analysis

The project includes SQL analysis across multiple business domains.

### ✔ Data Validation

- Duplicate Records
- Missing Values
- Data Quality Checks

### ✔ Sales Analysis

- Total Revenue
- Monthly Sales Trend
- Revenue by State
- Revenue by City

### ✔ Customer Analysis

- Customer Distribution
- Customer Growth
- Repeat Customers

### ✔ Product Analysis

- Top Categories
- Revenue Contribution
- Product Ranking
- Running Revenue

### ✔ Seller Analysis

- Seller Performance
- Revenue Contribution
- Seller Ranking

### ✔ Delivery Analysis

- Delivery Performance
- Late Deliveries
- Average Delivery Time

### ✔ Payment Analysis

- Payment Types
- Installment Analysis

### ✔ Advanced SQL

- CTEs
- Window Functions
- Ranking
- Running Totals

### ✔ SQL Views

Reusable SQL Views were created for reporting and dashboard integration.

---

# 🐍 Python Analysis

Python was used for:

- Data Cleaning
- Exploratory Data Analysis (EDA)
- Missing Value Analysis
- Distribution Analysis
- Correlation Analysis
- Business Insights

Libraries Used

- Pandas
- NumPy
- Matplotlib
- Seaborn

---

# 📊 Power BI Dashboard

The interactive dashboard includes:

- Executive Summary
- Customer Analysis
- Sales Analysis
- Seller Analysis
- Product Analysis
- Funnel Performance

Dashboard Features

- KPI Cards
- Monthly Revenue Trend
- Category Analysis
- State-wise Revenue
- Payment Analysis
- Delivery Status
- Interactive Filters
- Drill-down Reports

---

# 📷 Dashboard Preview

## Executive Summary

![Summary](Dashboard_Images/01_summary.png)

---

## Customer Dashboard

![Customers](Dashboard_Images/02_customers.png)

---

## Orders Dashboard

![Orders](Dashboard_Images/03_orders.png)

---

## Seller Dashboard

![Sellers](Dashboard_Images/04_sellers.png)

---

## Category Dashboard

![Categories](Dashboard_Images/05_categories.png)

---

## Funnel Performance

![Funnel](Dashboard_Images/06_funnel_performance.png)

---

# 💡 Key Business Insights

- Generated **₹13.59M** in product revenue.
- Processed **99K+** customer orders.
- São Paulo contributed the highest revenue.
- Beauty & Health was the top revenue-generating category.
- More than **96K** unique customers were served.
- Credit Card was the most preferred payment method.
- Most deliveries were completed on time.
- A small number of customers generated multiple repeat purchases.
- Seller revenue was highly concentrated among the top performers.

---

# 🚀 Business Recommendations

- Increase marketing investment in high-performing states.
- Promote high-revenue product categories.
- Improve delivery performance for delayed orders.
- Develop loyalty programs for repeat customers.
- Support low-performing sellers through targeted incentives.
- Optimize inventory for top-selling products.

---

# 📈 Future Improvements

- Customer Segmentation (RFM Analysis)
- Sales Forecasting
- Churn Prediction
- Recommendation System
- Real-time Dashboard
- Automated ETL Pipeline

---

# ▶️ How to Run the Project

1. Clone this repository.
2. Create the PostgreSQL database.
3. Import all CSV files.
4. Execute SQL scripts in sequence.
5. Run Python notebooks.
6. Open the Power BI dashboard (.pbix).

---

# 👨‍💻 Author

**Vivekanand Yadav**

Aspiring Data Analyst

Skills:

- SQL
- PostgreSQL
- Python
- Power BI
- Excel
- Data Visualization
- Business Analytics

---

⭐ If you found this project useful, feel free to star the repository.
