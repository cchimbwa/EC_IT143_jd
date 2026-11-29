*
***************************************
NAME:    Cecilia Chimbwa
PURPOSE: EC IT143 - W3.4 AdventureWorks Create Answers
MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/29/2026   CC            1. Built this script for EC IT143 W3.4 assignment

RUNTIME: 
0m 1s

NOTES: 
Translating 8 user questions into SQL statements using AdventureWorks2022.
***************************************
*/

USE AdventureWorks2022;
GO

-- Q1 (Marginal Complexity - Author: Cecilia Chimbwa)
-- Question: What is the total number of purchase orders placed with vendors?
SELECT 
    COUNT(PurchaseOrderID) AS TotalPurchaseOrders
FROM Purchasing.PurchaseOrderHeader;


-- Q2 (Marginal Complexity - Author: Julius Agyei)
-- Question: How many employees currently work in the Sales department?
SELECT 
    COUNT(edh.BusinessEntityID) AS CurrentSalesEmployees
FROM HumanResources.EmployeeDepartmentHistory AS edh
INNER JOIN HumanResources.Department AS d
    ON edh.DepartmentID = d.DepartmentID
WHERE d.Name = 'Sales'
    AND edh.EndDate IS NULL;


-- Q3 (Marginal Complexity - Author: David Eguabor)
-- Question: Which employees have the highest salaries in the company?
SELECT TOP 10
    p.FirstName,
    p.LastName,
    eph.Rate AS HourlyPayRate
FROM HumanResources.EmployeePayHistory AS eph
INNER JOIN Person.Person AS p
    ON eph.BusinessEntityID = p.BusinessEntityID
ORDER BY eph.Rate DESC;


-- Q4 (Marginal Complexity - Author: Adedeji Usman Azeez)
-- Question: Which employees were hired most recently?
SELECT TOP 10
    p.FirstName,
    p.LastName,
    e.JobTitle,
    e.HireDate
FROM HumanResources.Employee AS e
INNER JOIN Person.Person AS p
    ON e.BusinessEntityID = p.BusinessEntityID
ORDER BY e.HireDate DESC;


-- Q5 (Moderate Complexity - Author: Favourite Uchennaya Atuhu)
-- Question: Which sales territories generated the highest sales totals in 2013? Can we compare the order amounts with the names of the territories?
SELECT 
    st.Name AS TerritoryName,
    SUM(soh.TotalDue) AS TotalSales2013
FROM Sales.SalesOrderHeader AS soh
INNER JOIN Sales.SalesTerritory AS st
    ON soh.TerritoryID = st.TerritoryID
WHERE YEAR(soh.OrderDate) = 2013
GROUP BY st.Name
ORDER BY TotalSales2013 DESC;


-- Q6 (Moderate Complexity - Author: Austine Omoraka)
-- Question: I want to review our inventory. Please list the product name and its category name by joining the Product and ProductCategory tables.
SELECT 
    p.Name AS ProductName,
    pc.Name AS CategoryName
FROM Production.Product AS p
INNER JOIN Production.ProductSubcategory AS psc
    ON p.ProductSubcategoryID = psc.ProductSubcategoryID
INNER JOIN Production.ProductCategory AS pc
    ON psc.ProductCategoryID = pc.ProductCategoryID
ORDER BY pc.Name, p.Name;


-- Q7 (Metadata - Author: Paakow Shola)
-- Question: How many columns are defined in the Production.Product table? Use INFORMATION_SCHEMA.COLUMNS to list each.
SELECT 
    TABLE_SCHEMA,
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE,
    ORDINAL_POSITION
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'Production'
    AND TABLE_NAME = 'Product'
ORDER BY ORDINAL_POSITION;


-- Q8 (Metadata - Author: Cecilia Chimbwa)
-- Question: How many columns are defined in the Production.Product table? Use INFORMATION_SCHEMA.COLUMNS to list each.
SELECT 
    COUNT(COLUMN_NAME) AS TotalColumnsInProductTable
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'Production'
    AND TABLE_NAME = 'Product';