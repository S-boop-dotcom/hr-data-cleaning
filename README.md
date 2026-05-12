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
The dataset contains HR-related employee records used for practicing data cleaning techniques.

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

## Project Structure

```text
hr-data-cleaning/
│
├── dataset/
│   ├── cleaned_hr_data.csv
│   └── raw_hr_data.csv
│
├── sql/
│   ├── hr_data.sql
│
└── README.md
```

---

## Files Included
- `raw_hr_data.csv` — Original dataset
- `cleaned_hr_data.csv` — Cleaned dataset
- `hr_data.sql` — SQL queries used for cleaning

---

## Skills Demonstrated
- SQL Data Cleaning
- Common Table Expressions (CTEs)
- Window Functions
- Data Validation
- Problem Solving

---

## Conclusion
This project demonstrates practical SQL data cleaning techniques used to prepare HR data for analysis. The cleaning process improved the overall quality and consistency of the dataset for future analytical tasks.
