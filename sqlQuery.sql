CREATE DATABASE ecommerce;

USE ecommerce;

-- Create customers table
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,  
    name VARCHAR(100) NOT NULL,         
    email VARCHAR(100) UNIQUE NOT NULL, 
    address VARCHAR(200)                        
);

-- Create products table
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,  
    name VARCHAR(100) NOT NULL,        
    price DECIMAL(10,2) NOT NULL,      
    description VARCHAR(200)                       
);

-- Create orders table
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,  
    customer_id INT,                   
    order_date DATE,                   
    total_amount DECIMAL(10,2),        
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- Insert customers
INSERT INTO customers (name, email, address) VALUES
('John Doe', 'john@example.com', 'Chennai'),
('Jane Smith', 'jane@example.com', 'Mumbai'),
('Rahul Kumar', 'rahul@example.com', 'Delhi');

-- Insert products
INSERT INTO products (name, price, description) VALUES
('Product A', 50.00, 'High quality product A'),
('Product B', 30.00, 'Durable product B'),
('Product C', 40.00, 'Affordable product C'),
('Product D', 80.00, 'Premium product D');

-- Insert orders
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2026-02-09', 120.00),
(2, '2026-01-30', 200.00),
(1, '2026-01-10', 75.00),
(3, '2026-02-14', 180.00);





