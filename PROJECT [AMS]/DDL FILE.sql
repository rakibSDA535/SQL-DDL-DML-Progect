/*
							Project Name		: Agricultire Manegment System(AMS)
							Project Authority	: MD.RAKIBUT ISLAM							
							Trainee ID			: 1288535
							Batch				: CS/USSL-A/65/01
							E-mail				: skrakibislam53@gmail.com
------------------------------------------------------------------------------------------------------------------------------
SEQUENCE OF DDL:
				>STEP 1:Check Database Existence & Create Database with Attributes [AMS].
				>STEP 2:Created Some TABLE OF [AMS].
				>STEP 3:Drop table,Alter table, [AMS].
				>STEP 4:CREATE INDEX WITH Test the index with a query[AMS].
				>STEP 5:CREATE SEQUENCE TO DEFFERENT FERMER HAVE DEFFERENT ID[AMS].
				>STEP 6:CREATE VIEW:1 TO SEE VIRTUAL TABLE OF CROPS ID AND PRICE[AMS].
						       VIEW:2 TO PROFIT AND LOSS FOR alternative as view.
				>STEP 7:CREATE TRIGGER:1 TO ALERT_MASSAFE FOR OVER PRICE[AMS].
							   TRIGGER:2 TO Update the Inventory table after a sale[AMS].
				>STEP 8:CREATE STORED PROCEDURE TO FIND Price difference AND Update Inventory[AMS].
				>STEP 9: CREATE JOIN QUERY TO Farmer's profit and loss[AMS].
				>STEP 10:VARIABLE with local variable and global bariable[AMS].
				>STEP 11:CREATE FUNCTION FOR PARTICULER FARMERS AND THEIR CROPS.
				>STEP 12:JOIN QUERY IN DML.
						>INNER JOIN
						>OUTER JOIN
						>LEFT JOIN
						>FULL OUTER JOIN
				>STEP 13:MERGE TABLE IN DML.
				>STEP 14:Aggregate Function in DML
						>1.SUM
						>2. AVG
						>3. MAX
						>4. MIN 
						> 5. COUNT
				>STEP 15:CTE TO KNOW Farmers have cultivated at prices higher than the limit.
						AND Recursive CTE IN DML.
				>STEP 16:CASE FUNCTION TO KNOW Long Duration,Medium Duration,Short Duration
================================================================================================================================
*/
											--STEP=1:Check Database Existence & Create Database with Attributes 
--==============================================================================================================================
USE master
GO

IF DB_ID('AMS') IS NOT NULL
DROP DATABASE AMS
GO

CREATE DATABASE AMS
ON
(
	name = 'AMS_data',
	filename = 'C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\GMS_data.mdf',
	size = 20MB,
	maxsize = 500MB,
	filegrowth = 10%
)
LOG ON
(
	name = 'AMS_log',
	filename = 'C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\GMS_log.ldf',
	size = 5MB,
	maxsize = 150MB,
	filegrowth = 2MB
)
GO
USE AMS
GO
/*
-------------------------------OFLINE TO ONLE CHECK-------------------------------------------
OFLINE:ALTER DATABASE AMS SET OFLINE WITH ROLLBACK IMMIDIATE
ONLINE:ALTER DATABASE AMS SET ONLINE

SELECT FILE_ID ,NAME,PHYSICAL_NAME,STATE_DESC
FROM AMS.SYS.DATABASE_FILES
*/
--============================================================================================================================
														--sTEP=2:CREATE TABLE (MORE THEN 10) 
--==============================================================WITH SCHEMA DESIGN============================================
--(FARMERS--FARMS--CROPS--CROPS PLANS--INVENTORY--PESTICIDE USAGE 
--IRRIGATION RECORDS--- MARKET PRICES--SALES--WEATHER LOGS--PRICE ALERT LOGS)





