CREATE SCHEMA sales;

-- 1. Bảng Customers (khách hàng)
CREATE TABLE sales.Customers (
    customer_id     SERIAL PRIMARY KEY,
    first_name   VARCHAR(50) NOT NULL,
    last_name   VARCHAR(50) NOT NULL,
    email VARCHAR(50) NOT NULL UNIQUE,
    phone TEXT
);
-- 2. Bảng Products (Sản phẩm
CREATE TABLE sales.products (
    product_id        SERIAL PRIMARY KEY,
    product_name      VARCHAR(100) NOT NULL,
    price     NUMERIC(12, 2) NOT NULL,
    stock_quantity INT NOT NULL
);
-- 3. Bảng Đơn hàng (Orders)
CREATE TABLE sales.Orders (
    order_id        SERIAL PRIMARY KEY,
    customer_id INT REFERENCES sales.Customers(customer_id),
    order_date DATE NOT NULL
);
-- 4. Bảng OrderItems
CREATE TABLE sales.OrderItems (
    order_item_id SERIAL PRIMARY KEY,
    product_id   INT REFERENCES sales.products(product_id),
    order_id INT REFERENCES sales.Orders(order_id),
    quantity  INT CHECK(quantity >= 1)
);