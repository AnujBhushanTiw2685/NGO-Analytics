# NGO Fundraising & Donor Impact Analytics

## 📌 Project Overview
This project analyzes fundraising performance and donor behavior for a non-governmental organization (NGO).  
The objective is to help NGO leadership make **data-driven decisions** by understanding campaign performance, donation trends, and donor contribution patterns.

The project follows a **realistic end-to-end data analytics workflow**:

**Data Cleaning → Database Modeling → SQL Analysis → Power BI Dashboard**

---

## 🎯 Business Objectives
- Analyze total donations across different campaigns
- Identify high-impact and underperforming campaigns
- Track monthly donation trends
- Understand donor contribution by donor type
- Identify high-value donors for retention and engagement

---

## 🧱 Project Structure
```
ngo-analytics/
│
├── data/
│   ├── raw/                 # Original raw CSV files
│   └── cleaned/             # Cleaned and standardized datasets
│
├── python/
│   └── data_cleaning.ipynb  # Data cleaning and preprocessing
│
├── sql/
│   └── analysis_queries.sql # SQL queries for analysis
│
├── dashboard/
│   ├── NGO_Fundraising_Analytics_Dashboard.pbix
│   └── screenshots/         # Dashboard screenshots
│
└── README.md

```

## 🛠️ Tools & Technologies
- **Python (Pandas, NumPy)** – data cleaning and validation  
- **MySQL** – relational database design and storage  
- **SQL** – analytical queries and aggregations  
- **Power BI** – interactive dashboards and KPIs  

---

## 🔄 Data Pipeline

### 1. Data Collection
NGO-style datasets representing:
- Donors  
- Campaigns  
- Donations  
- Engagement activities  

### 2. Data Cleaning (Python)
- Removed duplicates and inconsistencies  
- Standardized date formats and categorical values  
- Ensured referential integrity between datasets  

### 3. Database Design (MySQL)
- Designed normalized tables with primary and foreign keys  
- Loaded cleaned CSV files using secure `LOAD DATA INFILE`  
- Enforced data integrity through relational constraints  

### 4. SQL Analysis
Performed SQL analysis to answer key business questions:
- Which campaigns generate the most donations?
- How do donations trend month-over-month?
- Which donor types contribute the most?
- Who are the highest-value donors?

### 5. Dashboarding (Power BI)
- Connected Power BI to MySQL using the MySQL ODBC connector  
- Built an interactive dashboard with KPIs, charts, and slicers  

---

## 📊 Dashboard Features

### KPIs
- Total Campaigns  
- Total Donors  
- Total Donations  
- Average Donation  

### Visualizations
- **Total Donations by Campaign** (Bar Chart)  
- **Monthly Donation Trend** (Line Chart)  
- **Donation Contribution by Donor Type** (Donut Chart)  
- **Top Donors by Total Contribution** (Table)  

### Interactivity
- Filter by Campaign  
- Filter by Donor Type  
- Filter by Month  

---

### Dashboard Preview

![NGO Analytics Dashboard](dashboard/Screenshot%202026-02-08%20141520.png)

## 📈 Key Insights
- A small number of campaigns generate the majority of donations  
- Corporate donors contribute a significantly higher share compared to individual donors  
- Donations show clear monthly patterns aligned with active campaign periods  
- Identifying high-value donors enables focused retention and engagement strategies  

## 🚀 Future Enhancements

- Automate data refresh and ingestion

- Add donor retention and lifetime value metrics

- Extend analysis with multi-year data

- Include campaign cost and ROI analysis

## 👤 Author

Anuj Bhushan Tiwari
Aspiring Data Analyst | Aspiring Data Engineer