--FARMERS--
CREATE TABLE  Farmers
(
	Farmer_id INT IDENTITY(1,1) PRIMARY KEY,
	Name VARCHAR (100),
	Contact NCHAR(20),
	Location NVARCHAR(100)
);
-- FARMS--
CREATE TABLE Farms 
(
    Farm_id INT IDENTITY(1,1) PRIMARY KEY,
    Farmer_id INT,
    Size DECIMAL(10,2),
    Crop_type VARCHAR(50),
    Location VARCHAR(100),
    FOREIGN KEY (Farmer_id) REFERENCES Farmers(Farmer_id)
	ON DELETE CASCADE
	ON UPDATE CASCADE
);

-- CROPS--
CREATE TABLE Crops 
(
    Crop_id  INT IDENTITY(1,1) PRIMARY KEY,
    Crop_name VARCHAR(50),
    Season VARCHAR(50),
    Growth_duration INT
);

-- CROP PLANS--
CREATE TABLE CropPlans 
(
    Plan_id INT IDENTITY(1,1) PRIMARY KEY,
    Farm_id INT,
    Crop_id INT,
    Planting_date DATE NOT NULL,
    Harvest_date DATE NOT NULL,
    FOREIGN KEY (Farm_id) REFERENCES Farms(Farm_id),
    FOREIGN KEY (Crop_id) REFERENCES Crops(Crop_id)
);

-- INVENTORY--
CREATE TABLE Inventory 
(
    Item_id INT IDENTITY(1,1) PRIMARY KEY,
    Farmer_id INT,
    Item_name VARCHAR(50),
    Quantity DECIMAL(10,2),
    Unit VARCHAR(20),
    FOREIGN KEY (Farmer_id) REFERENCES Farmers(Farmer_id)
);

-- PESTICIDE USAGE--
CREATE TABLE PesticideUsage 
(
    Usage_id INT IDENTITY(1,1) PRIMARY KEY,
    Farm_id INT,
    Pesticide_name VARCHAR(50),
    Quantity DECIMAL(10,2),
    Date_applied DATE,
    FOREIGN KEY (Farm_id) REFERENCES Farms(Farm_id)
);

-- IRRIGATION RECORDS--
CREATE TABLE IrrigationRecords 
(
    Record_id INT IDENTITY(1,1) PRIMARY KEY,
    Farm_id INT,
    Date DATE,
    Water_used_liters DECIMAL(10,2),
    FOREIGN KEY (Farm_id) REFERENCES Farms(Farm_id)
);

-- MARKET PRICES--
CREATE TABLE MarketPrices 
(
    Price_id INT IDENTITY(1,1) PRIMARY KEY,
    Crop_id INT,
    Date DATE,
    Price_per_kg DECIMAL(10,2),
    FOREIGN KEY (Crop_id) REFERENCES Crops(Crop_id)
	ON DELETE CASCADE
	ON UPDATE CASCADE
);
-- SALES--
CREATE TABLE Sales 
(
    Sale_id INT IDENTITY(1,1) PRIMARY KEY,
    Farmer_id INT,
    Crop_id INT,
    Quantity DECIMAL(10,2),
    Sale_date DATE NOT NULL,
    Price DECIMAL(10,2),
	Price_per_kg DECIMAL(10,2)NOT NULL CHECK (Price_per_kg>=0),
    FOREIGN KEY (Farmer_id) REFERENCES Farmers(Farmer_id),
    FOREIGN KEY (Crop_id) REFERENCES Crops(Crop_id)

);

-- WEATHER LOGS--
CREATE TABLE  WeatherLogs 

(
    Log_id INT IDENTITY(1,1) PRIMARY KEY,--('auto_increment' key to add primary key )
    Location VARCHAR(100),
    Date DATE,
    Temperature DECIMAL(5,2) NOT NULL,
    Rainfall_mm DECIMAL(5,2) NOT NULL
);
--========================================================================================================================
										            --STEP=3:TO DROP AND UPDATE 
