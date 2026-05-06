----DATA FOR Farmers
INSERT INTO Farmers VALUES
( 'Abdul Karim', '01862438774', 'Dhaka'),
( 'Fatema Begum', '01763386666', 'Chattogram'),
( 'Jasim Uddin', '01538177737', 'Rajshahi'),
( 'Rahima Khatun', '01599350557', 'Khulna'),
( 'Mizanur Rahman', '01981299632', 'Sylhet'),
( 'Nasima Akter', '01835932219', 'Barisal'),
( 'Kamal Hossain', '01556038427', 'Rangpur'),
( 'Salma Sultana', '01823061758', 'Mymensingh'),
( 'Rafiq Islam', '01645102731', 'Cumilla'),
( 'Shirin Akter', '01556113441', 'Joshor');
----DATA FOR Farms
INSERT INTO Farms VALUES
( 1, 3.83, 'Rice', 'Dhaka'),
( 2, 1.01, 'Jute', 'Chattogram'),
( 3, 1.55, 'Wheat', 'Rajshahi'),
( 4, 4.34, 'Potato', 'Khulna'),
( 5, 3.50, 'Sugarcane', 'Sylhet'),
( 6, 4.93, 'Mustard', 'Barisal'),
( 7, 4.07, 'Maize', 'Rangpur'),
( 8, 2.45, 'Lentil', 'Mymensingh'),
( 9, 2.20, 'Onion', 'Cumilla'),
( 10, 1.24, 'Garlic', 'Jessore');

----DATA FOR Crops
INSERT INTO Crops VALUES
( 'Rice', 'Kharif', 150),
( 'Jute', 'Kharif', 120),
( 'Wheat', 'Rabi', 120),
( 'Potato', 'Rabi', 90),
( 'Sugarcane', 'Annual', 365),
( 'Mustard', 'Rabi', 100),
( 'Maize', 'Zaid', 90),
( 'Lentil', 'Rabi', 110),
( 'Onion', 'Zaid', 95),
( 'Garlic', 'Rabi', 120);

----DATA FOR CropPlans

INSERT INTO CropPlans VALUES
( 1, 1, '2024-11-01', '2025-03-05'),
( 2, 2, '2024-11-02', '2025-03-06'),
( 3, 3, '2024-11-03', '2025-03-07'),
( 4, 4, '2024-11-04', '2025-03-08'),
( 5, 5, '2024-11-05', '2025-03-09'),
( 6, 6, '2024-11-06', '2025-03-10'),
( 7, 7, '2024-11-07', '2025-03-11'),
( 8, 8, '2024-11-08', '2025-03-12'),
( 9, 9, '2024-11-09', '2025-03-13'),
( 10, 10, '2024-11-10', '2025-03-14');

----DATA FOR Inventory
INSERT INTO Inventory VALUES
( 1, 'Fertilizer', 41.42, 'kg'),
( 2, 'Seeds', 9.99, 'kg'),
( 3, 'Tractor', 86.14, 'kg'),
( 4, 'Pesticide', 20.17, 'kg'),
( 5, 'Sprayer', 52.18, 'kg'),
( 6, 'Plough', 23.51, 'kg'),
( 7, 'Irrigation Pipe', 95.18, 'kg'),
( 8, 'Hoe', 28.12, 'kg'),
( 9, 'Shovel', 51.33, 'kg'),
( 10, 'Sickle', 36.90, 'kg');

----DATA FOR  PesticideUsage
INSERT INTO PesticideUsage VALUES
( 1, 'Chlorpyrifos', 1.69, '2025-02-01'),
( 2, 'Diazinon', 0.67, '2025-02-02'),
( 3, 'Malathion', 1.18, '2025-02-03'),
( 4, 'Chlorpyrifos', 2.13, '2025-02-04'),
( 5, 'Permethrin', 0.61, '2025-02-05'),
( 6, 'Permethrin', 1.23, '2025-02-06'),
( 7, 'Diazinon', 2.27, '2025-02-07'),
( 8, 'Carbaryl', 0.73, '2025-02-08'),
( 9, 'Diazinon', 1.05, '2025-02-09'),
( 10, 'Carbaryl', 2.27, '2025-02-10');

