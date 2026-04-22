-- Phân tích:
-- Toán tử = trong SQL mang ý nghĩa so sánh hai giá trị đơn (scalar),tức là nó kỳ vọng vế phải phải trả về chính xác 1 giá trị duy nhất
-- Khi ông A có nhiều khóa học hệ thống SQL sẽ báo lỗi 'Subquery returns more than 1 row'
-- '=' là phép so sánh giữa 2 phần tử đơn lẻ
-- Nhưng subquery lúc này trả về một tập hợp
-- Thực thi: đổi '=' thành 'IN'
SELECT title, price
FROM Courses
WHERE price IN (SELECT price FROM Courses WHERE instructor_id = 5);