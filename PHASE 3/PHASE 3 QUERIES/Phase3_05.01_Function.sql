USE HomeVaultDB;
GO

CREATE FUNCTION dbo.GetMaintenanceCost
(
    @asset_id VARCHAR(10)
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN (
        SELECT SUM(cost)
        FROM maintenance
        WHERE asset_id = @asset_id
    );
END;
GO

SELECT dbo.GetMaintenanceCost('A102') AS TotalCost;