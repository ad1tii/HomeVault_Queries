USE HomeVaultDB;
GO

CREATE PROCEDURE GetMaintenance
    @asset_id VARCHAR(10)
AS
BEGIN
    SELECT maintenance_id, asset_id, service_date,
           maintenance_type, cost
    FROM maintenance
    WHERE asset_id = @asset_id;
END;
GO

EXEC GetMaintenance @asset_id = 'A102';