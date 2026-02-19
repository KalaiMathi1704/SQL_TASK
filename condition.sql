-- Retrieve customers who placed an order in the last 30 days
SELECT DISTINCT c.*
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE DATEDIFF(CURDATE(), o.order_date) <= 30;

-- Get total amount of all orders placed by each customer
SELECT c.id,
       c.name,
       SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.name;

--Update the price of Product C to 45.00.
UPDATE products
SET price = 45.00
WHERE name = 'Product C';

--Add a new column discount to the products table.
ALTER TABLE products
ADD discount DECIMAL(5,2) DEFAULT 0.00;

--Retrieve the top 3 products with the highest price.
SELECT *
FROM products
ORDER BY price DESC
LIMIT 3;

-- Customer name with order date
SELECT c.name, o.order_date
FROM customers c
JOIN orders o ON c.id = o.customer_id;

-- Orders greater than 150
SELECT *
FROM orders
WHERE total_amount > 150.00;

-- Average total amount of all orders
SELECT AVG(total_amount) AS average_order_value
FROM orders;



