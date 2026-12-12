CREATE TABLE warranties (
    warranty_id VARCHAR(10) PRIMARY KEY,
    asset_id VARCHAR(10) NOT NULL,
    warranty_provider VARCHAR(100),
    start_date DATE,
    end_date DATE,
    warranty_status VARCHAR(50),
    terms VARCHAR(255),
    CHECK (end_date >= start_date),
    FOREIGN KEY (asset_id) REFERENCES assets(asset_id)
);

INSERT INTO warranties
(warranty_id, asset_id, warranty_provider, start_date, end_date, warranty_status, terms)
VALUES
('W101', 'A101', 'Samsung', '2025-01-10', '2027-01-09', 'Active', '2 year standard warranty'),
('W102', 'A102', 'LG', '2025-02-15', '2027-02-14', 'Active', '2 year standard warranty'),
('W103', 'A103', 'Whirlpool', '2025-03-05', '2026-03-04', 'Expired', '1 year standard warranty'),
('W104', 'A104', 'Dell', '2025-03-20', '2028-03-19', 'Active', '3 year standard warranty'),
('W105', 'A105', 'Sony', '2025-04-12', '2027-04-11', 'Active', '2 year standard warranty');

SELECT * FROM warranties;