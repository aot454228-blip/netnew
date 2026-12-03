# Bản cuối — Highlands Coffee .NET

## Chạy lần đầu trên máy đang dùng MaiAnh\SQLEXPRESS
1. Giải nén toàn bộ ZIP vào thư mục mới. Đóng ứng dụng cũ.
2. Nhấp đúp `THIET-LAP-3-TAI-KHOAN.cmd` (cần .NET 8 SDK và NuGet restore). Công cụ mở kết nối mặc định `MaiAnh\SQLEXPRESS`, `HighlandsDB`, Windows Authentication. Nếu hiện hộp thoại kết nối, chọn đúng SQL Server như trong SSMS.
3. Xác nhận máy chủ và CSDL trong hộp thoại thiết lập rồi chọn Yes. Công cụ tạo hoặc đặt lại 3 tài khoản mẫu, sửa vai trò và kiểm tra bằng chính hàm xác thực của ứng dụng. Sau khi hiện thông báo thành công, bấm OK để đăng nhập.
4. Các lần sau mở `Highlands.sln` trong Visual Studio 2022, đặt `HighlandsApp` làm Startup Project, Rebuild Solution rồi F5. Không chạy lại công cụ thiết lập trừ khi thực sự cần đặt lại mật khẩu mẫu.

| Phân hệ | Tài khoản | Mật khẩu |
|---|---|---|
| Quản lý | ql001 | 12345678 |
| Nhân viên | nv001 | 12345678 |
| Khách hàng | kh001 | 12345678 |

Nếu công cụ không chạy: mở app đến màn hình đăng nhập rồi đóng, chọn HighlandsDB trong SSMS và chạy `TAO-3-TAI-KHOAN-MAU.sql` trên đúng server. Sau đó F5 lại.

Mật khẩu chung chỉ phục vụ bài tập lớn. Thiết lập là thao tác chủ động, không tự reset khi chạy app. Không xóa dữ liệu, giữ nguyên ID tài khoản đang có (nv001 được sửa vai trò từ QUAN_LY sang NHAN_VIEN; lịch sử vẫn gắn ID cũ). Khách hàng mới dùng số điện thoại/địa chỉ mẫu, có thể sửa trong hồ sơ. Nếu tên mẫu bị trùng giữa hai bảng thì dừng, không xóa tài khoản. Nếu đổi máy, cập nhật ketnoi.config hoặc chọn server ở hộp thoại kết nối. Biến môi trường HIGHLANDS_DB_CONNECTION nếu có sẽ được ưu tiên.

Đăng nhập chung xác thực qua CSDL, tự mở đúng phân hệ. Logo ảnh lớn và icon trên form đăng nhập được bỏ; dùng chữ thương hiệu. Bố cục đăng nhập mới một cột, tự căn giữa và cuộn dọc khi thiếu chiều cao. Quản lý dùng chung khung bán hàng, có đủ ba trang quản lý riêng và bốn trang nghiệp vụ nhân viên. Nhân viên và khách hàng giữ nguyên nghiệp vụ. Chưa build/chạy WinForms và SQL Server thật trong môi trường đóng gói; đã kiểm tra hash, cấu trúc dự án và ZIP.