----DATA FOR IrrigationRecords

INSERT INTO IrrigationRecords VALUES
( 1, '2025-03-01', 231.35),
( 2, '2025-03-02', 112.68),
( 3, '2025-03-03', 201.18),
( 4, '2025-03-04', 393.49),
( 5, '2025-03-05', 324.85),
( 6, '2025-03-06', 142.78),
( 7, '2025-03-07', 126.64),
( 8, '2025-03-08', 383.18),
( 9, '2025-03-09', 117.00),
( 10, '2025-03-10', 213.00);


----DATA FOR MarketPrices
INSERT INTO MarketPrices VALUES
( 1, '2025-03-01', 25.32),
( 2, '2025-03-02', 43.75),
( 3, '2025-03-03', 28.83),
( 4, '2025-03-04', 24.72),
( 5, '2025-03-05', 23.91),
( 6, '2025-03-06', 32.79),
( 7, '2025-03-07', 34.34),
( 8, '2025-03-08', 22.53),
( 9, '2025-03-09', 42.04),
( 10, '2025-03-10', 46.14);

----DATA FOR Sales

INSERT INTO Sales VALUES
( 1, 1, 144.08, '2025-04-01', 12358.01, 65.5),
( 2, 2, 194.15, '2025-04-02', 9065.55,  40.5),
( 3, 3, 155.05, '2025-04-03', 5516.43,  28.83),
( 4, 4, 283.35, '2025-04-04', 3720.21,  20.00),
( 5, 5, 171.20, '2025-04-05', 6050.21,  20.51),
( 6, 6, 378.88, '2025-04-06', 19956.93, 30.45),
( 7, 7, 425.34, '2025-04-07', 16671.24, 68.2),
( 8, 8, 80.41, '2025-04-08', 10970.12,  60.0),
( 9, 9, 394.50, '2025-04-09', 16691.01, 42.04),
( 10, 10, 80.96, '2025-04-10', 4240.61, 63.9);

----DATA FOR WeatherLogs
INSERT INTO WeatherLogs VALUES
( 'Dhaka', '2025-03-01', 28.73, 8.37),
( 'Chattogram', '2025-03-02', 25.90, 19.64),
( 'Rajshahi', '2025-03-03', 32.50, 0.29),
( 'Khulna', '2025-03-04', 28.91, 9.76),
( 'Sylhet', '2025-03-05', 31.30, 15.52),
( 'Barisal', '2025-03-06', 27.69, 16.32),
( 'Rangpur', '2025-03-07', 25.63, 3.34),
( 'Mymensingh', '2025-03-08', 33.10, 9.33),
( 'Cumilla', '2025-03-09', 26.67, 7.45),
( 'Jessore', '2025-03-10', 28.89, 1.50);

---DATA FOR PriceAlerts
INSERT INTO PriceAlerts (Sale_id, Farmer_id, Crop_id, Sale_price, Market_price, Message) VALUES
(1, 1, 1, 85.00, 100.00, 'Alert: Sale price for Rice is below market price.'),
(2, 2, 2, 70.00, 90.00, 'Alert: Sale price for Jute is lower than the market value.'),
(3, 3, 3, 40.00, 60.00, 'Alert: Wheat sold under market price.'),
(4, 4, 4, 18.00, 25.00, 'Alert: Potato sold at low price.'),
(5, 5, 5, 22.00, 30.00, 'Alert: Sugarcane sale price too low.'),
(6, 6, 6, 29.00, 35.00, 'Alert: Mustard price is under market value.'),
(7, 7, 7, 32.00, 45.00, 'Alert: Maize sold underpriced.'),
(8, 8, 8, 20.00, 28.00, 'Alert: Lentil sale lower than market rate.'),
(9, 9, 9, 35.00, 50.00, 'Alert: Onion sold at reduced price.'),
(10, 10, 10, 40.00, 55.00, 'Alert: Garlic sold below market rate.');

