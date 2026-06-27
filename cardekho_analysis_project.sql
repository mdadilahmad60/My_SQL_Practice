-- =====================================================================
-- PROJECT: CARDEKHO REAL DATASET ANALYSIS & METRICS
-- AUTHOR: MD ADIL AHMAD (Junior MIS Executive | Aspiring Data Analyst)
-- DATASET SIZE: 15,411 Rows (Columns: brand, model, selling_price, fuel_type, etc.)
-- =====================================================================

-- 1. DATABASE SETUP
CREATE DATABASE cardekho_analytics;
USE cardekho_analytics;

-- 2. SCHEMA DESIGN FOR CARDEKHO DATASET
CREATE TABLE car_records (
    id INT AUTO_INCREMENT PRIMARY KEY,
    car_name VARCHAR(100),
    brand VARCHAR(50),
    model VARCHAR(50),
    vehicle_age INT,
    km_driven INT,
    seller_type VARCHAR(30),
    fuel_type VARCHAR(20),
    transmission_type VARCHAR(20),
    mileage DECIMAL(5,2),
    engine INT,
    max_power DECIMAL(6,2),
    seats INT,
    selling_price INT
);

-- Note: Real data from 'cardekho_dataset (1).csv' is imported into this table.

-- =====================================================================
--             ADVANCED ANALYTICAL QUERIES (EXCEL PIVOT EQUIVALENTS)
-- =====================================================================

-- Q1. BRAND WISE SALES SUMMARY (Excel Replica: Pivot Table Row=Brand, Values=Average Price, Max Price, Count)
SELECT 
    brand,
    COUNT(*) AS Total_Cars_Available,
    AVG(selling_price) AS Average_Selling_Price,
    MAX(selling_price) AS Most_Expensive_Car,
    MIN(selling_price) AS Cheapest_Car
FROM car_records
GROUP BY brand
ORDER BY Total_Cars_Available DESC;


-- Q2. FILTERING AND HAVING CLAUSE: Find premium brands where average car price is more than 10 Lakhs (1,000,000 INR)
SELECT 
    brand,
    COUNT(*) AS Number_of_Models,
    AVG(selling_price) AS Avg_Price
FROM car_records
GROUP BY brand
HAVING Avg_Price > 1000000
ORDER BY Avg_Price DESC;


-- Q3. FUEL TYPE & TRANSMISSION ANALYSIS (2-Variable Pivot Table Mock)
SELECT 
    fuel_type,
    transmission_type,
    COUNT(*) AS Total_Count,
    AVG(mileage) AS Avg_Mileage_Km_per_L
FROM car_records
WHERE vehicle_age <= 5 -- Filtering young/recent cars
GROUP BY fuel_type, transmission_type
ORDER BY Total_Count DESC;


-- Q4. SELF REPLICATING JOINS: Mapping cars with historical model standards (VLOOKUP Replacement via Relational Logic)
-- Creating a dummy lookup master table inside SQL to demonstrate relational joining power
CREATE TABLE brand_country_lookup (
    brand VARCHAR(50) PRIMARY KEY,
    origin_country VARCHAR(50)
);

INSERT INTO brand_country_lookup (brand, origin_country) VALUES
('Maruti', 'India/Japan'),
('Hyundai', 'South Korea'),
('Tata', 'India'),
('Mahindra', 'India'),
('Honda', 'Japan'),
('Toyota', 'Japan');

-- Performing INNER JOIN to bring Origin Country into the transactional data (Exactly like VLOOKUP in Excel)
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
