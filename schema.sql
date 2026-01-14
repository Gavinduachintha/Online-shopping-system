-- Online Shopping System Database Schema
-- Database: onlineShopping
-- This file should be run after creating the database: CREATE DATABASE onlineShopping;
--
-- SECURITY NOTE: This schema uses plain text passwords for simplicity.
-- For production use, implement password hashing (e.g., BCrypt, Argon2) before storing passwords.

-- Drop tables if they exist (for fresh setup)
DROP TABLE IF EXISTS order_details;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS users;

-- Create users table
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create products table
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    product_type VARCHAR(50) NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    price DECIMAL(10, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create orders table
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10, 2) DEFAULT 0.00,
    status VARCHAR(20) DEFAULT 'pending',
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- Create order_details table
CREATE TABLE order_details (
    order_detail_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10, 2) DEFAULT 0.00,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

-- Insert sample users
INSERT INTO users (username, password, email) VALUES
('admin', '1234', 'admin@shop.com'),
('user1', 'pass123', 'user1@shop.com'),
('testuser', 'test123', 'test@shop.com');

-- Insert sample products
INSERT INTO products (product_name, product_type, quantity, price) VALUES
('Rice', 'Grocery', 100, 5.99),
('Laptop', 'Electronic', 50, 999.99),
('Shirt', 'Clothes', 75, 29.99),
('Bread', 'Grocery', 200, 2.50),
('Smartphone', 'Electronic', 30, 699.99),
('Jeans', 'Clothes', 60, 49.99),
('Milk', 'Grocery', 150, 3.99),
('Tablet', 'Electronic', 25, 399.99),
('T-Shirt', 'Clothes', 100, 19.99),
('Eggs', 'Grocery', 300, 4.50);

-- Sample orders for testing (optional)
INSERT INTO orders (user_id, total_amount, status) VALUES
(1, 1035.97, 'completed'),
(2, 35.98, 'pending');

INSERT INTO order_details (order_id, product_id, quantity, price) VALUES
(1, 2, 1, 999.99),
(1, 3, 1, 29.99),
(1, 1, 1, 5.99),
(2, 3, 1, 29.99),
(2, 1, 1, 5.99);
