create database session07_sql;
use session07_sql;

/*
	1. Cơ chế "Tìm thấy là nghỉ" (Short-circuit)
	NOT EXISTS: Chỉ cần tìm thấy 1 dòng khớp là nó dừng lại ngay lập tức và chuyển sang người tiếp theo.
	NOT IN: Phải quét toàn bộ bảng thanh toán, gom hết ID vào một danh sách tạm thời rồi mới đối chiếu.
	Kết luận: Với 5 triệu user, NOT EXISTS tiết kiệm tài nguyên CPU và RAM cực lớn.

	2. Sự khác biệt về "Bộ nhớ" (Memory)
	NOT IN: Buộc hệ thống phải nạp một "danh sách đen" khổng lồ vào bộ nhớ. Nếu danh sách quá lớn, hệ thống sẽ bị tràn bộ nhớ hoặc chạy cực chậm.
	NOT EXISTS: Không cần nạp danh sách, nó kiểm tra trực tiếp trên Index của bảng.

	3. "Bẫy" giá trị NULL
	NOT IN: Nếu bảng thanh toán lỡ có một dòng student_id bị NULL, câu lệnh NOT IN sẽ trả về kết quả rỗng (sai nghiệp vụ).
	NOT EXISTS: Xử lý giá trị NULL cực kỳ an toàn, đảm bảo không bỏ sót bất kỳ "học viên ngủ đông" nào.create database session07_sql;
	use session07_sql;
*/

SELECT s.email
FROM Students s
WHERE NOT EXISTS (
    -- Truy vấn lồng tương quan: Liên kết theo student_id
    SELECT 1 
    FROM Payments p 
    WHERE p.student_id = s.student_id 
      AND p.payment_date >= '2024-01-01' 
      AND p.payment_date <= '2024-12-31'
);