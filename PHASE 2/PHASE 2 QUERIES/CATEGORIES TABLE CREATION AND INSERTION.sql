CREATE TABLE categories (
    category_id VARCHAR(10) PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL,
    description VARCHAR(255)
);

INSERT INTO categories
(category_id, category_name, description)
VALUES
('C101', 'Electronics', 'Electronic household items'),
('C102', 'Furniture', 'Household furniture'),
('C103', 'Kitchen Appliances', 'Appliances used in the kitchen'),
('C104', 'Home Appliances', 'General household appliances'),
('C105', 'Entertainment', 'Entertainment and media items');

SELECT * FROM categories;