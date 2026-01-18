CREATE TABLE Product (
id SERIAL PRIMARY KEY,
name VARCHAR(100),
category VARCHAR(50),
price NUMERIC(10,2)
);

CREATE TABLE OrderDetail (
id SERIAL PRIMARY KEY,
order_id INT,
product_id INT,
quantity INT
);
INSERT INTO Product (name, category, price)
VALUES
('Laptop Dell', 'Điện tử', 18000000.00),
('Điện thoại Samsung', 'Điện tử', 12000000.00),
('Tai nghe Bluetooth', 'Phụ kiện', 1500000.00),
('Chuột không dây', 'Phụ kiện', 500000.00),
('Bàn phím cơ', 'Phụ kiện', 2000000.00);
INSERT INTO OrderDetail (order_id, product_id, quantity)
VALUES
(1, 1, 1),   
(1, 3, 2),  
(2, 2, 1),   
(2, 4, 3),   
(3, 5, 1);   
SELECT
    p.name AS product_name,
    SUM(p.price * od.quantity) AS total_sales
FROM Product p
INNER JOIN OrderDetail od
    ON p.id = od.product_id
GROUP BY p.name;
SELECT
    p.category,
    AVG(p.price * od.quantity) AS avg_sales
FROM Product p
INNER JOIN OrderDetail od
    ON p.id = od.product_id
GROUP BY p.category;
SELECT
    p.category,
    AVG(p.price * od.quantity) AS avg_sales
FROM Product p
INNER JOIN OrderDetail od
    ON p.id = od.product_id
GROUP BY p.category
HAVING AVG(p.price * od.quantity) > 20000000;
SELECT
    p.name AS product_name,
    SUM(p.price * od.quantity) AS total_sales
FROM Product p
INNER JOIN OrderDetail od
    ON p.id = od.product_id
GROUP BY p.name
HAVING SUM(p.price * od.quantity) > (
    SELECT AVG(product_sales)
    FROM (
        SELECT SUM(p2.price * od2.quantity) AS product_sales
        FROM Product p2
        INNER JOIN OrderDetail od2
            ON p2.id = od2.product_id
        GROUP BY p2.id
    ) sub
);
SELECT
    p.name AS product_name,
    COALESCE(SUM(od.quantity), 0) AS total_quantity
FROM Product p
LEFT JOIN OrderDetail od
    ON p.id = od.product_id
GROUP BY p.name;

