SELECT TOP 10
    ContactName,
    LEFT(ContactName, CHARINDEX(' ', ContactName) - 1) AS FirstName_AdHoc,
    dbo.udf_extract_first_name(ContactName) AS FirstName_UDF
FROM dbo.t_w3_schools_customers;