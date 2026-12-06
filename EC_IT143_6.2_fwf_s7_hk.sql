WITH cte AS (
    SELECT
        ContactName,
        LEFT(ContactName, CHARINDEX(' ', ContactName) - 1) AS AdHoc,
        dbo.udf_extract_first_name(ContactName) AS UDF_Result
    FROM dbo.t_w3_schools_customers
)
SELECT * FROM cte WHERE AdHoc <> UDF_Result;