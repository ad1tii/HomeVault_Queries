USE HomeVaultDB;
CREATE TABLE assets (
    asset_id VARCHAR(10) PRIMARY KEY,
    user_id INT NOT NULL,
    category_id VARCHAR(10) NOT NULL,
    room_id VARCHAR(10) NOT NULL,
    brand_id VARCHAR(10) NOT NULL,
    asset_name VARCHAR(100) NOT NULL,
    model_number VARCHAR(100),
    serial_number VARCHAR(100) UNIQUE,
    asset_status VARCHAR(50) NOT NULL,
    description VARCHAR(255),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id),
    FOREIGN KEY (brand_id) REFERENCES brands(brand_id)
);

INSERT INTO assets
(asset_id, user_id, category_id, room_id, brand_id, asset_name, model_number, serial_number, asset_status, description)
VALUES
('A101', 1, 'C101', 'R101', 'B101', 'Television', 'UA55', 'SN-TV-1001', 'Active', 'Smart television in living room'),
('A102', 1, 'C104', 'R102', 'B102', 'Refrigerator', 'GL-300', 'SN-REF-1002', 'Active', 'Double door refrigerator'),
('A103', 1, 'C103', 'R102', 'B104', 'Microwave Oven', 'MW-20', 'SN-MIC-1003', 'Active', 'Kitchen microwave oven'),
('A104', 2, 'C101', 'R103', 'B105', 'Laptop', 'Inspiron 15', 'SN-LAP-1004', 'Active', 'Personal laptop'),
('A105', 3, 'C101', 'R104', 'B103', 'Television', 'Bravia 55', 'SN-TV-1005', 'Active', 'Television in study room');

SELECT * FROM assets;