--UPDATE ( )
UPDATE CropPlans
SET COLUMN NAME=X
WHERE COLUMN NAMN =Y;
--DELETE
DELETE FROM CropPlans
WHERE NAME = XY

--=========================SQL SCHEMS UPGREATED=======================


--====================++++SELETC STETMENT++++==================
--(FARMERS--FARMS--CROPS--CROPS PLANS--INVENTORY--PESTICIDE USAGE 
--IRRIGATION RECORDS--- MARKET PRICES--SALES--WEATHER LOGS--PRICE ALERT LOGS)
SELECT * FROM  FARMERS
SELECT * FROM  FARMS
SELECT * FROM  CROPS
SELECT * FROM  CropPlans
SELECT * FROM  INVENTORY
SELECT * FROM  PESTICIDEUSAGE
SELECT * FROM  IRRIGATIONRECORDS
SELECT * FROM  MARKETPRICES
SELECT * FROM  SALES
SELECT * FROM  WEATHERLOGS
SELECT * FROM  PriceAlerts


-- Show crop plans for each farm
SELECT f.Farm_id, c.Crop_name, cp.Planting_date, cp.Harvest_date
FROM CropPlans cp
JOIN Crops c ON cp.crop_id = c.crop_id
JOIN Farms f ON cp.farm_id = f.farm_id;

-- Total sales per farmer
SELECT Farmer_id, SUM(price) AS total_earnings
FROM Sales
GROUP BY Farmer_id;
GO

--======================Farmer's profit and loss ======================
-- Find difference between market price and farmer’s sale price
--LOSS
SELECT 
    f.name AS farmer_name,
    c.crop_name,
    s.sale_date,
    s.price_per_kg AS farmer_price,
    m.price_per_kg AS market_price,
    (s.price_per_kg - m.price_per_kg) AS price_difference
FROM Sales s
JOIN Farmers f ON s.farmer_id = f.farmer_id
JOIN Crops c ON s.crop_id = c.crop_id
OUTER APPLY (
    SELECT TOP 1 price_per_kg
    FROM MarketPrices
    WHERE crop_id = s.crop_id AND date <= s.sale_date
    ORDER BY date DESC
) m
WHERE s.price_per_kg < m.price_per_kg;
GO
--PROFIT
SELECT 
    f.name AS farmer_name,
    c.crop_name,
    s.sale_date,
    s.price_per_kg AS farmer_price,
    m.price_per_kg AS market_price,
    (s.price_per_kg - m.price_per_kg) AS price_difference
FROM Sales s
JOIN Farmers f ON s.farmer_id = f.farmer_id
JOIN Crops c ON s.crop_id = c.crop_id
OUTER APPLY (
    SELECT TOP 1 price_per_kg
    FROM MarketPrices
    WHERE crop_id = s.crop_id AND date <= s.sale_date
    ORDER BY date DESC
) m
WHERE s.price_per_kg > m.price_per_kg
go
--profit loss
SELECT 
    f.Name AS  farmer_name,
    c.Crop_name AS crop_name,
    s.Sale_date AS Sale_date,
    s.Price_per_kg AS Sale_price,
    profit_loss.Price_per_kg AS bazar_price,
    (s.Price_per_kg - profit_loss.Price_per_kg) AS Price_difference
FROM Sales s
JOIN Farmers f ON s.Farmer_id = f.Farmer_id
JOIN Crops c ON s.Crop_id = c.Crop_id
OUTER APPLY 
(
    SELECT TOP 1 Price_per_kg
    FROM MarketPrices
    WHERE Crop_id = s.Crop_id AND Date <= s.Sale_date
    ORDER BY Date DESC
) profit_loss
go

