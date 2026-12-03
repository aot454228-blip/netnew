-- CHỈ ĐỂ THỬ NGHIỆM: giả lập phân hệ khách hàng gửi 1 đơn online (chạy trong SSMS sau khi đã có menu).
-- Mỗi lần chạy tạo một đơn mới với ma_ngoai khác nhau; chạy lại với cùng ma_ngoai sẽ bị chặn trùng (UX_don_ban_ma_ngoai).
USE HighlandsDB;
GO
SET QUOTED_IDENTIFIER ON;
DECLARE @ma NVARCHAR(50) = N'WEB-' + CONVERT(NVARCHAR(30), DATEDIFF_BIG(SECOND, '2020-01-01', SYSDATETIME()));
DECLARE @sp BIGINT = (SELECT TOP 1 id FROM san_pham ORDER BY id);
DECLARE @ten NVARCHAR(100) = (SELECT ten FROM san_pham WHERE id = @sp);
DECLARE @gia BIGINT = (SELECT gia FROM san_pham WHERE id = @sp);
DECLARE @don BIGINT, @ct BIGINT;
BEGIN TRAN;
INSERT INTO don_ban (nguon, trang_thai, ma_ngoai, ten_khach, so_dien_thoai, dia_chi, ghi_chu, tam_tinh, giam_gia, tong_tien)
VALUES (N'ONLINE', N'CHO_XAC_NHAN', @ma, N'Nguyễn Văn A', N'0901234567', N'12 Lê Lợi, Quận 1', N'Ít đá', @gia * 2, 0, @gia * 2);
SET @don = SCOPE_IDENTITY();
INSERT INTO don_ban_ct (don_ban_id, san_pham_id, ten_san_pham, kich_co, so_luong, don_gia, ghi_chu)
VALUES (@don, @sp, @ten, NULL, 2, @gia, NULL);
INSERT INTO don_ban_nhat_ky (don_ban_id, nhan_vien_id, tu_trang_thai, den_trang_thai, ghi_chu)
VALUES (@don, NULL, NULL, N'CHO_XAC_NHAN', N'Khách đặt online');
COMMIT;
SELECT @don AS don_ban_id, @ma AS ma_ngoai;
GO
