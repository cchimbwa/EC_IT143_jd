DROP FUNCTION IF EXISTS dbo.udf_extract_first_name;
GO
CREATE FUNCTION dbo.udf_extract_first_name (@ContactName NVARCHAR(100))
RETURNS NVARCHAR(100)
AS
BEGIN
    RETURN LEFT(@ContactName, CHARINDEX(' ', @ContactName) - 1);
END;
GO