# Codomax Internship — Module 03
## Week 3: Business Data Analysis Using SQL

### Project overview
This project uses a small fictional retail-business dataset to analyze orders, customers, products, sales trends, and performance metrics with SQL.

### Tools
- MySQL 8.0+
- MySQL Workbench (or another MySQL client)
- VS Code (optional, for editing the SQL file)

### Repository structure
```text
Codomax_Module_03_Business_Data_Analysis_SQL/
├── data/
│   ├── customers.csv
│   ├── products.csv
│   ├── orders.csv
│   └── order_items.csv
├── sql/
│   └── business_data_analysis.sql
└── README.md
```

### How to run
1. Install and open MySQL Workbench.
2. Open `sql/business_data_analysis.sql`.
3. Execute the complete script.
4. Refresh the Schemas panel and select `codomax_business_analysis`.
5. Run the analysis queries individually to inspect the results.

The SQL script creates the database and tables, inserts the sample records, and runs analysis queries. The CSV files are also included as readable copies of the sample data.

### SQL concepts demonstrated
- `CREATE DATABASE` and `CREATE TABLE`
- Primary keys and foreign keys
- `INSERT INTO`
- `SELECT` and `WHERE`
- `ORDER BY`
- `GROUP BY` and `HAVING`
- Aggregate functions: `COUNT`, `SUM`, `AVG`
- `INNER JOIN`
- Date-based monthly grouping

### Business questions answered
1. Which orders have been delivered?
2. Which products have the highest unit prices?
3. How many orders are in each status?
4. Which products sell the most units?
5. Which product category contributes the most sales value?
6. Which customers have the highest delivered-order spend?
7. How do delivered sales change month by month?
8. Which customers have placed multiple delivered orders?
9. What are the overall delivered-order, unit-sales, and revenue KPIs?

### Sample business insights
- Product-category sales can be compared to identify categories contributing more revenue.
- Customer-wise spend helps identify valuable repeat customers.
- Monthly sales totals help observe changes in business performance.
- Order-status counts help monitor pending and cancelled orders.

These are sample records created for learning; they are not real company data. Run the SQL queries to obtain the exact figures from the dataset.

### GitHub upload
Create a new repository named `Codomax-Module-3-Business-Data-Analysis-SQL`, then upload the contents of this folder. Keep the `data`, `sql`, and `README.md` files in the repository root structure.