--========================================================================================================================
-- DROP TABLE        --DELETE (TABLE ER DATA SORABE)---DROP(PURO TABLE AND COLUMN SORABE)--TRUNCATE(TABIL ER FULL DATA SORABE)
DROP TABLE  FARMERS
DROP TABLE  FARMS
DROP TABLE  CROPS
DROP TABLE  CropPlans
DROP TABLE  INVENTORY
DROP TABLE  PESTICIDEUSAGE
DROP TABLE  IRRIGATIONRECORDS
DROP TABLE  MARKETPRICES
DROP TABLE  SALES
DROP TABLE  WEATHERLOGS
DROP TABLE  PriceAlerts


--=======================================================ALTER ============================================================
--(New column add)
ALTER TABLE Sales ADD price_per_kg DECIMAL(10,2);
ALTER TABLE Farmers ADD [COLUMN NAME DATATYPE]

--DROP(to delete column)
ALTER TABLE CropPlans
DROP COLUMN Season;
--(to delete primary key)
ALTER TABLE CropPlans
DROP  primary key;

--RENAME(to change old column name )
ALTER TABLE CropPlans
RENAME COLUMN old_name to new_name;

--(CHANGE DATA TYPE)
ALTER TABLE CropPlans
ALTER COLUMN Farm_id VARCHAR(20);

EXEC sp_rename 'table_name.old_name',  'new_name', 'COLUMN';

--MODIFY(to change data type)
ALTER TABLE table_name
MODIFY COLUMN column_name datatype;

 
--(seles table er kathamo check)
EXEC sp_help Sales;
EXEC sp_help IrrigationRecords 
EXEC sp_help PesticideUsage 
EXEC sp_help CropPlans 
EXEC sp_help Inventory 



--============================================================INDEX======================================================
CREATE INDEX FarmerIndex
ON Farmers (farmer_id,location);
SELECT farmer_id,location FROM Farmers;
DROP INDEX Farmers.FarmerIndex
--Test the index with a query
SET STATISTICS IO ON;
SELECT farmer_id, location
FROM Farmers
WHERE farmer_id = 1 AND location = 'Dhaka';
SET STATISTICS IO OFF;


--==========================================================SEQUENCE====================================================
CREATE SEQUENCE TEST_SEQUENCE_FERMERID
AS INT
START WITH 100 
INCREMENT BY 10
MINVALUE 0
MAXVALUE 1000
CYCLE CACHE 20;
SELECT CURRENT_VALUE  FROM SYS.sequences --(PRESENT FERMER NUMBER)
SELECT NEXT VALUE  FOR TEST_SEQUENCE_FERMERID
DROP  SEQUENCE TEST_SEQUENCE_FERMERID


--============================================================VIEW:1===============================================================
CREATE VIEW PRICE_VIEW
AS
SELECT TOP 5 Price_per_kg,Crop_id 
FROM MarketPrices
WHERE Price_per_kg>20;
SELECT * FROM PRICE_VIEW;
DROP VIEW PRICE_VIEW;


--CATALOGS VIEW(check the table schema)
SELECT SYS.tables.name AS TABLENAME, SYS.schemas.name AS SCHEMANAME
FROM SYS.tables inner join SYS.schemas
ON SYS.tables.schema_id=SYS.schemas.schema_id;


--============================================VIEW=2:PROFIT AND LOSS FOR alternative as view========================================
DROP VIEW vw_FarmerSalesWithMarketComparison
CREATE VIEW vw_FarmerSalesWithMarketComparison AS
SELECT 
    f.Name AS farmer_name,
    c.Crop_name AS crop_name,
    s.Sale_date AS sale_date,
    s.Price_per_kg AS sale_price,
    profit_loss.Price_per_kg AS bazar_price,
    (s.Price_per_kg - profit_loss.Price_per_kg) AS price_difference
FROM Sales s
JOIN Farmers f ON s.Farmer_id = f.Farmer_id
JOIN Crops c ON s.Crop_id = c.Crop_id
OUTER APPLY (
    SELECT TOP 1 Price_per_kg
    FROM MarketPrices
    WHERE Crop_id = s.Crop_id AND Date <= s.Sale_date
    ORDER BY Date DESC
) profit_loss;

