--SELECT 
SELECT * FROM assets;

--WHERE
SELECT asset_name, asset_status
FROM assets
WHERE asset_status = 'Active';

--ORDER BY
SELECT asset_name, asset_status
FROM assets
ORDER BY asset_name ASC;
