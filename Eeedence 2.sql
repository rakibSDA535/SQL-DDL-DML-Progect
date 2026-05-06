drop database InventoryDB
go
CREATE DATABASE InventoryDB
ON 
(
	NAME='InventoryDB_DATA_1'
	FILENAME=''
	SIZE=25MB
	MAXSIZE=100MB
	FILEGROWTH=5%
LOG ON
	NAME='InventoryDB_DATA_1'
	FILENAME=''
	SIZE=2MB
	MAXSIZE=50MB
	FILEGROWTH=1mb
)
GO
USE InventoryDB
GO

CREATE TABLE Colors
(
	ColorId INT IDENTITY PRIMARY KEY,
	ColorName NVARCHAR(30) NOT NULL
)
GO
CREATE TABLE ItemTypes
(
	ItemTypeId INT IDENTITY PRIMARY KEY,
	ItemTypeName NVARCHAR(30) NOT NULL
)
GO
CREATE TABLE ItemDetails
(
	ItemId INT IDENTITY PRIMARY KEY,
	ItemNo NVARCHAR(30) NOT NULL,
	ColorId INT REFERENCES Colors(ColorId),
	ItemTypeId INT REFERENCES ItemTypes(ItemTypeId)
)
GO
CREATE TABLE Lots
(
	LotId INT IDENTITY PRIMARY KEY,
	LotNo NVARCHAR(30) NOT NULL
)
GO
CREATE TABLE LotDetails
(
	Quantity INT NOT NULL,
	UnitPrice MONEY NOT NULL,
	Vat FLOAT NOT NULL,
	LotId INT REFERENCES Lots(LotId),
	ItemId INT REFERENCES ItemDetails(ItemId)
)
GO
--1B
--Insert all records into tables writing script.
INSERT INTO Colors
VALUES
('Red'),
('Blue')
GO
INSERT INTO ItemTypes
VALUES
('Camp shirt'),
('Dress shirt'),
('T-shirt'),
('Polo shirt')
GO
INSERT INTO ItemDetails
VALUES
('Item 1',1,1),
('Item 2',2,1),
('Item 3',1,2),
('Item 4',2,2),
('Item 5',1,3),
('Item 6',2,3),
('Item 7',1,4),
('Item 8',2,4)
GO
INSERT INTO Lots
VALUES
('Lot 1'),
('Lot 2')
GO
INSERT INTO LotDetails
VALUES
(6,1100,.15,1,1),
(6,1200,.15,1,2),
(6,1300,.15,1,3),
(6,1400,.15,1,4),
(6,1500,.15,1,5),
(6,1600,.15,1,6),
(6,1700,.15,1,7),
(6,1800,.15,1,8),
(12,1150,.15,2,1),
(12,1250,.15,2,2),
(12,1350,.15,2,3),
(12,1450,.15,2,4),
(12,1550,.15,2,5),
(12,1650,.15,2,6),
(12,1750,.15,2,7),
(12,1850,.15,2,8)
GO
SELECT * FROM Colors
SELECT * FROM ItemTypes
SELECT * FROM ItemDetails
SELECT * FROM Lots
SELECT * FROM LotDetails

---3nf
CREATE VIEW dbo.vw_ItemVatRedColor
WITH SCHEMABINDING, ENCRYPTION
AS
SELECT 
    ld.Quantity,
    ld.UnitPrice,
    ld.Vat,
    c.ColorName,
    it.ItemTypeName,
    id.ItemNo,
    l.LotNo
FROM dbo.LotDetails AS ld
JOIN dbo.ItemDetails AS id ON ld.ItemId = id.ItemId
JOIN dbo.Colors AS c ON id.ColorId = c.ColorId
JOIN dbo.ItemTypes AS it ON id.ItemTypeId = it.ItemTypeId
JOIN dbo.Lots AS l ON ld.LotId = l.LotId
WHERE c.ColorName = 'Red';
GO
SELECT * FROM dbo.vw_ItemVatRedColor;
--Question 3: Create Functions
--a. Scalar Value function

CREATE FUNCTION dbo.CalculateTotalWithVAT
(
    @UnitPrice DECIMAL(10,2),
    @Quantity INT,
    @VAT DECIMAL(5,2)
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @Total DECIMAL(12,2)
    SET @Total = (@UnitPrice * @Quantity) * (1 + @VAT/100)
    RETURN @Total
END;
GO
SELECT dbo.CalculateTotalWithVAT(100.00, 5, 15.00) AS TotalAmount;


--b. Simple table value function
CREATE FUNCTION dbo.GetItemsByColor
(
    @ColorName VARCHAR(50)
)
RETURNS TABLE
AS
RETURN
(
    SELECT id.ItemNo, it.ItemTypeName AS ItemName,  c.ColorName
    FROM dbo.ItemDetails id
    JOIN dbo.ItemTypes it ON id.ItemTypeID = it.ItemTypeID
    JOIN dbo.Colors c ON id.ColorID = c.ColorID
    WHERE c.ColorName = @ColorName
);
GO
SELECT * FROM dbo.GetItemsByColor('Red');
SELECT * FROM dbo.GetItemsByColor('Blue');


--c. Multi statement table value function
CREATE FUNCTION dbo.GetItemDetailsSummary()
RETURNS @Summary TABLE 
(
    LotNo NVARCHAR(30),
    ItemType NVARCHAR(30),
    Color NVARCHAR(30),
    TotalQuantity INT,
    TotalValue DECIMAL(12,2)
)
AS
BEGIN
    INSERT INTO @Summary
    SELECT 
        l.LotNo, 
        it.ItemTypeName, 
        c.ColorName, 
        SUM(ld.Quantity) AS TotalQuantity,
        SUM(ld.Quantity * ld.UnitPrice) AS TotalValue
    FROM dbo.Lots l
    JOIN dbo.LotDetails ld ON l.LotID = ld.LotID
    JOIN dbo.ItemDetails id ON ld.ItemId = id.ItemId
    JOIN dbo.ItemTypes it ON id.ItemTypeID = it.ItemTypeID
    JOIN dbo.Colors c ON id.ColorID = c.ColorID
    GROUP BY l.LotNo, it.ItemTypeName, c.ColorName;

    RETURN
END;
GO
SELECT * FROM dbo.GetItemDetailsSummary();


--4
CREATE TRIGGER tr_PreventSingleDelete 
ON LotDetails
INSTEAD OF DELETE
AS
BEGIN
    DECLARE @RowCount INT = (SELECT COUNT(*) FROM deleted);

    IF @RowCount = 1
    BEGIN
        RAISERROR('Deleting a single record is not allowed.', 16, 1);
        ROLLBACK TRANSACTION;
    END
    ELSE
    BEGIN
        DELETE FROM LotDetails 
        WHERE LotId = (SELECT LotId FROM deleted)
        AND ItemId IN (SELECT ItemId FROM deleted);
    END
END;
GO



