# E-Commerce Cloud Data Analytics Pipeline

[![Live Dashboard](https://img.shields.io/badge/Tableau_Public-Live_Dashboard-E97627?style=for-the-badge&logo=tableau&logoColor=white)](https://public.tableau.com/app/profile/satya.prakash.singh5812/viz/E-CommerceExecutiveSalesDashboard/SalesDashboard)
[![Python](https://img.shields.io/badge/Python-3.10+-3776AB?style=for-the-badge&logo=python&logoColor=white)](#local-setup)
[![Snowflake](https://img.shields.io/badge/Snowflake-Cloud_DW-29B5E8?style=for-the-badge&logo=snowflake&logoColor=white)](#pipeline-architecture)
[![SQL](https://img.shields.io/badge/SQL-Data_Validation-4479A1?style=for-the-badge&logo=postgresql&logoColor=white)](#sql-validation)

Most public e-commerce datasets are either too small or already pre-cleaned. I built this project to simulate a practical retail analytics workflow from scratch—generating **55,000 multi-category transactions** in Python, automating batch ingestion into **Snowflake**, validating the warehouse metrics with **SQL**, and publishing an interactive executive dashboard on **Tableau Public**.

---

### Quick Navigation
- [Live Interactive Dashboard](#live-interactive-dashboard)
- [Pipeline Architecture](#pipeline-architecture)
- [Key Business Findings](#key-business-findings)
- [Dataset Schema](#dataset-schema)
- [Local Setup](#local-setup)
- [SQL Validation](#sql-validation)

---

## Live Interactive Dashboard

👉 **[Explore the Live Dashboard on Tableau Public](https://public.tableau.com/app/profile/satya.prakash.singh5812/viz/E-CommerceExecutiveSalesDashboard/SalesDashboard)**

Use the interactive filters on the right panel of the dashboard to slice all five views simultaneously by **Category**, **Region**, and **Order Date**.

![E-Commerce Executive Sales Dashboard](assets/dashboard_preview.png)

---

## Pipeline Architecture

```mermaid
flowchart LR
    A[Python ETL Script\nload_data.py] -->|Generates & Cleans\n55,000 Rows| B[(Live_Sales.csv\nLocal Staging)]
    B -->|Batch Ingestion\nsnowflake-connector| C[(Snowflake Cloud DW\nECOMMERCE_TRANSACTIONS)]
    C -->|SQL Audit &\nKPI Aggregation| D[Verified Warehouse\nMetrics]
    D -->|Connected Data Source| E[Tableau Public\nExecutive Dashboard]
```

1. **Data Generation & Transformation (`load_data.py`):** Simulates 55,000 realistic e-commerce orders across four product categories and four Indian sales regions, computing order-level discounts, net revenue, and profit margins.
2. **Cloud Warehousing (`Snowflake`):** Connects securely via environment variables (`python-dotenv`) and loads the dataset into `ECOMMERCE_DB.PUBLIC.ECOMMERCE_TRANSACTIONS`.
3. **Executive BI Layer (`Tableau Public`):** Translates raw transaction rows into five linked visuals—KPI summary cards, monthly revenue trends, product-level rankings, regional profitability, and payment/fulfillment breakdowns.

---

## Key Business Findings

Across **55,000 unique orders**, the dataset surfaces the following operational and financial patterns:

| Metric | Value | Notes |
| :--- | :--- | :--- |
| **Total Revenue** | **₹985.79M** (~₹986M) | Consistent monthly run-rate between ₹38M–₹49M |
| **Total Net Profit** | **₹217.22M** (~₹217M) | Healthy overall profitability across categories |
| **Profit Margin** | **22.03%** | Calculated as `SUM(Profit) / SUM(Revenue)` |
| **Average Order Value (AOV)** | **₹17,923** | Driven largely by high-ticket electronics orders |

- **Category & Product Leaders:** **Electronics** dominates overall revenue—led by **Laptops** and **Smartphones**—followed by Clothing, Sports, and Home Decor.
- **Regional Performance:** **North (₹297M)** and **South (₹272M)** generate nearly 58% of total revenue, while **West (₹243M)** and **East (₹174M)** trail behind.
- **Payment & Order Fulfillment:** **UPI** is the most preferred payment mode by order volume (over 24,000 orders), followed by Credit Card, COD, and Debit Card. Order statuses (**Delivered**, **Returned**, **Cancelled**) are tracked across every payment method to spot friction points.

---

## Dataset Schema

<details>
<summary><strong>Click to expand the 13-column table structure (<code>ECOMMERCE_TRANSACTIONS</code>)</strong></summary>
<br>

| Column Name | Data Type | Description |
| :--- | :--- | :--- |
| `ORDER_ID` | `VARCHAR` | Unique transaction identifier (e.g., `ORD-100000`) |
| `ORDER_DATE` | `DATE` | Date the order was placed |
| `CUSTOMER_ID` | `VARCHAR` | Unique customer identifier (e.g., `CUST-9087`) |
| `PRODUCT_NAME` | `VARCHAR` | Specific item purchased (16 distinct SKUs) |
| `CATEGORY` | `VARCHAR` | Product category (`Electronics`, `Clothing`, `Sports`, `Home Decor`) |
| `REGION` | `VARCHAR` | Customer region (`North`, `South`, `East`, `West`) |
| `PAYMENT_MODE` | `VARCHAR` | Payment method (`UPI`, `Credit Card`, `Debit Card`, `COD`) |
| `ORDER_STATUS` | `VARCHAR` | Fulfillment status (`Delivered`, `Returned`, `Cancelled`) |
| `QUANTITY` | `INT` | Number of units ordered |
| `UNIT_PRICE` | `FLOAT` | Base unit price in INR (₹) |
| `DISCOUNT_PCT` | `FLOAT` | Applied discount percentage |
| `REVENUE` | `FLOAT` | Net order revenue after discount in INR (₹) |
| `PROFIT` | `FLOAT` | Net profit earned on the order in INR (₹) |

</details>

---

## Local Setup

Follow these steps to run the data generation and Snowflake ingestion pipeline on your local machine.

### 1. Prerequisites
- Python 3.10 or higher
- An active [Snowflake](https://signup.snowflake.com/) account (Standard or Trial)
- Tableau Public Desktop (optional, for editing the workbook locally)

### 2. Clone the Repository & Create a Virtual Environment
```bash
git clone [https://github.com/Satya12319/ecommerce-cloud-data-pipeline-automated.git](https://github.com/Satya12319/ecommerce-cloud-data-pipeline-automated.git)
cd ecommerce-cloud-data-pipeline-automated

# Create and activate virtual environment
python -m venv venv
# On Windows:
venv\Scripts\activate
# On macOS/Linux:
source venv/bin/activate
```

### 3. Install Dependencies
```bash
pip install -r requirements.txt
```

### 4. Configure Snowflake Environment Variables
Create a `.env` file in the root directory (this file is git-ignored to keep credentials safe) and add your Snowflake connection details:

```env
SNOWFLAKE_USER=your_snowflake_username
SNOWFLAKE_PASSWORD=your_snowflake_password
SNOWFLAKE_ACCOUNT=your_account_identifier
SNOWFLAKE_WAREHOUSE=COMPUTE_WH
SNOWFLAKE_DATABASE=ECOMMERCE_DB
SNOWFLAKE_SCHEMA=PUBLIC
```

### 5. Run the ETL Pipeline
Execute `load_data.py` to generate `Live_Sales.csv` and push all 55,000 records into Snowflake:

```bash
python load_data.py
```

---

## SQL Validation

<details>
<summary><strong>Click to view Snowflake verification queries & query output screenshot</strong></summary>
<br>

After ingestion, I ran the following SQL checks inside Snowflake Worksheet to verify row counts and reconcile dashboard KPIs against the raw warehouse table:

```sql
USE DATABASE ECOMMERCE_DB;
USE SCHEMA PUBLIC;

-- 1. Verify total ingested rows and core financial KPIs
SELECT 
    COUNT(DISTINCT ORDER_ID) AS total_orders,
    ROUND(SUM(REVENUE), 2) AS total_revenue,
    ROUND(SUM(PROFIT), 2) AS total_profit,
    ROUND(SUM(REVENUE) / COUNT(DISTINCT ORDER_ID), 2) AS avg_order_value,
    ROUND((SUM(PROFIT) / SUM(REVENUE)) * 100, 2) AS profit_margin_pct
FROM ECOMMERCE_TRANSACTIONS;

-- 2. Regional revenue & profit breakdown
SELECT 
    REGION,
    COUNT(ORDER_ID) AS orders,
    ROUND(SUM(REVENUE), 2) AS regional_revenue,
    ROUND(SUM(PROFIT), 2) AS regional_profit
FROM ECOMMERCE_TRANSACTIONS
GROUP BY REGION
ORDER BY regional_revenue DESC;
```

![Snowflake Query Verification](assets/snowflake_proof.png)

</details>

---

## Author

**Satya Prakash Singh**  
- **Tableau Public:** [View Portfolio](https://public.tableau.com/app/profile/satya.prakash.singh5812)  
- **LinkedIn:** [Connect on LinkedIn](https://www.linkedin.com/in/satya-prakash-singh-266961318/)  
- **GitHub:** [@Satya12319](https://github.com/Satya12319)
```
