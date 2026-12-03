# Bản cân đối giao diện Highlands

Dựa trên Highlands_DiThi_SuaDanhGia_Logo.zip. Không thay đổi truy vấn SQL, cơ chế phân quyền, đặt hàng, thanh toán, đánh giá hay cấu trúc cơ sở dữ liệu.

- Đăng nhập chung và đăng nhập Khách hàng riêng: hai cột có thể thay đổi kích thước; lề và chiều rộng ô nhập được cân chỉnh; phần nhập có thanh cuộn khi chiều cao hạn chế.
- Khách hàng: tiêu đề và lời chào có vùng riêng; thẻ sản phẩm có kích thước đồng đều, số cột phụ thuộc chiều rộng; bộ lọc có thể xuống dòng; giỏ hàng điều chỉnh tỷ lệ cột; hộp nhập và hồ sơ căn giữa.
- Nhân viên: tiêu đề, thông báo và đồng hồ có vùng riêng; giữ màn hình bán hàng gốc.
- Quản lý: mặc định mở toàn màn hình, tiêu đề dài được rút gọn.
- Logo: giữ cơ chế chọn ảnh và đóng gói của bản trước; không nhúng thêm ảnh chính thức.

## Chạy
Giải nén vào thư mục mới, mở Highlands.sln, chọn HighlandsApp làm Startup Project, Restore NuGet Packages, Rebuild Solution, F5. Để tạo bản Windows x64 mang đi thi, chạy TAO-BAN-DI-THI.cmd sau khi đã chọn logo.

## Kiểm tra trên Windows
Thử ở 1366×768 và 1920×1080, tỷ lệ Windows 100% và 125%; đổi kích thước cửa sổ đăng nhập; mở menu, giỏ, hồ sơ, đánh giá; đăng nhập cả ba vai trò. Chưa kiểm chứng bằng .NET SDK hay giao diện thực tế trong môi trường tạo ZIP. Không xóa bản trước đã chạy được.

## GitHub
Xuất riêng ba phân hệ bằng tools/Xuat-3-PhanHe.ps1. Thư viện highlands-common và NuGet.Config đi kèm mỗi phân hệ.
