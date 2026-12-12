USE HomeVaultDB;
CREATE TABLE rooms (
    room_id VARCHAR(10) PRIMARY KEY,
    user_id INT NOT NULL,
    room_name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    UNIQUE (user_id, room_name),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO rooms
(room_id, user_id, room_name, description)
VALUES
('R101', 1, 'Living Room', 'Main living area'),
('R102', 1, 'Kitchen', 'Main kitchen area'),
('R103', 2, 'Bedroom', 'Aditi bedroom'),
('R104', 3, 'Study Room', 'Work and study area'),
('R105', 5, 'Dining Room', 'Family dining area');

SELECT * FROM rooms;