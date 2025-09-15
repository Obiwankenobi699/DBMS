DROP TABLE IF  EXISTS products ;
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,                        -- Auto-increment ID
    name VARCHAR(255) NOT NULL,                                    -- Product name (string)
    sku_code CHAR(8) UNIQUE NOT NULL,                                     -- 8-digit SKU code (fixed length string)
    price NUMERIC(8,2) DEFAULT 0 CHECK (price >= 0),         -- Max 99,999,999 with 2 decimals
    stock_quantity INT DEFAULT 0 CHECK (stock_quantity >= 0),        -- Must be greater than 0
    is_available BOOLEAN DEFAULT TRUE,                    -- Default availability = TRUE
    category VARCHAR(100) NOT NULL,                       -- Category cannot be null
    added_on DATE DEFAULT CURRENT_DATE,                                        -- Date product was added
    last_update TIMESTAMP DEFAULT NOW()                                      -- Date product was last updated
);
INSERT INTO products (name, sku_code, price, stock_quantity, is_available, category)
VALUES
('Wireless Mouse',  'WM123456', 699.99,  50, TRUE, 'Electronics'),
('Bluetooth Speaker','BS234567',1499.00, 30, TRUE, 'Electronics'),
('Laptop Stand',    'LS345678', 799.50,  20, TRUE, 'Accessories'),
('USB-C Hub',       'UC456789',1299.99, 15, TRUE, 'Accessories'),
('Notebook',        'NB567890',  99.99, 100, TRUE, 'Stationery'),
('Pen Set',         'PS678901', 199.00, 200, TRUE, 'Stationery'),
('Coffee Mug',      'CM789012', 299.00,  75, TRUE, 'Home & Kitchen'),
('LED Desk Lamp',   'DL890123', 899.00,  40, TRUE, 'Home & Kitchen'),
('Yoga Mat',        'YM901234', 499.00,  25, TRUE, 'Fitness'),
('Water Bottle',    'WB012345', 349.00,  60, TRUE, 'Fitness');

--Q1 start prodicu_id from 101 
-- Drop all rows
TRUNCATE TABLE products RESTART IDENTITY;

-- Restart sequence from 101
ALTER SEQUENCE products_product_id_seq RESTART WITH 101;

-- Re-insert your rows
INSERT INTO products (name, sku_code, price, stock_quantity, is_available, category) 
VALUES 
('Wireless Mouse',  'WM123456', 699.99,  50, TRUE, 'Electronics'),
('Bluetooth Speaker','BS234567',1499.00, 30, TRUE, 'Electronics'),
('Laptop Stand',    'LS345678', 799.50,  20, TRUE, 'Accessories'),
('USB-C Hub',       'UC456789',1299.99, 15, TRUE, 'Accessories'),
('Notebook',        'NB567890',  99.99, 100, TRUE, 'Stationery'),
('Pen Set',         'PS678901', 199.00, 200, TRUE, 'Stationery'),
('Coffee Mug',      'CM789012', 299.00,  75, TRUE, 'Home & Kitchen'),
('LED Desk Lamp',   'DL890123', 899.00,  40, TRUE, 'Home & Kitchen'),
('Yoga Mat',        'YM901234', 499.00,  25, TRUE, 'Fitness'),
('Water Bottle',    'WB012345', 349.00,  60, TRUE, 'Fitness');

SELECT * FROM products

--Q2 Show the name and proce of all products
SELECT name ,  price  FROM products

--Q3 SHow all products where the category is 'electronics'
SELECT name AS products FROM products WHERE category = 'Electronics'

--Q4 Group products by category. show each category ones
SELECT  category
FROM products
GROUP BY category;

--Q5 show categories that have more than 1 product.
SELECT category , count(*) FROM products
GROUP BY category
HAVING count(*) > 1;

--Q6 Show all product sorted by price in ascending order.
SELECT name  AS products , price FROM products
ORDER BY price ASC;

--Q7 show only first 3 products from table.
SELECT * FROM products where product_id < 104;
SELECT * FROM products  limit 3