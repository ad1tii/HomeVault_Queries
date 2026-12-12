CREATE TABLE purchases (
    purchase_id VARCHAR(10) PRIMARY KEY,
    asset_id VARCHAR(10) UNIQUE NOT NULL,
    vendor_id VARCHAR(10) NOT NULL,
    invoice_number VARCHAR(100) NOT NULL,
    purchase_date DATE NOT NULL,
    purchase_amount DECIMAL(10,2) CHECK (purchase_amount > 0),
    payment_method VARCHAR(50),
    UNIQUE (vendor_id, invoice_number),
    FOREIGN KEY (asset_id) REFERENCES assets(asset_id),
    FOREIGN KEY (vendor_id) REFERENCES vendors(vendor_id)
);

INSERT INTO purchases
(purchase_id, asset_id, vendor_id, invoice_number, purchase_date, purchase_amount, payment_method)
VALUES
('P101', 'A101', 'V101', 'INV-1001', '2025-01-10', 55000.00, 'Card'),
('P102', 'A102', 'V102', 'INV-1002', '2025-02-15', 65000.00, 'UPI'),
('P103', 'A103', 'V101', 'INV-1003', '2025-03-05', 12000.00, 'Card'),
('P104', 'A104', 'V105', 'INV-1004', '2025-03-20', 70000.00, 'Net Banking'),
('P105', 'A105', 'V103', 'INV-1005', '2025-04-12', 60000.00, 'UPI');

SELECT * FROM purchases;