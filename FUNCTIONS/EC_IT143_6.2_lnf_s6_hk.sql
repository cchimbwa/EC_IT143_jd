SELECT TOP 10
    ContactName,
    SUBSTRING(ContactName, CHARINDEX(' ', ContactName) + 1, LEN(ContactName)) AS LastName_AdHoc,
    dbo.udf_extract_last_name(ContactName) AS LastName_UDF
FROM dbo.t_w3_schools_customers;