-- Đối soát doanh thu giữa Quản lý (don_hang) và sổ đơn của phân hệ nhân viên (don_ban). Chỉ ĐỌC.
-- Kết quả mong đợi: các truy vấn 1-3 đều trả về 0 dòng.
USE HighlandsDB;
GO
-- 1) Đơn hàng được ghi doanh thu nhưng không gắn với đơn đã thu tiền
SELECT d.id, d.ngay_dat, d.tong_tien FROM don_hang d
WHERE NOT EXISTS (SELECT 1 FROM don_ban b WHERE b.don_hang_id = d.id AND b.trang_thai IN (N'DA_THANH_TOAN', N'HOAN_THANH'));
-- 2) Đơn chưa thu tiền / đã hủy nhưng lại có doanh thu
SELECT b.id, b.trang_thai, b.don_hang_id FROM don_ban b
WHERE b.don_hang_id IS NOT NULL AND b.trang_thai NOT IN (N'DA_THANH_TOAN', N'HOAN_THANH');
-- 3) Tổng tiền lệch giữa don_ban và don_hang, hoặc doanh thu bị ghi trùng
SELECT b.id, b.tong_tien, d.tong_tien FROM don_ban b JOIN don_hang d ON d.id = b.don_hang_id WHERE b.tong_tien <> d.tong_tien
UNION ALL
SELECT don_hang_id, COUNT(*), NULL FROM don_ban WHERE don_hang_id IS NOT NULL GROUP BY don_hang_id HAVING COUNT(*) > 1;
-- 4) So sánh tổng theo ngày (đúng bằng số Quản lý đang thấy ở trang Thống kê)
SELECT d.ngay_dat, SUM(d.tong_tien) AS doanh_thu_don_hang,
       SUM(CASE WHEN b.id IS NOT NULL THEN b.tong_tien ELSE 0 END) AS doanh_thu_don_ban
FROM don_hang d LEFT JOIN don_ban b ON b.don_hang_id = d.id
GROUP BY d.ngay_dat ORDER BY d.ngay_dat DESC;
GO
