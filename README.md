# Hi, I'm MD ADIL AHMAD 🚀
**Junior MIS Executive | Aspiring Data Analyst**  

Welcome to my GitHub repository! I am currently working as a Junior MIS Executive at *Dream Weavers Edutrack Ltd*, where I handle day-to-day data entry, tracking, and basic reporting workflows. 

To upgrade my skills and transition into a full-fledged Data Analyst role, I am currently pursuing a professional certification in Data Analytics from **PW Skills (Ranchi Centre)**.

---

## 💼 Current Work & Operations
* **Role:** Junior MIS Executive (Dream Weavers Edutrack Ltd).
* **Responsibilities:** Maintaining operational data sheets, checking data integrity, and assisting in daily Excel report updates.

---

## 🛠️ Technical Skills Covered So Far
* **Microsoft Excel:** Intermediate to Advanced functions, pivot tables, data cleaning, and conditional formatting.
* **MySQL:** Creating databases/tables, data filtering, and combining relational tables using `INNER`, `LEFT`, `RIGHT`, and `FULL JOINS`.
* **In-Progress Learning (PW Skills):** Power BI, Tableau, Python, and Analytical Aptitude.

---

## 📈 My Career Goal
* 🟩 Master Excel Reporting & Layouts
* 🟩 Master Core SQL Concepts & Joins
* 🟩 Learn Power BI & Dashboard Automation
* 🟩 Transition from a Junior MIS role to a Professional Data Analyst position

This repository tracks my journey, practice scripts, and projects as I grow from MIS operations into Data Analytics!

---
---

# 🚗 Featured Project: CarDekho Real Dataset Analysis (SQL)

This specific project focuses on converting transactional sales data into actionable business intelligence using structured database schemas and advanced SQL queries based on a real-world dataset comprising **15,411 rows** of historical car records.

### 📁 Repository Assets
* **`cardekho_analysis_project.sql`**: The production-ready SQL script containing full tables setup, indexing, and core analytical queries.
* **`cardekho_dataset (1).csv`**: The raw operational input file containing source vehicle records.

---

### 📊 Advanced SQL Use Cases Implemented

The primary goal of this script is to replace traditional desktop spreadsheet computation (like Excel Pivot Tables and VLOOKUP) with scalable database querying logic:

#### 1. Brand-Wise Sales Summary (Excel Pivot Table Replica)
* **Excel Equivalent:** Row Labels = `brand`, Values = `Count`, `Average Price`, `Max Price`, `Min Price`.
```sql
SELECT 
    brand,
    COUNT(*) AS Total_Cars_Available,
    AVG(selling_price) AS Average_Selling_Price,
    MAX(selling_price) AS Most_Expensive_Car,
    MIN(selling_price) AS Cheapest_Car
FROM car_records
GROUP BY brand
ORDER BY Total_Cars_Available DESC;
2. Premium Segment Filtering (HAVING Clause Metrics)
Filters specific automotive manufacturers where market data shows the average transaction price exceeds 10 Lakhs (1,000,000 INR).

SQL
SELECT 
    brand,
    COUNT(*) AS Number_of_Models,
    AVG(selling_price) AS Avg_Price
FROM car_records
GROUP BY brand
HAVING Avg_Price > 1000000
ORDER BY Avg_Price DESC;
3. Relational Joins & Master Mapping (Advanced VLOOKUP Replacement)
Excel Equivalent: =VLOOKUP(C2, 'Lookup Sheet'!A:B, 2, FALSE)

SQL
SELECT 
    c.car_name,
    c.brand,
    l.origin_country,
    c.selling_price,
    c.fuel_type
FROM car_records c
INNER JOIN brand_country_lookup l ON c.brand = l.brand
WHERE c.selling_price > 500000
LIMIT 100;
