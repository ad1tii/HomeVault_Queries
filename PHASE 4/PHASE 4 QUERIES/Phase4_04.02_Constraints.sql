USE HomeVaultDB;
GO

-- Composite Unique Key Integrity

SELECT purchase_id, asset_id, vendor_id, invoice_number
FROM purchases
ORDER BY purchase_id;

-- Attempt to insert a duplicate vendor and invoice combination
INSERT INTO purchases
(purchase_id, asset_id, vendor_id, invoice_number,
 purchase_date, purchase_amount, payment_method)
VALUES
('P106', 'A106', 'V101', 'INV-1001',
 '2026-10-20', 1000, 'Cash');