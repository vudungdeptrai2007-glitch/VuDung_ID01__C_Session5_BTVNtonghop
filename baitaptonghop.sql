-- phần này nói về cái bẫy OR trong SQL, nhiều người hay viết sai
-- do SQL nó ưu tiên AND trước OR nên nếu không dùng ngoặc thì nó hiểu sai logic
-- ví dụ nếu viết A AND B AND C OR D thì SQL sẽ hiểu là (A AND B AND C) OR D
-- nên chỉ cần D đúng thì nó sẽ lấy hết, bỏ qua A với B luôn
-- dẫn tới việc lọt cả đơn CANCELLED hoặc đơn quá 5 triệu
-- nên bắt buộc phải dùng ngoặc để gom lại thành A AND B AND (C OR D)
-- nói chung là phải khóa logic lại không cho OR phá điều kiện chính

-- phần này là tính OFFSET cho phân trang
-- công thức là OFFSET = (page - 1) * page_size
-- ở đây page = 3, page_size = 20 nên offset = (3 - 1) * 20 = 40

-- phần này là xử lý lỗi từ backend nếu client truyền page sai
-- ví dụ page = 0 hoặc -5 thì không hợp lệ
-- nên phải check trước khi gọi SQL
-- kiểu như:
-- if page <= 0 thì gán lại page = 1
-- để tránh offset âm gây lỗi query
-- nói chung là phải chặn từ backend trước cho chắc


SELECT 
    order_id,
    total_amount,
    status,
    note,
    user_id,
    CASE 
        WHEN total_amount > 4000000 THEN 'Nguy hiểm'
        ELSE 'Bình thường'
    END AS Alert_Level
FROM Orders
WHERE total_amount BETWEEN 2000000 AND 5000000
AND status != 'CANCELLED'
AND (
    note LIKE '%gấp%'
    OR user_id IS NULL
)
ORDER BY total_amount DESC
LIMIT 20 OFFSET 40;