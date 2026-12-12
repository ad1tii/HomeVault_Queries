USE HomeVaultDB;

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    phone VARCHAR(15),
    role VARCHAR(20) CHECK (role IN ('Admin', 'User')),
    created_at DATETIME DEFAULT GETDATE()
);

INSERT INTO users
(user_id, full_name, email, password_hash, phone, role)
VALUES
(1, 'Ravi Menon', 'ravi@example.com', 'hash_user1_dummy', '9000000001', 'Admin'),
(2, 'Aditi Menon', 'aditi@example.com', 'hash_user2_dummy', '9000000002', 'User'),
(3, 'Ria Sharma', 'ria@example.com', 'hash_user3_dummy', '9000000003', 'Admin'),
(4, 'Rahul Singh', 'rahul@example.com', 'hash_user4_dummy', '9000000004', 'User'),
(5, 'Aidan Rodrigues', 'aidan@example.com', 'hash_user5_dummy', '9000000005', 'User');

SELECT * FROM users;