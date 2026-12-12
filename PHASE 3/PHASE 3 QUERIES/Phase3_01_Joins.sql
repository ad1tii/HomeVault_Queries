USE HomeVaultDB;
GO

-- 1. INNER JOIN - Assets with Categories
SELECT
    assets.asset_id,
    assets.asset_name,
    categories.category_name
FROM assets
INNER JOIN categories
    ON assets.category_id = categories.category_id;
GO

-- 2. INNER JOIN - Assets with Brands
SELECT
    assets.asset_id,
    assets.asset_name,
    brands.brand_name
FROM assets
INNER JOIN brands
    ON assets.brand_id = brands.brand_id;
GO

-- 3. INNER JOIN - Assets with Rooms
SELECT
    assets.asset_id,
    assets.asset_name,
    rooms.room_name
FROM assets
INNER JOIN rooms
    ON assets.room_id = rooms.room_id;
GO

-- 4. INNER JOIN - Purchases with Vendors
SELECT
    purchases.purchase_id,
    purchases.purchase_amount,
    vendors.vendor_name
FROM purchases
INNER JOIN vendors
    ON purchases.vendor_id = vendors.vendor_id;
GO

-- 5. LEFT JOIN - Users and Their Assets
-- Display all users, including users without assets
SELECT
    users.user_id,
    users.full_name,
    assets.asset_id,
    assets.asset_name
FROM users
LEFT JOIN assets
    ON users.user_id = assets.user_id;
GO
