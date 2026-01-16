## Phần 1: ALIAS và Aggregate Functions
- Query 1: Sử dụng AS để đặt alias cho cột.
- Query 2: GROUP BY city và COUNT để đếm.
- Query 3: GROUP BY category, sử dụng MAX, MIN, AVG.
- Query 4: GROUP BY status và COUNT.

## Phần 2: GROUP BY và HAVING
- Query 5: GROUP BY customer_id, HAVING COUNT >= 3.
- Query 6: GROUP BY category, HAVING SUM > 100.
- Query 7: GROUP BY city, HAVING COUNT >= 5.
- Query 8: GROUP BY product_id, HAVING SUM > 50.

## Phần 3: Subqueries
- Query 9: Subquery để tìm max total, sau đó HAVING bằng giá trị đó.
- Query 10: NOT IN subquery từ order_items.
- Query 11: Subquery min order_date trong tháng hiện tại.
- Query 12: Correlated subquery so sánh với avg của category.

## Phần 4: JOINs
- Query 13: INNER JOIN orders và customers.
- Query 14: LEFT JOIN customers với orders, GROUP BY để đếm.
- Query 15: LEFT JOIN products với order_items, COALESCE cho tổng.
- Query 16: LEFT JOIN categories với products, COUNT.

## Phần 5: UNION và INTERSECT
- Query 17: UNION giữa hai SELECT email.
- Query 18: INTERSECT giữa hai tập customer_id mua category khác nhau.
- Query 19: UNION giữa hai query top sold với period.
- Query 20: INTERSECT giữa customer_id ở hai thành phố.