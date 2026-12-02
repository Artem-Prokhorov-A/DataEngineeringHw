CREATE SCHEMA IF NOT EXISTS warehouse;

-- One row represents one order for a single product.
CREATE TABLE IF NOT EXISTS warehouse.orders (
    order_id TEXT PRIMARY KEY CHECK (btrim(order_id) <> ''),
    order_date DATE NOT NULL,
    customer_name TEXT NOT NULL CHECK (btrim(customer_name) <> ''),
    city TEXT NOT NULL CHECK (btrim(city) <> ''),
    product_name TEXT NOT NULL CHECK (btrim(product_name) <> ''),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    status TEXT NOT NULL CHECK (status IN ('completed', 'cancelled', 'returned')),
    line_total NUMERIC(14, 2) NOT NULL CHECK (line_total >= 0),
    CONSTRAINT orders_line_total_matches_price
        CHECK (line_total = quantity * unit_price)
);
