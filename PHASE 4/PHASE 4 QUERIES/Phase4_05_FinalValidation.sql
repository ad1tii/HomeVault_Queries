USE HomeVaultDB;
GO

-- 1. Validate Assets and Users
SELECT
    a.asset_id,
    a.asset_name,
    u.full_name
FROM assets a
JOIN users u
ON a.user_id = u.user_id;

-- 2. Validate Purchases and Vendors
SELECT
    p.purchase_id,
    p.invoice_number,
    v.vendor_name,
    p.purchase_amount
FROM purchases p
JOIN vendors v
ON p.vendor_id = v.vendor_id;

-- 3. Validate Final Asset Records
SELECT *
FROM assets
ORDER BY asset_id;

-- 4. Validate Final Purchase Records
SELECT *
FROM purchases
ORDER BY purchase_id;

-- 5. Validate Final Maintenance Records
SELECT *
FROM maintenance
ORDER BY maintenance_id;