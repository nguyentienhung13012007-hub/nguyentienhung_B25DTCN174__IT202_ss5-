-- cách 1 dùng or
-- cách 2 dùng in 
-- | Tiêu chí         | OR                                 | IN                                      |
-- | ---------------- | ---------------------------------- | --------------------------------------- |
-- | Độ sạch code     |  Dài, rối khi nhiều điều kiện     |  Ngắn, dễ đọc                          |
-- | Khả năng mở rộng |  Khó         |  Thêm phần tử dễ                       |
-- | Hiệu năng        |  Tương đương  | tương đương (thường tối ưu hơn chút) |

-- trả lòi câu hppir :
-- IF list_reason IS EMPTY THEN
--     → KHÔNG gọi SQL
--     → Trả về danh sách rỗng []
-- ELSE
--     → Gọi SQL với IN (...)

-- sql hoanf thiện :
SELECT order_id, customer_id, reason, created_at
FROM Orders
WHERE reason IN (list_reason);
