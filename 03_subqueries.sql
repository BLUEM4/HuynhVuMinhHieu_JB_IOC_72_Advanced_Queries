-- 03_subqueries.sql

-- Tìm khách hàng có tổng giá trị đơn hàng cao nhất
select customer_id, sum(total_amount) as "Tổng giá trị đơn hàng"
from orders
group by customer_id
having sum(total_amount) = (
    select max("Tổng giá trị đơn hàng")
    from (
        select sum(total_amount) as "Tổng giá trị đơn hàng"
        from orders
        group by customer_id
    ) as sub
);

-- Liệt kê sản phẩm chưa từng được bán
select product_id, product_name, price
from products
where product_id not in (
    select product_id
    from order_items
);

-- Tìm khách hàng có đơn hàng đầu tiên trong tháng hiện tại
select customer_id, min(order_date) as ngay_don_hang_dau_tien
from orders
group by customer_id
having min(order_date) >= date_trunc('month', current_date);

-- Liệt kê sản phẩm có giá cao hơn giá trung bình của danh mục đó
select product_id, product_name, price, category_id
from products p1
where price > (
    select avg(price)
    from products p2
    where p2.category_id = p1.category_id
);