# Highlands Coffee — ứng dụng tích hợp 3 phân hệ

Đồ án C# WinForms (.NET 8) và SQL Server. Một ứng dụng chính, ba module nghiệp vụ có thể chạy riêng khi có đầy đủ project phụ thuộc. Không phải ứng dụng chính thức của Highlands Coffee.

## Chạy bản tích hợp

Xem [hướng dẫn đăng nhập chung](HUONG-DAN-DANG-NHAP-CHUNG.md). Chạy `THIET-LAP-3-TAI-KHOAN.cmd` một lần để tạo/đặt lại tài khoản mẫu (xác nhận CSDL trước khi sửa); sau đó mở `Highlands.sln`, chọn `HighlandsApp` làm Startup Project và F5. Mặc định `MaiAnh\SQLEXPRESS`, `HighlandsDB`, Windows Authentication. Nhập tài khoản và mật khẩu; phân hệ tự xác định theo CSDL. Đăng xuất trở lại form chung. Không tự đặt lại mật khẩu khi chạy bình thường.

### SQL Server

Sử dụng lại database đang có; không cần xóa hay tạo lại. Sao lưu trước khi nâng cấp. Khi chạy, thư viện chung kiểm tra/cài bảng còn thiếu; phân hệ khách hàng giữ bản vá cột `sai`, `khoa_den`. Nếu user SQL thiếu quyền DDL, quản trị viên chạy `highlands-common/sql/cai-dat.sql`, `highlands-common/sql/dong-bo-don-cu.sql` và `highlands-khachhang/sql/khach-hang.sql` trên đúng DB trong SSMS (script đầu có CREATE/USE HighlandsDB, chỉnh nếu tên DB khác). Chỉ dùng menu mẫu trên môi trường thử nghiệm. Quản lý hiện dùng cùng kết nối với hai phân hệ còn lại, không còn chuỗi kết nối có mật khẩu cứng.

### Logo

Form đăng nhập chung bố cục một cột, tự căn giữa, nhãn tự xuống dòng và cuộn dọc khi thiếu chỗ; dùng chữ thương hiệu thay ảnh phóng to. Các phân hệ giữ tài nguyên logo nhúng và hỗ trợ chọn ảnh thay thế như trước.

## Quản lý kế thừa nghiệp vụ nhân viên

Đăng nhập `ql001` mở khung chung có cả Thống kê, Sản phẩm & Menu, Khuyến mãi và Bán hàng, Đơn online, Quản lý đơn hàng, Lịch sử giao dịch. Tài khoản quản lý giữ nguyên ID và quyền; không đăng nhập giả làm nhân viên. Giỏ hàng giữ trạng thái khi chuyển trang. Tài khoản `nv001` không được mở ba trang riêng của quản lý.

## Kiến trúc

```
Highlands.sln
├── highlands-app/        HighlandsApp        — đăng nhập chung, điều hướng
├── highlands-winforms/   HighlandsWinForms   — Quản lý
├── highlands-banhang/    HighlandsBanHang    — Nhân viên
├── highlands-khachhang/  HighlandsKhachHang  — Khách hàng
└── highlands-common/     HighlandsCommon     — thư viện dùng chung
```

Mỗi phân hệ tham chiếu `HighlandsCommon`. Phân hệ quản lý tham chiếu thêm `HighlandsBanHang` để dùng lại khung và các màn hình bán hàng; không sao chép logic nghiệp vụ. `HighlandsApp` tham chiếu cả ba phân hệ. Dùng chung DB và giữ namespace cũ trong thư viện để tương thích Designer. Có thể chạy riêng project phân hệ bằng Set as Startup Project, không cần `HighlandsApp`.

### Đưa lên GitHub sau này

Xem `TACH-PHAN-HE-GITHUB.md`. Đã chuẩn bị script xuất 3 thư mục độc lập. Không tự động đẩy code lên bất kỳ repo nào.

### Giới hạn

Chưa build/chạy WinForms trên Windows và chưa kiểm thử tích hợp với SQL Server của nhóm. Bản gộp là mã nguồn, không phải file exe đã biên dịch. Kiến trúc desktop truy cập SQL trực tiếp là mô hình đồ án/trusted LAN; không phát hành công khai như hệ thống mua hàng thực tế (cần API, kiểm soát quyền server và thanh toán thực tế). Thanh toán chuyển khoản vẫn là xác nhận thủ công như bản trước.
