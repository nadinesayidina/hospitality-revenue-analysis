# Hospitality Revenue Analytics | SQL & Power BI

> End-to-end Business Intelligence project that analyzes hotel revenue, occupancy, booking behavior, customer satisfaction, and financial performance using SQL and Power BI.

---

## Dashboard Preview

### Executive Overview

![Executive Overview](dashboard/executive-overview.png)

### Operational Analysis

![Operational Analysis](dashboard/operational-analysis.png)

### Revenue & Financial Performance

![Revenue & Financial Performance](dashboard/financial-performance.png)

---

## Project Overview

This project analyzes the business performance of a fictional hotel chain, **Nusantara Hotels**, using SQL and Power BI.

The objective is to transform raw booking data into actionable business insights by evaluating revenue, occupancy, booking behavior, customer satisfaction, and financial performance.

The project demonstrates an end-to-end Business Intelligence workflow, from database creation and data preparation to interactive dashboard development.

---

## Project Highlights

- Designed a star schema database for hospitality analytics.
- Built an end-to-end SQL workflow including database creation, table creation, data import, data cleaning, and business analysis.
- Developed multiple DAX measures for KPI calculation.
- Created a three-page interactive Power BI dashboard.
- Generated business insights from executive, operational, and financial perspectives.

---

## Business Questions

This project answers the following business questions:

- Which hotels generate the highest revenue?
- Which booking platforms contribute the most revenue?
- How has revenue changed over time?
- What is the occupancy rate across hotels and room classes?
- What are the cancellation and no-show rates?
- Which hotels achieve the highest customer ratings?

---

## Dataset

This project uses a **synthetic hospitality dataset** representing a fictional hotel company named **Nusantara Hotels**.

The dataset includes:

- 10,000 booking records
- 8,688 aggregated booking records

Detailed dataset documentation is available in:

📄 **data/DATASET.md**

---

## Data Model

The project follows a **Star Schema** consisting of two fact tables and four dimension tables.

### Fact Tables

- fact_bookings
- fact_aggregated_bookings

### Dimension Tables

- dim_date
- dim_hotels
- dim_rooms
- dim_booking_platforms

> *(Optional)* Add a screenshot of the Power BI Model View here.

---

## Tools & Technologies

| Tool | Purpose |
|------|---------|
| MySQL | Database Management |
| SQL | Data Cleaning & Business Analysis |
| Power BI | Dashboard Development |
| Power Query | Data Transformation |
| DAX | KPI Calculation |
| Git | Version Control |
| GitHub | Project Hosting |

---

## SQL Workflow

The SQL implementation consists of:

- Database creation
- Table creation
- Data import
- Data cleaning
- Business analysis
- Cleaned data export

SQL files included in this project:

```
01_create_database.sql
02_create_tables.sql
03_import_data.sql
04_data_cleaning.sql
05_sql_analysis.sql
06_export_cleaned_data.sql
```

---

## Dashboard Pages

### Executive Overview

Provides a high-level summary of business performance.

**KPIs**

- Total Revenue
- Net Revenue
- Total Bookings
- Occupancy Rate
- Average Daily Rate (ADR)
- Revenue per Available Room (RevPAR)
- Cancellation Rate

**Visualizations**

- Monthly Net Revenue Trend
- Net Revenue by City
- Occupancy Rate by Hotel

---

### Operational Analysis

Focuses on operational performance and customer behavior.

**KPIs**

- Checked Out Bookings
- Cancelled Bookings
- No Show Bookings
- Average Rating
- No Show Rate

**Visualizations**

- Booking Status Distribution
- Occupancy Rate by Room Class
- Average ADR by Room Class
- Average Rating by Hotel
- Weekly Occupancy Trend

---

### Revenue & Financial Performance

Focuses on financial performance and revenue drivers.

**KPIs**

- Total Revenue
- Net Revenue
- RevPAR
- Average Daily Rate (ADR)
- Total Commission

**Visualizations**

- Top 5 Hotels by Net Revenue
- Net Revenue by Booking Platform
- Net Revenue Contribution by City
- ADR vs RevPAR by Room Class
- Monthly Net Revenue Trend

---

## Key Business Insights

### Revenue

- Bali generated the highest net revenue contribution.
- The top-performing hotels contributed a significant share of total revenue.

### Operations

- Overall occupancy remained healthy throughout the analysis period.
- Cancellation and no-show rates remained relatively low.

### Customer Experience

- Average customer rating was close to four stars.
- Hotels with higher ratings generally maintained stronger occupancy.

### Financial Performance

- Premium room classes achieved the highest ADR.
- Online Travel Agencies generated the largest revenue contribution.

---

## Project Structure

```text
Hospitality Revenue Analysis/
│
├── dashboard/
│   ├── executive-overview.png
│   ├── financial-performance.png
│   ├── operational-analysis.png
│   └── Hospitality_Revenue_Analysis.pbix
│
├── data/
│   ├── DATASET.md
│   ├── data_dictionary.csv
│   ├── dim_booking_platforms.csv
│   ├── dim_date.csv
│   ├── dim_hotels.csv
│   ├── dim_hotels_fixed.csv
│   ├── dim_rooms.csv
│   ├── fact_aggregated_bookings.csv
│   └── fact_bookings.csv
│
├── docs/
│   └── Business_Insights_Summary.md
│
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_import_data.sql
│   ├── 04_data_cleaning.sql
│   ├── 05_sql_analysis.sql
│   └── 06_export_cleaned_data.sql
│
└── README.md
```

---

## Author

Nadine Sayidina Phrastiwi