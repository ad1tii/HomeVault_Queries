CREATE TABLE brands (
    brand_id VARCHAR(10) PRIMARY KEY,
    brand_name VARCHAR(100) UNIQUE NOT NULL
);

INSERT INTO brands
(brand_id, brand_name)
VALUES
('B101', 'Samsung'),
('B102', 'LG'),
('B103', 'Sony'),
('B104', 'Whirlpool'),
('B105', 'Dell');

SELECT * FROM brands;