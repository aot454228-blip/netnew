# Highlands Coffee — cập nhật giao diện Khách hàng

## Thay đổi
- `highlands-khachhang/Ui.cs`: đăng nhập hai cột đỏ/trắng, dùng LogoHelper (logo thật nếu có, chữ thương hiệu nếu không), ô nhập OBo, nút NutBam dùng chung với Nhân viên; hiện/ẩn mật khẩu, lỗi ngay trong form; đăng ký và các hộp thoại có tiêu đề và chân trang cố định, vùng nhập cuộn được.
- `highlands-khachhang/MainForm.cs`: sidebar có trạng thái đang chọn và số lượng giỏ, đầu trang và banner thực đơn, thẻ sản phẩm bo góc, hình ảnh/danh mục/giá, ô tìm kiếm và trạng thái không có kết quả, bảng dữ liệu dễ đọc, tổng tiền nổi bật, biểu mẫu hồ sơ và phản hồi.
- Không thay đổi SQL, DAL, mô hình dữ liệu, hoặc nghiệp vụ của hai phân hệ Nhân viên và Quản lý. Giữ bản vá cột `sai`, `khoa_den` của bản trước.

## Chạy
1. Giải nén vào thư mục mới, mở `Highlands.sln` trong Visual Studio 2022 có .NET 8 Desktop Development.
2. Chọn `HighlandsKhachHang` làm Startup Project, Build/Rebuild và F5.
3. Dùng cấu hình SQL Server cũ (nếu cần, sao chép ketnoi.config đã cấu hình từ bản đang chạy); không tạo lại/xóa CSDL hiện có. Xem `DOC-TRUOC-KHI-CHAY.md` và `Sua_Loi_Dang_Nhap_KhachHang.sql` nếu cần.
4. Kiểm tra đăng nhập/đăng ký, lọc thực đơn, thêm/sửa món, số lượng/mã giảm giá, đặt hàng, theo dõi đơn, hồ sơ, đánh giá; thử cả cửa sổ maximized và độ phân giải 1366x768.

## Giới hạn kiểm tra
Đã rà soát tĩnh thay đổi và so sánh các file còn lại với bản vá đăng nhập. Chưa build/chạy trên Windows, chưa kiểm tra DPI hoặc SQL Server thực tế. Ảnh sản phẩm dùng nguồn có sẵn trong hệ thống; nếu ảnh không có, thẻ hiển thị tên thương hiệu thay vì để khung trắng. Không bổ sung ảnh/logo bên ngoài.
