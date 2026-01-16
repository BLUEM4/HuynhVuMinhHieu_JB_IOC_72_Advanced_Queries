-- 04_joins.sql

-- Hiển thị thông tin đơn hàng kèm tên khách hàng và email (INNER JOIN)
select o.order_id, o.order_date, o.total_amount, o.status, c.customer_name, c.email
from orders o
inner join customers c on o.customer_id = c.customer_id;

-- Liệt kê tất cả khách hàng và số đơn hàng của họ (LEFT JOIN)
select c.customer_id, c.customer_name, count(o.order_id) as order_count
from customers c
left join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name;

-- Hiển thị tất cả sản phẩm và số lượng đã bán (LEFT JOIN)
select p.product_id, p.product_name, coalesce(sum(oi.quantity), 0) as total_sold
from products p
left join order_items oi on p.product_id = oi.product_id
group by p.product_id, p.product_name;

-- Liệt kê tất cả danh mục và số sản phẩm trong mỗi danh mục (LEFT JOIN)
select ct.category_id, ct.category_name, count(p.product_id) as product_count
from categories ct
left join products p on ct.category_id = p.category_id
group by ct.category_id, ct.category_name;