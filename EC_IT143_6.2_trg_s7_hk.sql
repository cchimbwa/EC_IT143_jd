UPDATE dbo.t_w3_schools_customers
SET ContactName = 'Maria Anders'
WHERE CustomerID = 1;

SELECT TOP 1 CustomerID, ContactName, LastModifiedDate
FROM dbo.t_w3_schools_customers
WHERE CustomerID = 1;