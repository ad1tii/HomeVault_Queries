USE HomeVaultDB;
GO

CREATE VIEW AssetDetails AS
SELECT
    a.asset_id,
    a.asset_name,
    c.category_name,
    b.brand_name,
    a.asset_status
FROM assets a
JOIN categories c
    ON a.category_id = c.category_id
JOIN brands b
    ON a.brand_id = b.brand_id;
GO

SELECT * FROM AssetDetails;
