SELECT TOP 10
    ContactName,
    LEFT(ContactName, CHARINDEX(' ', ContactName) - 1) AS FirstName_AdHoc
FROM dbo.t_w3_schools_customers;