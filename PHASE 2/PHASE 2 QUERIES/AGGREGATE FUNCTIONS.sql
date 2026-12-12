-- COUNT
SELECT COUNT(*) AS ActiveAssets
FROM assets
WHERE asset_status = 'Active';


-- SUM 
SELECT
    vendor_id,
    SUM(purchase_amount) AS TotalPurchase
FROM purchases
GROUP BY vendor_id;


-- AVG 
SELECT
    vendor_id,
    AVG(purchase_amount) AS AveragePurchase
FROM purchases
GROUP BY vendor_id;


-- MIN 
SELECT MIN(purchase_amount) AS MinimumPurchase
FROM purchases
WHERE purchase_amount > 10000;


-- MAX 
SELECT MAX(purchase_amount) AS MaximumPurchase
FROM purchases
WHERE payment_method = 'UPI';


--  GROUP BY + HAVING
SELECT
    vendor_id,
    SUM(purchase_amount) AS TotalPurchase
FROM purchases
GROUP BY vendor_id
HAVING SUM(purchase_amount) > 50000;