SELECT * FROM vw_FarmerSalesWithMarketComparison;




/*
create table for alert by trigger

*/


--PRICE ALERT LOGS--
CREATE TABLE PriceAlerts 
(
    Alert_id INT IDENTITY(1,1) PRIMARY KEY,
    Sale_id INT,
    Farmer_id INT,
    Crop_id INT,
    Sale_price DECIMAL(10,2),
    Market_price DECIMAL(10,2),
    Alert_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    Message TEXT
);

--=====================================================TRIGGER:1=================================================================
CREATE TRIGGER check_sale_price
ON Sales
AFTER INSERT
AS
BEGIN
    DECLARE @sale_id INT, @farmer_id INT, @crop_id INT;
    DECLARE @sale_date DATE, @price_per_kg DECIMAL(10,2);
    DECLARE @market_price DECIMAL(10,2);

    -- only one row is inserted at a time
    SELECT 
        @sale_id = sale_id,
        @farmer_id = farmer_id,
        @crop_id = crop_id,
        @sale_date = sale_date,
        @price_per_kg = price_per_kg
    FROM INSERTED;

    -- Get market price
    SELECT TOP 1 @market_price = price_per_kg
    FROM MarketPrices
    WHERE crop_id = @crop_id AND date = @sale_date;

    -- Check price and insert alert if needed
    IF @price_per_kg < @market_price
    BEGIN
        INSERT INTO PriceAlerts(sale_id, farmer_id, crop_id, sale_price, market_price, message)
        VALUES (
            @sale_id, @farmer_id, @crop_id, @price_per_kg, @market_price,
            'The farmer sold below the market price: ' + CAST(@price_per_kg AS VARCHAR) + ' < ' + CAST(@market_price AS VARCHAR)
        );
    END
END;


INSERT INTO Sales (Farmer_id, Crop_id, Quantity, Sale_date, Price, Price_per_kg)
VALUES (1, 1, 100, '2025-05-07', 8500.00, 85.00); -- Assuming market price is higher than 85.00
SELECT * FROM PriceAlerts;
INSERT INTO MarketPrices (Crop_id, Date, Price_per_kg)
VALUES (1, '2025-05-07', 100.00); -- Market price is 100
---------------------trigger end------------------

--=============================================================TRIGGER:2===========================================================
CREATE TRIGGER update_inventory_after_sale
ON Sales
AFTER INSERT
AS
BEGIN
    -- Update the Inventory table after a sale
    UPDATE i
    SET i.quantity = i.quantity - ins.quantity
    FROM Inventory i
    JOIN INSERTED ins ON i.farmer_id = ins.farmer_id
    JOIN Crops c ON c.crop_id = ins.crop_id
    WHERE i.item_name = c.crop_name;
END;



INSERT INTO Inventory (farmer_id, item_name, quantity, unit)
VALUES (1, 'Rice', 100, 'kg');
SELECT * FROM Inventory WHERE farmer_id = 1 AND item_name = 'Rice';


------------END TRIGGER----------------


--=====================================================STORED PROCEDURE==============================================
CREATE PROCEDURE InsertSaleAndUpdateInventory
    @FarmerID INT,
    @CropID INT,
    @Quantity DECIMAL(10,2),
    @SaleDate DATE,
    @PricePerKg DECIMAL(10,2),
    @PriceDifference DECIMAL(10,2) OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    -- 1. Get crop name
    DECLARE @CropName VARCHAR(100);
    SELECT @CropName = crop_name FROM Crops WHERE crop_id = @CropID;

    -- 2. Get latest market price
    DECLARE @MarketPrice DECIMAL(10,2);
    SELECT TOP 1 @MarketPrice = price_per_kg 
    FROM MarketPrices 
    WHERE crop_id = @CropID AND date <= @SaleDate
    ORDER BY date DESC;

    -- 3. Calculate price difference
    SET @PriceDifference = @PricePerKg - ISNULL(@MarketPrice, 0);

    -- 4. Insert into Sales
    INSERT INTO Sales (farmer_id, crop_id, quantity, sale_date, price_per_kg)
    VALUES (@FarmerID, @CropID, @Quantity, @SaleDate,  @PricePerKg);

    -- 5. Update Inventory
    UPDATE Inventory
    SET quantity = quantity - @Quantity
    WHERE farmer_id = @FarmerID AND item_name = @CropName;

    -- 6. Optionally Delete old sales (example: older than 1 year)
    DELETE FROM Sales 
    WHERE sale_date < DATEADD(YEAR, -1, GETDATE()) AND farmer_id = @FarmerID;

