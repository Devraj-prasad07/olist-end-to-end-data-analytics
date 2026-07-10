<div align="center">

# 🛒 Olist E-Commerce Analytics

### Python ETL → PostgreSQL Star Schema → Power BI DirectQuery Dashboard

_Turning 100K+ raw Brazilian e-commerce transactions into a decision-ready revenue intelligence dashboard._

![Python](https://img.shields.io/badge/Python-3.10-3776AB?logo=python&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Star_Schema-4169E1?logo=postgresql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-DirectQuery-F2C811?logo=powerbi&logoColor=black)
![SQL](https://img.shields.io/badge/SQL-Analytics-blue)
![License](https://img.shields.io/badge/License-MIT-lightgrey)

[Business Problem](#-business-problem) · [Architecture](#️-architecture) · [Data Model](#️-data-model) · [Dashboard](#-dashboard-preview) · [Findings](#-key-business-findings) · [Run Locally](#-run-this-project-locally)

</div>

---

## 🎯 Business Problem

Olist's operational database can log a transaction — it can't tell a decision-maker where to act. This project closes that gap by answering the questions a Brazilian e-commerce leadership team actually asks:

- Which states generate the highest revenue, and where should logistics investment concentrate?
- Which product categories and sellers drive the most sales?
- Which payment methods dominate, and does that affect checkout strategy?
- How does revenue trend month-over-month and year-over-year?
- Is delivery time within an acceptable customer-experience threshold?

The deliverable: raw operational CSVs transformed into a governed analytical model, surfaced through a live, filterable Power BI dashboard — not a static report.

---

## 🏗️ Architecture

```text
                 Raw CSV Files
                       │
                       ▼
            Python ETL Pipeline
        (Extract • Transform • Load)
                       │
                       ▼
              PostgreSQL Database
              (Star Schema Model)
                       │
                       ▼
           Power BI (DirectQuery)
                       │
                       ▼
       Interactive Business Dashboard
```

**Architecture decisions worth noting:**

- **DirectQuery over Import mode** — the dashboard stays live against PostgreSQL rather than working off a static extract, mirroring how BI tools connect to a production warehouse.
- **Star Schema over a flat table** — normalized fact/dimension design keeps DAX calculations accurate and the model scalable as new data lands.
- **Dedicated Calendar dimension** — built specifically to support DAX time-intelligence functions (YoY, Running Totals) instead of relying on Power BI's auto date/time.

---

## 🛠️ Tech Stack

| Layer           | Technologies                            |
| --------------- | --------------------------------------- |
| Programming     | Python                                  |
| Data Processing | Pandas, NumPy                           |
| Database        | PostgreSQL                              |
| Connectivity    | SQLAlchemy, Psycopg2                    |
| Query Language  | SQL                                     |
| Data Modeling   | Star Schema                             |
| BI & Reporting  | Power BI, DAX, Power Query, DirectQuery |
| Version Control | Git & GitHub                            |

---

## 🗄️ Data Model

**Fact table**

- `order_items` — one row per item per order (the grain of the model)

**Dimension tables**

- `customers` · `orders` · `products` · `sellers` · `payments` · `calendar`

The dedicated **Calendar** dimension enables time-intelligence calculations such as MoM%, YoY analysis, and Running Totals — these don't work reliably off a raw date column.

---

## 📝 Sample SQL Analysis

```sql
SELECT
    c.customer_state,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY total_revenue DESC
LIMIT 10;
```

Additional SQL analysis in the [`sql/`](sql/) directory covers:

| Query                       | Business Question Answered                                 |
| --------------------------- | ---------------------------------------------------------- |
| Monthly Revenue Trend       | Is revenue growing, flat, or declining?                    |
| Revenue by Product Category | Where should inventory/marketing focus go?                 |
| Top Sellers by Revenue      | Who are the highest-value marketplace partners?            |
| Revenue by Payment Type     | Which payment rails need the most reliability investment?  |
| Average Delivery Time       | Are we meeting customer-experience expectations?           |
| Customer Order Analysis     | What does repeat vs. one-time purchase behavior look like? |

---

## ⚙️ ETL Workflow

| Stage         | What Happens                                                                              |
| ------------- | ----------------------------------------------------------------------------------------- |
| **Extract**   | Load raw CSVs, validate source files, verify row counts against expected totals           |
| **Transform** | Handle missing values, remove inconsistencies, standardize data types, engineer join keys |
| **Load**      | Create PostgreSQL tables, bulk-load transformed data, validate successful inserts         |

```bash
python etl/main.py
```

---

## 📊 Dashboard Preview

<div align="center">

### Executive Dashboard

![Executive Dashboard](olist-ecommerce-sales-dashboard\Screenshots\Olist_Ecommerce_Executive_Dashboard.jpg)

**Features:** Total Revenue · Total Orders · Average Order Value · Total Customers · Revenue Trend · Revenue by State · Revenue by Product Category · Revenue by Payment Type · Key Business Insights

### Sales Analysis

![Sales Analysis](olist-ecommerce-sales-dashboard\Screenshots\Olist_Ecommerce_Sales_Dashboard.jpg)

**Features:** Monthly Revenue Trend · Revenue Contribution by State · Revenue Contribution by Customer City · Orders by Day of Week · Top Product Categories · Top Sellers · Sales KPIs

</div>

---

## 📈 Key Business Findings

| Finding                                              | Business Implication                                                             |
| ---------------------------------------------------- | -------------------------------------------------------------------------------- |
| São Paulo generates the highest revenue of any state | Highest-performing region — prioritize logistics and fulfillment investment here |
| Credit Card is the dominant payment method           | Checkout reliability for card payments directly protects revenue                 |
| Beauty & Health is the top-performing category       | Strong candidate for inventory prioritization and promotional spend              |
| November records the highest revenue                 | Seasonal demand peak — plan inventory and staffing ahead of it                   |
| Average delivery time stays under 17 days            | Stable delivery baseline to track as a customer-experience SLA                   |

---

## 📂 Project Structure

```text
olist-end-to-end-data-analytics/
│
├── data/
│   └── raw/
│
├── dashboard/
│   ├── Olist_Ecommerce_Sales_Dashboard.pbix
│   ├── Olist_Ecommerce_Sales_Dashboard.pdf
│   └── screenshots/
│       ├── dashboard-preview.png
│       ├── executive-dashboard.png
│       └── sales-analysis.png
│
├── etl/
├── logs/
├── sql/
├── utils/
│
├── requirements.txt
├── README.md
├── LICENSE
└── .gitignore
```

---

## 🚀 Run This Project Locally

```bash
git clone https://github.com/Devraj-prasad07/olist-end-to-end-data-analytics.git
cd olist-end-to-end-data-analytics
pip install -r requirements.txt
python etl/main.py
```

Then open the Power BI dashboard and point the DirectQuery connection to your local PostgreSQL instance.

---

## 🎯 Skills Demonstrated

**Data Engineering** — ETL Development · Data Cleaning · Data Validation · Data Transformation
**Database** — SQL · PostgreSQL · Star Schema Design
**Business Intelligence** — Power BI · DAX · Power Query · DirectQuery
**Analytics** — KPI Reporting · Time Intelligence · Business Intelligence · Data Visualization

---

## 📥 Dataset

[Olist Brazilian E-Commerce Public Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) — anonymized, real commercial data covering 100K+ orders across the Brazilian marketplace, 2016–2018.

---

## 👨‍💻 Author

**Devraj Prasad**
Aspiring Data Analyst — Python · SQL · PostgreSQL · Power BI

[Portfolio](https://devraj-portfolio-nine.vercel.app) · [GitHub](https://github.com/Devraj-prasad07) · [LinkedIn](https://www.linkedin.com/in/devraj-prasad-14909b123/)

---

<div align="center">

⭐ If you found this project useful, consider giving it a star.

</div>
