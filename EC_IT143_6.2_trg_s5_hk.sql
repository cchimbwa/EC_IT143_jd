DROP TRIGGER IF EXISTS dbo.trg_t_w3_schools_customers_AfterUpdate;
GO
CREATE TRIGGER dbo.trg_t_w3_schools_customers_AfterUpdate
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE t
    SET LastModifiedDate = GETDATE()
    FROM dbo.t_w3_schools_customers t
    INNER JOIN inserted i ON t.CustomerID = i.CustomerID;
END;
GO