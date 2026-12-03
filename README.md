# Highlands Coffee — Ứng dụng quản lý bán hàng

Bài tập lớn C# WinForms (.NET 8), ADO.NET và SQL Server. Một ứng dụng đăng nhập chung cho Quản lý, Nhân viên và Khách hàng. Đây là đồ án, không phải ứng dụng chính thức của Highlands Coffee.

## Cấu trúc

| Project | Chức năng |
| --- | --- |
| highlands-app | Khởi động, đăng nhập chung, điều hướng theo quyền |
| highlands-common | Kết nối SQL, mô hình, nghiệp vụ và giao diện dùng chung |
| highlands-winforms | Quản lý sản phẩm, danh mục, topping, khuyến mãi, thống kê doanh thu |
| highlands-banhang | Bán tại quầy, đơn online, thanh toán, hóa đơn và lịch sử giao dịch |
| highlands-khachhang | Tài khoản, thực đơn, giỏ hàng, đặt hàng, lịch sử, đánh giá và phản hồi |

Quản lý tham chiếu Nhân viên để dùng lại chức năng bán hàng, giữ đúng quyền và ID tài khoản; cả ba dùng chung HighlandsDB. Không sao chép project Nhân viên vào thư mục Quản lý.

## Cài đặt và chạy

1. Dùng Windows, Visual Studio 2022 trở lên với workload .NET desktop development, .NET 8 SDK và SQL Server. Cần đủ năm project ở trên; các nhánh nghiệp vụ riêng trong giai đoạn demo chưa phải bản tích hợp đầy đủ.
2. Mở `Highlands.sln`, restore NuGet, chọn `HighlandsApp` làm Startup Project và Rebuild Solution.
3. Cấu hình máy chủ SQL thực tế trong `highlands-common/ketnoi.config` hoặc hộp thoại kết nối. Mẫu là `localhost\SQLEXPRESS`, database `HighlandsDB`, Windows Authentication. Không lưu mật khẩu SQL vào Git. Có thể dùng biến môi trường HIGHLANDS_DB_CONNECTION hoặc HIGHLANDS_DB_PASSWORD theo cơ chế hiện có.
4. Nhấn F5. Đăng nhập bằng tài khoản có sẵn hoặc dùng công cụ thiết lập tài khoản demo trên CSDL thử nghiệm. Đăng xuất quay về màn hình đăng nhập chung.

### Cơ sở dữ liệu

Sao lưu trước khi nâng cấp. Ứng dụng kiểm tra/cài bảng còn thiếu; không cần reset DB. Nếu thiếu quyền DDL, nhờ quản trị viên kiểm tra và chạy các script trong đúng CSDL: `highlands-common/sql/cai-dat.sql`, `highlands-common/sql/dong-bo-don-cu.sql`, `highlands-khachhang/sql/khach-hang.sql`. Xem nội dung CREATE/USE trước khi chạy. Chỉ dùng menu/dữ liệu mẫu trên CSDL thử nghiệm.

`tools/sql/Sua_Loi_Dang_Nhap_KhachHang.sql` là script nâng cấp cột sai và khoa_den cho bảng tài khoản khách cũ. `tools/sql/KIEM-TRA-DANH-GIA.sql` dùng đối chiếu trạng thái đánh giá, chỉ đọc dữ liệu. Script đối soát doanh thu nằm trong highlands-banhang/sql.

### Tài khoản demo

Chạy `tools/THIET-LAP-3-TAI-KHOAN.cmd` nếu cần tạo hoặc đặt lại ql001, nv001 và kh001 trên CSDL thử nghiệm; xác nhận đúng máy chủ/database trước khi đồng ý. Mật khẩu demo chung: 12345678. Không dùng mật khẩu này cho dữ liệu thật. Công cụ có thể đặt lại mật khẩu/vai trò tài khoản mẫu đang tồn tại; không tự chạy khi khởi động bình thường. `highlands-app/sql/TAO-3-TAI-KHOAN-MAU.sql` được nhúng vào app, không xóa.

## Đóng gói và tài nguyên

- `tools/TAO-BAN-DI-THI.cmd`: publish Windows x64 self-contained; xem `tools/HUONG-DAN-MAY-THI.txt`. SQL Server và dữ liệu không đi kèm bản publish.
- `tools/CHON-LOGO.cmd`: chọn ảnh logo thay thế; tài nguyên hiện tại nằm trong highlands-common/wwwroot. Không mặc nhiên có quyền phân phối logo thương hiệu.
- Không đưa bin, obj, .vs, exports, file backup DB hoặc cấu hình chứa bí mật lên GitHub.

## Phân công Git

| Nhánh | Thư mục phụ trách |
| --- | --- |
| quan-ly | highlands-winforms |
| nhan-vien | highlands-banhang |
| khach-hang | highlands-khachhang |
| main | App, Common, solution và bản tích hợp |

Mỗi thành viên commit công việc thật của mình rồi tạo Pull Request vào main. Phần dùng chung thống nhất trước khi sửa. Không đưa ba bản exports vào cùng repo.

Nếu cần xuất ba bản chạy riêng từ source tích hợp đủ project, chạy tại thư mục gốc:

```powershell
powershell -ExecutionPolicy Bypass -File .\tools\Xuat-3-PhanHe.ps1
```

Quản lý cần cả Nhân viên và Common; hai bản còn lại cần Common. Các bản export là snapshot, không tự đồng bộ.

## Kiểm thử trước khi nộp

- Build toàn bộ solution; đăng nhập/đăng xuất cả ba vai trò, kiểm tra giới hạn quyền.
- Quản lý sửa thực đơn/khuyến mãi; Nhân viên và Khách hàng làm mới và kiểm tra giá.
- Khách đặt đơn, Nhân viên nhận đúng thông tin và thu tiền; Khách thấy trạng thái mới, Quản lý nhận doanh thu đúng một lần.
- Kiểm tra hủy đơn đang chờ, quyền sở hữu đơn, đánh giá món đã mua và chống đánh giá trùng.
- Kiểm tra giao diện, đường dẫn ảnh và bản publish trên máy Windows thực tế.

Kiến trúc desktop kết nối SQL trực tiếp chỉ phù hợp môi trường đồ án/trusted LAN. Chuyển khoản là phương thức do người dùng chọn, chưa tích hợp cổng thanh toán. Việc dọn tài liệu Git không thay đổi nghiệp vụ; build và SQL thực tế cần được kiểm thử trên Windows.
