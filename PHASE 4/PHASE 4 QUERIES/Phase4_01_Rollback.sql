USE HomeVaultDB;
GO

BEGIN TRANSACTION;

UPDATE assets
SET asset_status = 'Under Maintenance'
WHERE asset_id = 'A101';

SELECT asset_id, asset_name, asset_status
FROM assets
WHERE asset_id = 'A101';

ROLLBACK TRANSACTION;

SELECT asset_id, asset_name, asset_status
FROM assets
WHERE asset_id = 'A101';