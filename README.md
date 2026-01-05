# 📊 Credit Risk Analysis – End-to-End Data Analytics Project

An end-to-end **Credit Risk & Customer Default Analysis** project built using **Excel, Python, SQL, and Power BI**.  
This project focuses on understanding **loan default behavior, risk drivers, affordability stress, and customer segmentation**, demonstrating the **complete analytics lifecycle** from raw data to business-ready insights.

---

## 🔍 Project Objective

The primary objectives of this project are to:
- Analyze large-scale **loan application data** to identify **default patterns**
- Understand **key credit risk drivers** such as age, income, education, affordability, and repayment behavior
- Build **interactive dashboards** to support **data-driven lending and risk decisions**
- Simulate a **real-world banking analytics workflow**

---

## 🧱 Tech Stack Used

- **Excel** – Initial data exploration, validation, and sanity checks  
- **Python (Pandas, NumPy, Matplotlib, Seaborn)** – Data cleaning, feature engineering, exploratory data analysis (EDA), and visual insights  
- **SQL (MySQL)** – Relational data modeling, joins, and analytical querying  
- **Power BI** – Data modeling, DAX measures, interactive dashboards, and storytelling  

---

## 📂 Dataset Access & Size Note

Due to GitHub file size limitations, full raw and cleaned datasets are not uploaded to this repository.

### Full datasets:
- Available via Kaggle (view-only / download):
  🔗 **[Home Credit Default Risk Dataset](https://www.kaggle.com/datasets/megancrenshaw/home-credit-default-risk)**

This approach follows **industry best practices**, where large datasets are stored externally and analytics code is version-controlled.

---

## 📁 Dataset Overview

The project uses multiple interrelated datasets:

- **Applications** – Customer demographics, income, loan details, and default indicator  
- **Bureau** – External credit history and loan exposure  
- **Installments** – Repayment behavior and payment completion metrics  
- **Previous Applications** – Historical loan application behavior  

All datasets are linked using the unique customer identifier: `SK_ID_CURR`.

---

## 🧹 Data Cleaning, Feature Engineering & EDA (Python)

Python was used extensively for **data preparation and exploratory analysis**:

### Key steps:
- Removed irrelevant and high-missing-value columns
- Handled missing values using domain-aware strategies
- Converted negative day values into meaningful metrics such as:
  - **Age (Years)**
  - **Employment Duration**
- Engineered new analytical features:
  - **Age Groups**
  - **Loan vs Income (Affordability Indicator)**
  - **Income Buckets**
  - **Payment Completion Ratio**
- Exported cleaned and transformed datasets for SQL ingestion

### Exploratory Data Analysis & Visualizations:
- Default rate trends across **age groups**
- Default comparison by **loan affordability**
- Default behavior by **income type**
- **Correlation heatmap** of numerical risk drivers
- **Boxplots** comparing loan amounts for defaulters vs non-defaulters
- Non-linear default behavior across **income levels**

Python visualizations were created using **Matplotlib and Seaborn** to uncover risk patterns before dashboard development.

---

## 🗄️ SQL Data Modeling & Analysis

- Designed and created a **relational database** in MySQL
- Manually created tables for performance and clarity
- Loaded cleaned datasets using `LOAD DATA LOCAL INFILE`
- Developed **30+ SQL queries**, including:
  - Basic aggregations
  - Intermediate multi-table joins
  - Advanced analytical queries
- Focused on answering **business-relevant risk questions**, not just technical queries

---

## 📊 Power BI Data Modeling

- Built a **star-like data model** with:
  - Applications as the central fact table
  - Bureau, Installments, and Previous Applications as supporting tables
- Defined **one-to-many relationships**
- Created reusable **DAX measures**, including:
  - Total Applications
  - Total Defaulters
  - Default Rate %
  - Average Loan Amount
  - Payment Completion Ratio

---

## 📈 Dashboards Overview

### 🟦 Dashboard 1: Portfolio Overview
**Purpose:** High-level snapshot of the loan portfolio

Includes:
- KPI cards (Total Applications, Credit Amount, Default Rate)
- Application distribution by age, gender, education, and income
- Loan affordability overview
- Interactive slicers for portfolio filtering

---

### 🟧 Dashboard 2: Default Comparison
**Purpose:** Compare default risk across customer segments

Includes:
- Default rate trends across age groups
- Default comparison by income type and education
- Impact of loan affordability on default risk
- Segment-level analysis with dynamic slicers

---

### 🟥 Dashboard 3: Defaulter Behaviour & Risk Analysis
**Purpose:** Understand *why* customers default

Includes:
- Default risk trends across age groups
- Affordability-driven default behavior
- Gender-wise default risk by family status
- Default risk by contract type
- Asset-based risk filters (Owns Car, Owns House)

This dashboard emphasizes **behavioral and structural risk drivers**, not just default counts.

---

## 💡 Key Insights

- Younger borrowers exhibit **significantly higher default risk**, especially under affordability stress
- **Loan-to-income imbalance** is a strong predictor of default
- Stable income and higher education levels correlate with **lower default rates**
- Asset ownership (house/car) is associated with **reduced credit risk**
- Contract type influences default behavior patterns

---

## 🎯 Skills Demonstrated

- End-to-end data analytics workflow
- Data cleaning, feature engineering & EDA
- SQL joins and analytical querying
- Power BI data modeling & DAX
- Business-focused dashboard storytelling
- Credit risk analysis and interpretation

---

## 🚀 Use Cases

- Portfolio project for **Data Analyst, Business Analyst, and Risk Analyst roles**
- Interview discussion for:
  - SQL
  - Python EDA
  - Power BI dashboards
  - Financial & risk analytics
- Strong foundation for **machine learning-based credit scoring models**

---

## 👤 Author

**Mohd Faaiz**  
📧 Email: mohdfaaizbly@outlook.com  
🔗 LinkedIn: https://www.linkedin.com/in/mohd-faaiz-669730388/

---

⭐ *If you found this project useful, feel free to star the repository!*
