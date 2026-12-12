CREATE TABLE maintenance (
    maintenance_id VARCHAR(10) PRIMARY KEY,
    asset_id VARCHAR(10) NOT NULL,
    service_date DATE,
    maintenance_type VARCHAR(100),
    issue_description VARCHAR(255),
    service_provider VARCHAR(100),
    cost DECIMAL(10,2) CHECK (cost >= 0),
    next_service_date DATE,
    remarks VARCHAR(255),
    FOREIGN KEY (asset_id) REFERENCES assets(asset_id)
);

INSERT INTO maintenance
(maintenance_id, asset_id, service_date, maintenance_type, issue_description, service_provider, cost, next_service_date, remarks)
VALUES
('M101', 'A101', '2026-01-10', 'Cleaning', 'Screen and external cleaning', 'Samsung Service Center', 500.00, '2026-07-10', 'Regular maintenance'),
('M102', 'A102', '2026-02-15', 'General Service', 'Cooling check and cleaning', 'LG Service Center', 1200.00, '2026-08-15', 'Regular service'),
('M103', 'A102', '2026-07-15', 'Cooling Check', 'Cooling performance inspection', 'LG Service Center', 800.00, '2027-01-15', 'Cooling system checked'),
('M104', 'A104', '2026-03-20', 'Software Service', 'System update and maintenance', 'Dell Service Center', 0.00, '2026-09-20', 'Software updated'),
('M105', 'A105', '2026-04-12', 'Display Check', 'Display and picture quality check', 'Sony Service Center', 1000.00, '2026-10-12', 'Display working properly');

SELECT * FROM maintenance;