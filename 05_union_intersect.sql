-- 05_union_intersect.sql

-- Gộp danh sách email từ bảng customers và một danh sách email marketing
select email from customers
union
select email from marketing_emails;

--Tìm khách hàng vừa mua sản phẩm category 'Electronics' vừa mua 'Books'
select o.customer_id
from orders o
inner join order_items oi on o.order_id = oi.order_id
inner join products p on oi.product_id = p.product_id
where p.category = 'Electronics'
intersect
select o.customer_id
from orders o
inner join order_items oi on o.order_id = oi.order_id
inner join products p on oi.product_id = p.product_id
where p.category = 'Books';

--So sánh danh sách sản phẩm bán chạy tháng này và tháng trước
-- danh sách sản phẩm bán được tháng này
select p.product_name
from order_items oi
join orders o on oi.order_id = o.order_id
join products p on oi.product_id = p.product_id
where date_trunc('month', o.order_date) = date_trunc('month', current_date)
intersect
-- danh sách sản phẩm bán được tháng trước
	select p.product_name
	from order_items oi
	join orders o on oi.order_id = o.order_id
	join products p on oi.product_id = p.product_id
	where date_trunc('month', o.order_date) = date_trunc('month', current_date - interval '1 month');
--Tìm khách hàng có ở cả hai thành phố Hà Nội và TP.HCM (giả sử có bảng customer_addresses)
select customer_id from customer_addresses
where city = 'Hà Nội'
intersect
	select customer_id
	from customer_addresses
	where city = 'TP.HCM';