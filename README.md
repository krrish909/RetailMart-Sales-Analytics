# RetailMart Sales Analytics

## Project Overview

RetailMart Sales Analytics  is  an  end-to-end  data  analytics  project  designed to simulate the work of a Data Analyst in a retail organization.

The project transforms raw retail data into business-ready insights using **Python (Pandas), PostgreSQL, SQL, and Power BI**.

The analysis covers sales performance, profitability, customers, products, returns, inventory, employees, suppliers, and regional performance, ending with an interactive Power BI dashboard for management-level decision making.

---

## Business Problem

RetailMart requires a consolidated analytical solution to understand:

- Overall sales and profitability performance
- Product and category performance
- Customer and regional contribution
- Impact of discounts on profitability
- Product return patterns
- Inventory and reorder requirements
- Monthly sales and profit trends

The objective is to transform multiple operational datasets into actionable business insights.

---
## Dashboard Preview

1. Executive Overview

![RetailMart Executive Overview](screenshots/01_Executive_Overview.png)

2. Sales Profit Performance

![RetailMart Sales_Profit_Performance](screenshots/02_Sales_Profit_Performance.png)

3. Operations Customer Insights

![RetailMart Operations_Customer_Insights](screenshots/03_Operations_Customer_Insights.png)

## Project Workflow

```text
Raw CSV Data
      ↓
Python / Pandas
      ↓
Data Exploration & Validation
      ↓
Data Cleaning & Transformation
      ↓
Business, Revenue, Operations & Profit Analysis
      ↓
PostgreSQL Database
      ↓
SQL Views & Advanced Analysis
      ↓
Power BI Data Model
      ↓
Interactive Dashboard
      ↓
Business Insights & Recommendations
```

---

## Dataset

The project uses seven retail datasets:

| Dataset | Purpose |
|---|---|
| `orders.csv` | Customer order transactions |
| `customers.csv` | Customer demographic and segmentation data |
| `products.csv` | Product, category, brand and pricing information |
| `returns.csv` | Returned orders and return reasons |
| `inventory.csv` | Warehouse stock and reorder levels |
| `employees.csv` | Employee and regional information |
| `suppliers.csv` | Supplier information |

---

## Tools & Technologies

- **Python** — data exploration, cleaning, transformation and analysis
- **Pandas** — data manipulation, merging, grouping and aggregation
- **NumPy** — numerical operations
- **Matplotlib / Seaborn** — exploratory visualization
- **PostgreSQL** — relational database and analytical SQL
- **SQL** — joins, aggregations, CTEs, views and window functions
- **Power BI** — data modeling, DAX, KPIs and interactive dashboards
- **Jupyter Notebook** — Python analysis environment
- **Git & GitHub** — version control and project documentation

---

## Python Analysis

The Python stage is organized into five analytical notebooks.

### 01 — Data Exploration

Explored the raw datasets to understand:

- Dataset dimensions
- Column structures
- Data types
- Missing values
- Duplicate records
- Data quality
- Relationships between datasets

### 02 — Business Analysis

Analyzed core business dimensions including customers, products, orders and overall business performance.

### 03 — Revenue Analysis

Focused on revenue performance across important dimensions such as products, categories, customers and geographic markets.

### 04 — Operations Analysis

Analyzed:

- Product returns
- Return reasons
- Inventory levels
- Reorder requirements
- Employee performance
- Supplier-related operations

### 05 — Profit Analysis

Created and analyzed the core financial metrics:

```text
Sales = Quantity × Selling Price × (1 − Discount / 100)

Cost = Quantity × Cost Price

Profit = Sales − Cost

Profit Margin (%) = Profit / Sales × 100
```

Profitability was then evaluated across products, categories, brands, customers, segments, regions and discount levels.

---

## PostgreSQL Implementation

The cleaned data was loaded into PostgreSQL to create a structured relational analytical environment.

The database contains:

- Orders
- Customers
- Products
- Returns
- Inventory
- Employees
- Suppliers

Primary and foreign keys were created to maintain relationships between the tables.

Reusable SQL views were created for:

- Customer orders
- Sales analysis
- Orders + Products + Customers
- Returns analysis
- Inventory status

The SQL analysis includes:

- Aggregations
- Multi-table joins
- CTEs
- `DENSE_RANK()`
- Running totals
- `LAG()`
- `LEAD()`
- Above-average customer analysis
- Product ranking
- Monthly performance analysis

---

## Key Business KPIs

| KPI | Result |
|---|---:|
| Total Sales | ₹396.99M |
| Total Cost | ₹345.52M |
| Total Profit | ₹51.47M |
| Profit Margin | 12.97% |
| Total Orders | 5,000 |
| Total Customers | 100 |
| Average Order Value | ₹79.40K |
| Total Returns | 300 |
| Return Rate | 6.0% |

