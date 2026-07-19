# Dataset Information

## Overview

This project uses a **synthetic hospitality dataset** created specifically for SQL practice, Business Intelligence analysis, and Power BI dashboard development.

The dataset represents a fictional hotel company named **Nusantara Hotels** and does **not** contain any real customer or business information.

---

## Company

**Nusantara Hotels** *(Fictional Company)*

---

## Analysis Period

**1 January 2025 – 30 June 2025**

---

## Dataset Files

### Fact Tables

| File | Description |
|------|-------------|
| fact_bookings.csv | Individual booking transaction records |
| fact_aggregated_bookings.csv | Daily aggregated booking metrics |

### Dimension Tables

| File | Description |
|------|-------------|
| dim_date.csv | Date dimension |
| dim_hotels.csv | Hotel information |
| dim_hotels_fixed.csv | Cleaned hotel dimension used during data preparation |
| dim_rooms.csv | Room dimension |
| dim_booking_platforms.csv | Booking platform dimension |

### Additional File

| File | Description |
|------|-------------|
| data_dictionary.xlsx | Dataset column definitions and metadata |

---

## Dataset Size

| Dataset | Records |
|---------|--------:|
| Booking Records | 10,000 |
| Aggregated Booking Records | 8,688 |

---

## Data Model

The dataset follows a **Star Schema**.

### Fact Tables

- fact_bookings
- fact_aggregated_bookings

### Dimension Tables

- dim_date
- dim_hotels
- dim_rooms
- dim_booking_platforms

---

## Relationships

```
dim_date
    ├── fact_bookings
    └── fact_aggregated_bookings

dim_hotels
    ├── fact_bookings
    └── fact_aggregated_bookings

dim_rooms
    ├── fact_bookings
    └── fact_aggregated_bookings

dim_booking_platforms
    └── fact_bookings
```

---

## Notes

- This dataset was created exclusively for learning and portfolio purposes.
- All companies, hotels, customers, transactions, and financial information are fictional.
- Any resemblance to real companies or datasets is purely coincidental.

---

## Intended Use

This dataset is designed to demonstrate:

- SQL database design
- Data import and cleaning
- Exploratory Data Analysis (EDA)
- Business Intelligence reporting
- Power BI dashboard development
- DAX KPI calculation
- Hospitality business performance analysis