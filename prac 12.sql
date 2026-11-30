BEGIN;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    quantity INT NOT NULL CHECK (quantity >= 0)
);

CREATE TABLE order_history (
    log_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL REFERENCES products (product_id),
    quantity_changed INT NOT NULL,
    notes VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO products (product_id, name, quantity)
VALUES (1, 'Ноутбук', 20), (2, 'Смартфон', 50);

COMMIT;

BEGIN;

UPDATE products SET quantity = quantity - 5 WHERE product_id = 1;

INSERT INTO order_history (product_id, quantity_changed, notes)
VALUES (1, -5, 'Продажа 5 ноутбуков');

COMMIT;

SELECT product_id, name, quantity FROM products WHERE product_id = 1;
SELECT product_id, quantity_changed FROM order_history ORDER BY log_id;

BEGIN;

INSERT INTO order_history (product_id, quantity_changed) VALUES (2, -100);

UPDATE products SET quantity = quantity - 100 WHERE product_id = 2;

ROLLBACK;

SELECT product_id, name, quantity FROM products WHERE product_id = 2;
SELECT product_id, quantity_changed FROM order_history ORDER BY log_id;

BEGIN;

UPDATE products SET quantity = quantity - 2 WHERE product_id = 1;
SELECT product_id, quantity FROM products WHERE product_id = 1;

ROLLBACK;

SELECT product_id, quantity FROM products WHERE product_id = 1;
SELECT product_id, quantity_changed FROM order_history ORDER BY log_id;

BEGIN ISOLATION LEVEL READ COMMITTED;
UPDATE products SET quantity = quantity - 10 WHERE product_id = 2;

BEGIN ISOLATION LEVEL READ COMMITTED;
SELECT product_id, name, quantity FROM products WHERE product_id = 2;

COMMIT;

SELECT product_id, name, quantity FROM products WHERE product_id = 2;
COMMIT;