---

## Power BI Dashboard

The final Power BI report provides management with interactive analysis across four views.

### 1. Executive Overview

Provides a high-level view of:

- Sales
- Profit
- Profit Margin
- Orders
- Customers
- Return Rate
- Category performance
- Regional performance
- Monthly sales performance

### 2. Sales & Profit Performance

Provides deeper analysis of:

- Sales vs Profit
- Total Cost
- Average Order Value
- Product profitability
- Brand profitability
- Discount impact on profit
- Sales vs Profit by product

### 3. Operations & Customer Insights

Focuses on:

- Top customers
- Customer segments
- Returns and return reasons
- Warehouse inventory
- Products requiring reorder

### 4. Sales & Profit Trends

Provides detailed Year-Month analysis of sales and profit performance over time.

---

## Key Business Insights

### Overall Performance

RetailMart generated approximately **₹396.99M in sales** and **₹51.47M in profit**, resulting in an overall **12.97% profit margin**.

### Product Performance

**Electronics** is the strongest category, generating approximately **₹116M in sales** and **₹18.74M in profit**, contributing roughly **36.4% of total company profit**.

Product-level analysis also revealed significant profitability differences, including products that generate strong profit and products with negative profitability.

### Regional Performance

The **South region** is RetailMart's strongest market, generating approximately **₹251M in sales** and **₹32.49M in profit**.

### Customer Performance

The **VIP customer segment** generates the highest contribution, with approximately **₹148M in sales** and **₹19.35M in profit**.

The analysis also demonstrates that the customer generating the highest sales is not necessarily the customer generating the highest profit.

### Discount Impact

Average profit declines substantially as discount levels increase.

This indicates a strong negative association between higher discounts and profitability in the analyzed data.

### Returns

RetailMart recorded **300 returned orders**, representing a **6% return rate**.

Damaged products and wrong-item deliveries together represent more than half of recorded returns, making them important operational improvement areas.

### Inventory

Inventory analysis identified products whose current stock levels are below their reorder thresholds, allowing management to prioritize replenishment before stockouts occur.

---

## Business Recommendations

1. **Protect high-performing categories**  
   Maintain strong product availability and assortment within Electronics while monitoring its contribution to overall profitability.

2. **Strengthen discount governance**  
   Evaluate high-discount transactions using margin-based rules rather than applying broad discounting strategies.

3. **Prioritize profitable customers**  
   Use both sales and profit when identifying high-value customers for retention and loyalty initiatives.

4. **Improve weaker regional markets**  
   Investigate customer mix, product demand and sales performance in regions significantly underperforming the South.

5. **Reduce preventable returns**  
   Improve packaging and handling for damaged-product returns and strengthen picking/fulfilment accuracy to reduce wrong-item returns.

6. **Monitor inventory proactively**  
   Use reorder thresholds to identify replenishment requirements before products reach stockout levels.

7. **Review loss-making products**  
   Investigate pricing, costs, discounts and demand for products generating negative or weak profitability.

---

## Repository Structure

```text
RetailMart-Sales-Analytics/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── notebooks/
│   ├── 01_Data_Exploration.ipynb
│   ├── 02_Business_Analysis.ipynb
│   ├── 03_Revenue_Analysis.ipynb
│   ├── 04_Operations_Analysis.ipynb
│   └── 05_Profit_Analysis.ipynb
│
├── sql/
│   └── 01_create_tables.sql
│   ├── 02_import_data.sql
│   ├── 03_create_keys.sql
│   ├── 04_create_views.sql
│   └── 05_analysis_queries.sql
│
├── dashboard/
│   └── RetailMart_Sales_Analytics.pbix
│
├── screenshots/
│   ├── 01_Executive_Overview.png
│   ├── 02_Sales_Profit_Performance.png
│   ├── 03_Operations_Customer_Insights.png
│   └── 04_Monthly_Sales_Profit_Trends.png
│
├── README.md
└── requirements.tx
```

---

## Skills Demonstrated

This project demonstrates practical Data Analyst skills including:

- Data exploration and validation
- Data cleaning and transformation
- Exploratory Data Analysis (EDA)
- Data merging and feature engineering
- Business KPI development
- Revenue and profitability analysis
- Customer and product analysis
- Operational and inventory analysis
- PostgreSQL database design
- SQL joins, CTEs and window functions
- Data modeling
- DAX measures
- Interactive Power BI dashboard development
- Business insight generation
- Data-driven recommendations

---

## Project Outcome

This project demonstrates an end-to-end analytics workflow from **raw operational data to management-level business intelligence**.

Rather than focusing only on dashboard creation, the project covers the complete analytical lifecycle:

**Data → Cleaning → Transformation → Analysis → Database → SQL → Visualization → Business Decisions**
