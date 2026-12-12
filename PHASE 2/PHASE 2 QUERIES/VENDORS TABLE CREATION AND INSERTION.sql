CREATE TABLE vendors (
    vendor_id VARCHAR(10) PRIMARY KEY,
    vendor_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(255)
);

INSERT INTO vendors
(vendor_id, vendor_name, phone, email, address)
VALUES
('V101', 'Croma', '9876500011', 'croma@gmail.com', 'Bengaluru'),
('V102', 'Reliance Digital', '9876500012', 'reliance@gmail.com', 'Mysuru'),
('V103', 'Amazon', '9876500013', 'amazon@gmail.com', 'Bengaluru'),
('V104', 'Flipkart', '9876500014', 'flipkart@gmail.com', 'Chennai'),
('V105', 'Vijay Sales', '9876500015', 'vijaysales@gmail.com', 'Mumbai');

SELECT * FROM vendors;