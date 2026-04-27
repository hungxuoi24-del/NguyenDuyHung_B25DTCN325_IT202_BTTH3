CREATE DATABASE BTTH03;
USE BTTH03;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE Category (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    product_price DECIMAL(10,2) NOT NULL CHECK (product_price > 0),
    category_id INT ,
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    customer_id INT ,
    `status` ENUM('completed', 'cancelled') NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_details (
    orderDetail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT ,
    product_id INT ,
    quantity INT CHECK (quantity > 0),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Customers (customer_name, address, customer_type) 
VALUES
('Nguyễn Văn A', 'Hà Nội', 'VIP'),
('Trần Thị B', 'Hải Phòng', 'Normal'),
('Nguyễn Văn C', 'Đà Nẵng', 'Normal'),
('Lê Thị D', 'Hà Nội', 'VIP'),
('Phạm Văn E', 'Hồ Chí Minh', 'Normal');

INSERT INTO Category (category_name) 
VALUES
('Nước giải khát'),
('Đồ ăn'),
('Bánh kẹo');

INSERT INTO Products (product_name, product_price, category_id) 
VALUES
('Coca Cola', 10000, 1),
('Pepsi', 12000, 1),
('Trà sữa', 50000, 1),
('Bánh mì', 15000, 2),
('Snack', 8000, 3);

INSERT INTO Orders (order_date, customer_id, status) 
VALUES
('2024-04-01 10:00:00', 1, 'completed'),
('2024-04-02 12:30:00', 2, 'completed'),
('2024-04-03 09:15:00', 1, 'cancelled'),
('2024-04-04 18:45:00', 3, 'completed'),
('2024-04-05 20:00:00', 4, 'completed');

INSERT INTO Order_details (order_id, product_id, quantity) 
VALUES
(1, 1, 2),  
(1, 2, 1),  
(2, 4, 2),  
(4, 3, 1), 
(5, 3, 5),  
(5, 1, 10); 

-- 1
SELECT SUM(od.quantity * p.product_price) AS total_revenue
FROM Orders o
INNER JOIN Order_details od ON o.order_id = od.order_id 
INNER JOIN Products p ON od.product_id = p.product_id
WHERE o.`status` = 'completed';

-- 2
SELECT category_name, COUNT(product_id) AS total_quantity, AVG(product_price) AS AVG_price
FROM Category c
JOIN Products p ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name;

-- 3
SELECT c.customer_name, SUM(od.quantity * p.product_price) AS total_spent
FROM Customers c
INNER JOIN Orders o ON c.customer_id = o.customer_id
INNER JOIN Order_details od ON o.order_id = od.order_id
INNER JOIN Products p ON p.product_id = od.product_id 
WHERE o.`status` = 'completed'
GROUP BY c.customer_name
HAVING total_spent > 500000;

-- 4
SELECT * 
FROM Products
WHERE product_price > (
	SELECT AVG(product_price)
    FROM Products
);