---==========================================join====================================
/*
ineer join
full outer join
left join 
right join
*/
--===================================INNER JOIN=======================================
SELECT 
    f.name AS farmer_name,
    c.crop_name,
    s.quantity,
    s.sale_date
FROM Sales s
INNER JOIN Farmers f ON s.farmer_id = f.farmer_id
INNER JOIN Crops c ON s.crop_id = c.crop_id;
GO
--==================================FULL OURTER JOIN==================================
SELECT 
    f.name AS farmer_name,
    s.sale_id,
    s.sale_date
FROM Sales s
FULL OUTER JOIN Farmers f ON s.farmer_id = f.farmer_id;
GO
--===================================LEFT JOIN==========================================
SELECT 
    s.sale_id,
    f.name AS farmer_name,
    c.crop_name,
    s.sale_date
FROM Sales s
LEFT JOIN Farmers f ON s.farmer_id = f.farmer_id
LEFT JOIN Crops c ON s.crop_id = c.crop_id;
GO
--====================================RIGHT JOIN========================================
SELECT 
    f.name AS farmer_name,
    s.sale_id,
    s.sale_date
FROM Sales s
RIGHT JOIN Farmers f ON s.farmer_id = f.farmer_id;
GO


--===========================================MERGE==========================================
MERGE Sales AS target
USING Sales AS source
ON target.sale_id = source.sale_id
WHEN MATCHED THEN 
    UPDATE SET 
        target.quantity = source.quantity,
        target.price_per_kg = source.price_per_kg,
        target.sale_date = source.sale_date;
GO

--===============================================Aggregate Function==========================================

--===============================================SUM=========================================================
SELECT 
    farmer_id,
    SUM(quantity) AS total_quantity_sold
FROM Sales
GROUP BY farmer_id;
GO
--===============================================AVERAGE=========================================================
SELECT 
    crop_id,
    AVG(price_per_kg) AS average_price
FROM Sales
GROUP BY crop_id;
GO
--===============================================MAXIMUM=========================================================
SELECT 
    crop_id,
    MAX(price_per_kg) AS highest_price
FROM Sales
GROUP BY crop_id;
GO
--===============================================MINIMUM=========================================================
SELECT 
    crop_id,
    MIN(price_per_kg) AS lowest_price
FROM Sales
GROUP BY crop_id;
GO
--===============================================COUNT=========================================================
SELECT 
    farmer_id,
    COUNT(*) AS total_sales
FROM Sales
GROUP BY farmer_id;
GO



--======================================================CTE======================================================
WITH PriceComparison AS (
    SELECT 
        s.sale_id,
        f.name AS farmer_name,
        c.crop_name,
        s.price_per_kg AS sale_price,
        m.price_per_kg AS market_price,
        (s.price_per_kg - m.price_per_kg) AS price_difference
    FROM Sales s
    JOIN Farmers f ON s.farmer_id = f.farmer_id
    JOIN Crops c ON s.crop_id = c.crop_id
    JOIN MarketPrices m ON s.crop_id = m.crop_id AND s.sale_date = m.date
)
SELECT * 
FROM PriceComparison
WHERE price_difference > 0;  -- profit only
--===============================================Recursive CTE===================================================
WITH NumberCTE (agriculture_data_no) 
AS 
(
    SELECT 1
    UNION ALL
    SELECT agriculture_data_no + 1
    FROM NumberCTE
    WHERE agriculture_data_no < 10
)
SELECT * FROM NumberCTE;


--================================================case function====================================================
SELECT 
    crop_name,
    season,
    Growth_duration,
    CASE 
        WHEN Growth_duration <= 100 THEN 'Short Duration'
        WHEN Growth_duration BETWEEN 101 AND 180 THEN 'Medium Duration'
        ELSE 'Long Duration'
    END AS crop_type
FROM Crops;

/*
====================================================================================================================
														END PROJECT
====================================================================================================================
*/




