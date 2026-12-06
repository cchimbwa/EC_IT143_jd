DROP FUNCTION IF EXISTS dbo.udf_extract_last_name;
GO
CREATE FUNCTION dbo.udf_extract_last_name (@ContactName NVARCHAR(100))
RETURNS NVARCHAR(100)
AS
BEGIN
    RETURN SUBSTRING(@ContactName, CHARINDEX(' ', @ContactName) + 1, LEN(@ContactName));
END;
GO