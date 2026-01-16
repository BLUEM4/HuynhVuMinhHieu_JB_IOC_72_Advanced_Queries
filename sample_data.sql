create table customers(
	customer_id serial primary key,
	customer_name varchar(100) not null,
	email varchar(30),
	city varchar (30),
	join_date date
);

create table categories (
	category_id serial primary key,
	category_name varchar(30),
	description text
);

create table products (
	product_id serial primary key,
	product_name varchar(100),
	category_id integer references categories(category_id),
	price decimal(10,2),
	stock_quantity integer
);

create table orders (
	order_id serial primary key,
	customer_id integer references customers(customer_id),
	order_date date,
	total_amount decimal(10,2),
	status varchar(20)
);

create table order_items (
	item_id serial primary key,
	order_id integer references orders(order_id),
	product_id integer references products(product_id),
	quantity integer,
	unit_price decimal (10,2)
);

create table marketing_emails (
    email VARCHAR(100)
);

create table customer_addresses (
    address_id SERIAL primary key,
    customer_id INTEGER references customers(customer_id),
    city VARCHAR(50)
);


INSERT INTO customers (customer_name, email, city, join_date) VALUES
('Nguyễn Văn An', 'an.nguyen@gmail.com', 'Hà Nội', '2023-01-15'),
('Trần Thị Bình', 'binh.tran@gmail.com', 'TP.HCM', '2023-03-22'),
('Lê Hoàng Long', 'long.le@gmail.com', 'Đà Nẵng', '2023-05-10'),
('Phạm Thu Hà', 'ha.pham@gmail.com', 'Hà Nội', '2023-07-01'),
('Võ Minh Tuấn', 'tuan.vo@gmail.com', 'Cần Thơ', '2023-09-18');

INSERT INTO categories (category_name, description) VALUES
('Electronics', 'Các thiết bị điện tử'),
('Books', 'Sách học tập và giải trí'),
('Clothing', 'Thời trang nam nữ'),
('Home Appliances', 'Đồ gia dụng'),
('Sports', 'Dụng cụ thể thao');

INSERT INTO products (product_name, category_id, price, stock_quantity) VALUES
('Laptop Dell Inspiron', 1, 1500.00, 20),
('iPhone 14', 1, 1200.00, 15),
('Giáo trình Data Mining', 2, 35.50, 50),
('Áo thun nam', 3, 12.99, 100),
('Máy hút bụi Panasonic', 4, 220.00, 10),
('Giày chạy bộ Nike', 5, 95.00, 30);

INSERT INTO orders (customer_id, order_date, total_amount, status) VALUES
(1, '2024-01-05', 1535.50, 'Completed'),
(2, '2024-01-12', 1200.00, 'Completed'),
(3, '2024-02-03', 107.99, 'Pending'),
(4, '2024-02-15', 220.00, 'Completed'),
(5, '2024-03-01', 95.00, 'Cancelled');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
-- Order 1
(1, 1, 1, 1500.00),
(1, 3, 1, 35.50),
(1, 1, 1, 1500.00),
(1, 3, 1, 35.50),

-- Order 2
(2, 2, 1, 1200.00),

-- Order 3
(3, 4, 2, 12.99),
(3, 6, 1, 95.00),

-- Order 4
(4, 5, 1, 220.00),

-- Order 5
(5, 6, 1, 95.00);

SELECT * FROM customers;
SELECT * FROM categories;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;

