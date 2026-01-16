## Advanced_Queries_Assignment

Repository này chứa các truy vấn SQL nâng cao cho bài tập thực hành với PostgreSQL.

### Cấu trúc
- **sql/**: Chứa các file SQL cho từng phần.
  - 01_alias_aggregate.sql
  - 02_group_by_having.sql
  - 03_subqueries.sql
  - 04_joins.sql
  - 05_union_intersect.sql
  - sample_data.sql (dữ liệu mẫu để test)
- **docs/**: Chứa query_explanations.md giải thích ngắn gọn từng query.

### Hướng dẫn chạy
1. Tạo database PostgreSQL.
2. Chạy sample_data.sql để tạo bảng và dữ liệu.
3. Chạy các file SQL khác để kiểm tra truy vấn.

Lưu ý: Một số query giả sử dữ liệu cụ thể hoặc bảng bổ sung (như marketing_emails, customer_addresses). Điều chỉnh dữ liệu mẫu nếu cần để test HAVING conditions.