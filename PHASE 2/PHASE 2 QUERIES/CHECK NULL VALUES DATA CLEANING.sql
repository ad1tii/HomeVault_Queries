USE HomeVaultDB;

SELECT *
FROM vendors
WHERE email IS NULL;

SELECT *
FROM assets
WHERE asset_name IS NULL;