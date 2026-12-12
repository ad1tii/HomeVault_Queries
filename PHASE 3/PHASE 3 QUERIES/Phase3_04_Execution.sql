
USE HomeVaultDB;
GO

-- Find vendors with higher purchase totals
SELECT
    vendor_id,
    SUM(purchase_amount) AS TotalPurchase
FROM purchases
WHERE purchase_amount > 10000
GROUP BY vendor_id
HAVING SUM(purchase_amount) > 50000
ORDER BY TotalPurchase DESC;
