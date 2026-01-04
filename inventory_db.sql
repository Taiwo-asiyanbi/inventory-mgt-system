--CREATE TABLE
-- Users
CREATE TABLE users (
    user_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Admins
CREATE TABLE admins (
    admin_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Categories
CREATE TABLE categories (
    category_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

-- Products
CREATE TABLE products (
    product_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    price DECIMAL(12,2) NOT NULL,
    size ENUM('small','medium','large') NOT NULL,
    availability_status ENUM('in_stock','out_of_stock','discontinued'),
    category_id BIGINT NOT NULL,
    created_by BIGINT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    FOREIGN KEY (created_by) REFERENCES admins(admin_id)
);

-- Orders
CREATE TABLE orders (
    order_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    status ENUM('pending','approved','disapproved') NOT NULL,
    approved_by INT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (approved_by) REFERENCES admins(admin_id)
);

-- Order Lines
CREATE TABLE order_lines (
    order_line_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity BIGINT NOT NULL,
    unit_price DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


--INSERT RECORD 

-- Users
INSERT INTO users (name, email) VALUES ('Ash', 'ash@example.com');
INSERT INTO users (name, email) VALUES ('taiwo', 'taiwo@example.com');

-- Admins
INSERT INTO admins (name, email) VALUES ('Ada', 'ada@example.com');
INSERT INTO admins (name, email) VALUES ('Chidi', 'chidi@example.com');

-- Categories
INSERT INTO categories (category_name, description) VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO categories (category_name, description) VALUES ('Furniture', 'Office and home furniture');

-- Products
INSERT INTO products (product_name, price, size, availability_status, category_id, created_by)
VALUES ('Wireless Mouse', 9500.00, 'small', 'in_stock', 1, 1);

INSERT INTO products (product_name, price, size, availability_status, category_id, created_by)
VALUES ('Office Chair', 85000.00, 'large', 'in_stock', 2, 2);

-- Orders
INSERT INTO orders (user_id, status, approved_by)
VALUES (1, 'pending', NULL);

INSERT INTO orders (user_id, status, approved_by)
VALUES (2, 'approved', 1);

-- Order Lines
INSERT INTO order_lines (order_id, product_id, quantity, unit_price)
VALUES (1, 1, 2, 9500.00);

INSERT INTO order_lines (order_id, product_id, quantity, unit_price)
VALUES (2, 5, 1, 85000.00);


--Select Records from Multiple Entities

-- Products with Categories
SELECT p.product_name, p.price, c.category_name
FROM products p
JOIN categories c ON p.category_id = c.category_id;

-- Orders with Users
SELECT o.order_id, u.name AS customer, o.status
FROM orders o
JOIN users u ON o.user_id = u.user_id;

--Update Records from Multiple Entities
-- Update Product Availability
UPDATE products SET availability_status = 'out_of_stock' WHERE product_id = 1;

-- Approve an Order
UPDATE orders SET status = 'approved', approved_by = 2 WHERE order_id = 1;

--Delete Records from Multiple Entities

-- Delete an Order Line
DELETE FROM order_lines WHERE order_line_id = 1;

-- Delete a Product
DELETE FROM products WHERE product_id = 2;

--Join Query Across Multiple Entities
-- Orders with Products and Admin Approval
SELECT o.order_id, u.name AS customer, p.product_name, ol.quantity, a.name AS approved_by
FROM orders o
JOIN users u ON o.user_id = u.user_id
JOIN order_lines ol ON o.order_id = ol.order_id
JOIN products p ON ol.product_id = p.product_id
LEFT JOIN admins a ON o.approved_by = a.admin_id;







