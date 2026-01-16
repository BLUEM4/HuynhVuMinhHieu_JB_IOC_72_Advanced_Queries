-- 01_alias_aggregate.sql--

--Liệt kê danh sách sản phẩm với tên sản phẩm được đặt ALIAS là "Tên SP", giá được đặt ALIAS là "Đơn giá"
select product_name as "Tên SP", price as "Đơn giá" from products;
--Tính tổng số khách hàng theo từng thành phố
select count(customer_id) as " Tổng số khách hàng", city
from customers
group by city;
--Tìm giá cao nhất, thấp nhất và trung bình của sản phẩm theo từng danh mục
select category_id, max(price), min(price), avg(price) from products
group by category_id;
--Đếm số đơn hàng theo từng trạng thái
select count(order_id) as "Đếm đơn hàng", status from orders
group by status;