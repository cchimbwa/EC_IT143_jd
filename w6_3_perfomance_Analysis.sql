-- W6.3 SQL Server Performance Analysis

-- Query 1: Search unindexed City column in Person.Address
SELECT AddressID, AddressLine1, City, PostalCode
FROM Person.Address
WHERE City = 'Bothell';

-- Missing Index created for Query 1
CREATE NONCLUSTERED INDEX IX_Address_City
ON Person.Address (City)
INCLUDE (AddressLine1, PostalCode);

-- Query 2: Search unindexed Color column in Production.Product
SELECT ProductID, Name, ProductNumber, Color, ListPrice
FROM Production.Product
WHERE Color = 'Silver';

-- Missing Index created for Query 2
CREATE NONCLUSTERED INDEX IX_Product_Color
ON Production.Product (Color)
INCLUDE (Name, ProductNumber, ListPrice