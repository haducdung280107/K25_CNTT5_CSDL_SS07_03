/*
NOT EXISTS:Nó sẽ dừng quét ngay khi tìm thấy một sự trùng lặp đầu tiên để kết luận là FALSE.
Xử lý giá trị NULL:Nếu cột trong subquery của NOT IN có chứa dù chỉ một giá trị NULL, toàn bộ câu truy vấn sẽ trả về kết quả rỗng (không có dữ liệu)
*/
SELECT 
    s.Email
FROM 
    Students s
WHERE 
    NOT EXISTS (
        SELECT 1 
        FROM Payments p 
        WHERE p.student_id = s.id 
          AND p.payment_date >= '2024-01-01' 
          AND p.payment_date <= '2024-12-31'
    );