USE HomeVaultDB;
GO

BEGIN TRANSACTION;

SELECT asset_id, asset_name, asset_status
FROM assets
WHERE asset_id = 'A101';

COMMIT TRANSACTION;

BEGIN TRANSACTION;

SELECT asset_id, asset_name, asset_status
FROM assets
WHERE asset_id = 'A101';

COMMIT TRANSACTION;