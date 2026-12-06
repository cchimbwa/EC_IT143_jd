SELECT TOP 10
    ContactName,
    SUBSTRING(ContactName, CHARINDEX(' ', ContactName) + 1, LEN(ContactName)) AS LastName_AdHoc
FROM dbo.t_w3_schools_customers;