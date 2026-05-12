# HR Records Data Cleaning in SQL

## Project Overview
This project focuses on cleaning and preparing an HR records dataset using SQL in MySQL.

The dataset contained several data quality issues that needed to be addressed before meaningful analysis could be performed. The goal of this project was to improve data consistency, accuracy, and reliability for analytical purposes.

---

## Tools Used
- MySQL
- SQL
- GitHub

---

## Dataset Information
The dataset contains HR-related employee records used for practicing data cleaning and exploratory data analysis techniques.

---

## Data Cleaning Tasks Performed

### 1. Duplicate Removal
- Identified duplicate employee records
- Removed unnecessary duplicate rows using SQL window functions

### 2. Handling Missing Values
- Checked for null and blank values
- Standardized incomplete or inconsistent fields

### 3. Data Standardization
- Cleaned inconsistent text formatting
- Standardized categorical values
- Improved formatting consistency across columns

### 4. Data Validation
- Investigated unusual or invalid values
- Applied appropriate cleaning logic where necessary

---

## Exploratory Data Analysis (EDA)
Performed exploratory analysis to:
- Understand employee data distributions
- Identify missing value patterns
- Detect anomalies and inconsistencies
- Explore workforce-related trends

---

## Project Structure

```text
hr-data-cleaning-sql/
│
├── dataset/
│   ├── hr_records_raw.csv
│   └── hr_records_cleaned.csv
│
├── sql/
│   ├── data_cleaning.sql
│   └── exploratory_analysis.sql
│
├── screenshots/
│
└── README.md
```

---

## Files Included
- `hr_records_raw.csv` — Original dataset
- `hr_records_cleaned.csv` — Cleaned dataset
- `data_cleaning.sql` — SQL queries used for cleaning
- `exploratory_analysis.sql` — SQL queries used for analysis

---

## Skills Demonstrated
- SQL Data Cleaning
- Common Table Expressions (CTEs)
- Window Functions
- Data Validation
- Exploratory Data Analysis (EDA)
- Problem Solving

---

## Conclusion
This project demonstrates practical SQL data cleaning techniques used to prepare HR data for analysis. The cleaning process improved the overall quality and consistency of the dataset for future analytical tasks.
