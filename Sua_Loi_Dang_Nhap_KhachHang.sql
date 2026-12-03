-- Chạy trên đúng máy chủ và CSDL mà HighlandsKhachHang đang kết nối.
USE [HighlandsDB];
GO
IF OBJECT_ID(N'dbo.tai_khoan_kh', N'U') IS NULL
    THROW 50001, N'Không tìm thấy bảng dbo.tai_khoan_kh trong CSDL này.', 1;
-- Nâng cấp bảng tài khoản khách đã tồn tại; giữ nguyên dữ liệu.
IF COL_LENGTH(N'dbo.tai_khoan_kh', N'sai') IS NULL
    ALTER TABLE dbo.tai_khoan_kh ADD sai INT NOT NULL DEFAULT (0) WITH VALUES;
IF COL_LENGTH(N'dbo.tai_khoan_kh', N'khoa_den') IS NULL
    ALTER TABLE dbo.tai_khoan_kh ADD khoa_den DATETIME2 NULL;
GO
SELECT name AS ten_cot, TYPE_NAME(user_type_id) AS kieu_du_lieu
FROM sys.columns
WHERE object_id = OBJECT_ID(N'dbo.tai_khoan_kh')
AND name IN (N'sai', N'khoa_den');
