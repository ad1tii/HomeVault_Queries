USE HomeVaultDB;
GO

BEGIN TRANSACTION;

UPDATE assets
SET asset_status = 'Under Maintenance'
WHERE asset_id = 'A101';

SAVE TRANSACTION AssetSavepoint;

UPDATE assets
SET asset_status = 'Not Active'
WHERE asset_id = 'A101';

ROLLBACK TRANSACTION AssetSavepoint;

SELECT asset_id, asset_name, asset_status
FROM assets
WHERE asset_id = 'A101';

ROLLBACK TRANSACTION;