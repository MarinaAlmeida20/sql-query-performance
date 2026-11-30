CREATE TABLE sales (
    sale_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    sale_date DATE NOT NULL,
    amount NUMERIC(10,2) NOT NULL,
    status VARCHAR(20) NOT NULL
);

INSERT INTO sales (
    customer_id,
    product_id,
    sale_date,
    amount,
    status
)
SELECT
    (random() * 9999 + 1)::INTEGER,
    (random() * 499 + 1)::INTEGER,
    DATE '2024-01-01' + (random() * 730)::INTEGER,
    (random() * 1000 + 10)::NUMERIC(10,2),
    (ARRAY['completed', 'pending', 'cancelled'])
        [floor(random() * 3 + 1)::INTEGER]
FROM generate_series(1, 100000);

ANALYZE sales;
