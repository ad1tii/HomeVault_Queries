USE HomeVaultDB;
GO

-- Find assets purchased above the average price
SELECT a.asset_id, a.asset_name, p.purchase_amount
FROM assets a
JOIN purchases p ON a.asset_id = p.asset_id
WHERE p.purchase_amount > (
    SELECT AVG(purchase_amount)
    FROM purchases
);


-- Find assets with maintenance costs above average
SELECT asset_id, asset_name
FROM assets
WHERE asset_id IN (
    SELECT asset_id
    FROM maintenance
    WHERE cost > (
        SELECT AVG(cost)
        FROM maintenance
    )
);


-- Find users who own more than one asset
SELECT u.user_id, u.full_name
FROM users u
WHERE (
    SELECT COUNT(*)
    FROM assets a
    WHERE a.user_id = u.user_id
) > 1;