END;


-- Declare the output variable
DECLARE @Diff DECIMAL(10,2);

-- Execute the procedure
EXEC InsertSaleAndUpdateInventory 
    @FarmerID = 1,
    @CropID = 1,
    @Quantity = 10,
    @SaleDate = '2025-05-07',
    @PricePerKg = 90.00,
    @PriceDifference = @Diff OUTPUT;

-- Show the output value
SELECT 'Price Difference:' AS Label, @Diff AS Value;


--========================================================VARIABLE===================================================
DECLARE @FarmerID INT = 1;
DECLARE @StartDate DATE = '2025-01-01';
DECLARE @EndDate DATE = '2025-12-31';

SELECT 
    f.name AS farmer_name,
    c.crop_name,
    s.sale_date,
    s.price_per_kg AS farmer_price,
    mp.price_per_kg AS market_price,
    (s.price_per_kg - mp.price_per_kg) AS price_difference
FROM Sales s
JOIN Farmers f ON s.farmer_id = f.farmer_id
JOIN Crops c ON s.crop_id = c.crop_id
OUTER APPLY (
    SELECT TOP 1 price_per_kg
    FROM MarketPrices
    WHERE crop_id = s.crop_id AND date <= s.sale_date
    ORDER BY date DESC
) mp
WHERE s.farmer_id = @FarmerID
  AND s.sale_date BETWEEN @StartDate AND @EndDate;

--=====================================================local Variable====================================================
 DECLARE @FarmerID INT = 1;
SELECT * FROM Farmers WHERE farmer_id = @FarmerID;
--=====================================================Global Variable===================================================
SELECT @@IDENTITY AS SQL_IDENTITY;
SELECT @@ROWCOUNT AS RowsAffected;


--======================================================FUNCTION=========================================================
DROP FUNCTION dbo.fn_GetPriceDifference
CREATE FUNCTION dbo.fn_GetPriceDifference
(
    @FarmerID INT,
    @CropID INT,
    @SaleDate DATE
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @SalePrice DECIMAL(10,2);
    DECLARE @MarketPrice DECIMAL(10,2);
    DECLARE @PriceDifference DECIMAL(10,2);

    -- LAST SALE PRICE
    SELECT TOP 1 @SalePrice = price_per_kg
    FROM Sales
    WHERE farmer_id = @FarmerID AND crop_id = @CropID AND sale_date = @SaleDate;

    -- MARCKET PRICE
    SELECT TOP 1 @MarketPrice = price_per_kg
    FROM MarketPrices
    WHERE crop_id = @CropID AND date = @SaleDate;

    -- COUNT PROFIT/LOSS
    SET @PriceDifference = ISNULL(@SalePrice, 0) - ISNULL(@MarketPrice, 0);

    RETURN @PriceDifference;
END;
--RESULT OF FUNCTION
SELECT 
    f.name AS farmer_name,
    c.crop_name,
    s.sale_date,
    dbo.fn_GetPriceDifference(f.farmer_id, c.crop_id, s.sale_date) AS price_difference
FROM Sales s
JOIN Farmers f ON s.farmer_id = f.farmer_id
JOIN Crops c ON s.crop_id = c.crop_id;



/*
========================================================================================================
													END PROJECT
========================================================================================================
*/