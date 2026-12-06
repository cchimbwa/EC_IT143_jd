WITH cte AS (
    SELECT
        ContactName,
        SUBSTRING(ContactName, CHARINDEX(' ', ContactName) + 1, LEN(ContactName)) AS AdHoc,
        dbo.udf_extract_last_name(ContactName) AS UDF_Result
    FROM dbo.t_w3_schools_customers
)
SELECT * FROM cte WHERE AdHoc <> UDF_Result;