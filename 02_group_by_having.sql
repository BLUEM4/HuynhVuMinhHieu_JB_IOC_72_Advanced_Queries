-- 02_group_by_having.sql
-- Tìm các khách hàng có từ 3 đơn hàng trở lên
select customer_id , count (order_id) as "Số đơn hàng"
from orders
group by customer_id
having count(order_id) >= 3;
-- Liệt kê các danh mục có tổng số lượng sản phẩm tồn kho > 100
select category_id , sum(stock_quantity) as "Tổng hàng tồn" 
from products
group by category_id
having sum(stock_quantity) > 100
-- Tìm các thành phố có số khách hàng >= 5
select city, count(customer_id) AS "Số khách hàng"
from customers
group by city
having count (customer_id) >= 5;
-- Liệt kê các sản phẩm có tổng số lượng bán ra > 50
select product_id, sum(quantity) as "Tổng số lượng bán ra"
from order_items
group by product_id
having sum(quantity) > 50;