USE HomeVaultDB;
GO

-- 1. Primary Key Integrity
-- Duplicate asset_id should be rejected
INSERT INTO assets
(asset_id, user_id, category_id, room_id, brand_id, asset_name, asset_status)
VALUES
('A101', 1, 'C101', 'R101', 'B101', 'Test Asset', 'Active');


-- 2. Foreign Key Integrity
-- Non-existing user_id should be rejected
INSERT INTO assets
(asset_id, user_id, category_id, room_id, brand_id, asset_name, asset_status)
VALUES
('A106', 999, 'C101', 'R101', 'B101', 'Test Asset', 'Active');



