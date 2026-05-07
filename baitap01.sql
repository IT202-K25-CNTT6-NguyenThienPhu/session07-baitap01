-- PHẦN 1: Phân tích lỗi
-- Lỗi: Subquery trả về nhiều dòng (giảng viên Trần Văn A dạy nhiều khóa học có giá khác nhau)
-- Toán tử "=" chỉ cho phép so sánh với 1 giá trị -> gây lỗi "Subquery returns more than one row"
-- PHẦN 2: Viết lại code
SELECT title, price 
FROM Courses 
WHERE price IN (SELECT price 
                FROM Courses 
                WHERE instructor_id = 5)
ORDER BY price DESC;