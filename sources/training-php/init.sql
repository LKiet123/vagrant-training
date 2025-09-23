-- Create users table for the PHP training application
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    fullname VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL,
    type VARCHAR(50) DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insert sample users for testing
INSERT INTO users (name, fullname, email, password, type) VALUES
('admin', 'Administrator', 'admin@example.com', MD5('admin123'), 'admin'),
('user1', 'User One', 'user1@example.com', MD5('user123'), 'user'),
('user2', 'User Two', 'user2@example.com', MD5('user123'), 'user')
ON DUPLICATE KEY UPDATE
    name = VALUES(name),
    fullname = VALUES(fullname),
    email = VALUES(email),
    password = VALUES(password),
    type = VALUES(type);
