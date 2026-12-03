-- Chỉ đọc dữ liệu, không sửa trạng thái hay xóa đơn hàng.
-- Chọn đúng database trong SSMS nếu không dùng HighlandsDB.
USE HighlandsDB;
GO
DECLARE @login nvarchar(50) = N'kh02'; -- Thay bằng tài khoản đang gặp lỗi.
SELECT DB_NAME() AS database_name, SERVERPROPERTY('ServerName') AS server_name;
SELECT c.name AS cot, TYPE_NAME(c.user_type_id) AS kieu, c.max_length, c.is_nullable
FROM sys.columns c WHERE c.object_id = OBJECT_ID(N'dbo.danh_gia_kh') ORDER BY c.column_id;
SELECT b.id AS ma_don, ct.id AS ma_dong, ct.ten_san_pham, b.trang_thai, b.ngay_thanh_toan, b.don_hang_id, d.sao,
CASE WHEN d.id IS NOT NULL THEN N'Đã đánh giá' WHEN b.trang_thai=N'HOAN_THANH' THEN N'Có thể đánh giá' WHEN b.trang_thai=N'DA_HUY' THEN N'Đã hủy' ELSE N'Chờ hoàn thành' END AS ket_qua
FROM dbo.tai_khoan_kh k JOIN dbo.don_ban b ON b.khach_hang_id=k.id
JOIN dbo.don_ban_ct ct ON ct.don_ban_id=b.id
LEFT JOIN dbo.danh_gia_kh d ON d.khach_hang_id=k.id AND d.don_ban_ct_id=ct.id
WHERE k.ten_dang_nhap=@login AND b.nguon=N'ONLINE' ORDER BY b.id DESC,ct.id;
