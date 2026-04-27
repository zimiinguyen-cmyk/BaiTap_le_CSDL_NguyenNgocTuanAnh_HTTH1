CREATE DATABASE htth1;
USE htth1;

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    customer_type VARCHAR(10) DEFAULT 'Normal',
    CHECK (customer_type IN ('Normal','VIP'))
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    stock INT NOT NULL CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20) DEFAULT 'completed',
    CHECK (status IN ('completed','cancelled')),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type)
VALUES ('Nguyen Van A', '0900000001', 'Ha Noi', 'VIP'),
       ('Tran Thi B', '0900000002', 'Ha Noi', 'Normal'),
       ('Le Van C', '0900000003', 'Hai Phong', 'VIP'),
       ('Pham Thi D', '0900000004', 'Da Nang', 'Normal'),
       ('Hoang Van E', '0900000005', 'HCM', 'Normal'),
       ('Do Thi F', '0900000006', 'Hue', 'Normal'),
       ('Vu Van G', '0900000007', 'Can Tho', 'Normal');

INSERT INTO products (product_name, category, price, stock)
VALUES ('Sua tuoi', 'Do uong', 20000, 50),
       ('Banh mi', 'Thuc pham', 15000, 100),
       ('Mi goi', 'Thuc pham', 5000, 200),
       ('Nuoc ngot', 'Do uong', 10000, 0),
       ('Ca phe', 'Do uong', 30000, 40),
       ('Gao', 'Thuc pham', 200000, 30),
       ('Dau an', 'Thuc pham', 80000, 25),
       ('Xa phong', 'Hoa my pham', 15000, 60),
       ('Kem danh rang', 'Hoa my pham', 25000, 70),
       ('Nuoc rua chen', 'Hoa my pham', 30000, 80);

INSERT INTO orders (customer_id, order_date, status)
VALUES (1, '2026-04-01', 'completed'),
       (2, '2026-04-02', 'completed'),
       (3, '2026-04-03', 'cancelled'),
       (1, '2026-04-04', 'completed'),
       (4, '2026-04-05', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price)
VALUES (1, 1, 2, 40000),
       (1, 2, 1, 15000),
       (2, 3, 3, 15000),
       (2, 4, 1, 10000),
       (3, 5, 1, 30000),
       (3, 6, 2, 400000),
       (4, 7, 1, 80000),
       (4, 8, 2, 30000),
       (4, 9, 1, 25000),
       (5, 10, 2, 60000),
       (5, 1, 1, 20000),
       (5, 3, 2, 10000);

UPDATE products
SET stock = stock - 5
WHERE id = 1;