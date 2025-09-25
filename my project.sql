use django23;

CREATE DATABASE restaurant_db;
USE restaurant_db;


CREATE TABLE admin (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50),
    password VARCHAR(50)
);
INSERT INTO admin (username, password) VALUES ('admin', 'admin123');


CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    mobile VARCHAR(15)
);


CREATE TABLE menu (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    category VARCHAR(50),
    price FLOAT
);


CREATE TABLE cart (
    cart_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    item_id INT,
    quantity INT
);


CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    item_id INT,
    quantity INT,
    total FLOAT,
    order_date DATE
);


INSERT INTO menu (name, category, price) VALUES
('Paneer Butter Masala', 'Veg', 200),
('Chicken Biryani', 'Non-Veg', 250),
('Veg Spring Roll', 'Starter', 100),
('Mutton Biryani', 'Non-Veg', 300),
('Coke', 'Drinks', 50),
('Fried Rice', 'Veg', 150);