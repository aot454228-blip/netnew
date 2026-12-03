# Highlands Coffee — 3 phân hệ WinForms

## Cài đặt và chạy
- Windows, Visual Studio 2022 (workload .NET desktop development), .NET 8 SDK, SQL Server. Restore NuGet (Microsoft.Data.SqlClient 5.2.2).
- Sao lưu cơ sở dữ liệu nếu dùng dữ liệu thật. Giải nén ZIP, mở `Highlands.sln` và Build Solution.
- Chạy `HighlandsBanHang` trước. Nhập máy chủ SQL Server và chọn HighlandsDB (Windows Authentication hoặc SQL Authentication). Tạo tài khoản quản lý ca lần đầu và tài khoản nhân viên nếu cần. Tùy chọn nạp menu mẫu nếu chưa có dữ liệu. Chương trình tự tạo các bảng còn thiếu.
- Chạy `HighlandsKhachHang` (Set as Startup Project > F5), kết nối đúng máy chủ và CSDL của Nhân viên. Tạo tài khoản khách hàng mới và đăng nhập. Ứng dụng tự tạo 3 bảng tài khoản khách, đánh giá, phản hồi; cũng có thể chạy `highlands-khachhang/sql/khach-hang.sql` trong HighlandsDB sau khi chạy script Nhân viên.
- `HighlandsWinForms` là phân hệ Quản lý gốc. Xem `highlands-winforms/DOC-TRUOC-KHI-MO.txt` và cấu hình kết nối của project này để dùng đúng HighlandsDB.
- Có thể chạy đồng thời 3 project (Visual Studio > Solution Properties > Multiple startup projects hoặc mở các exe đã build trong thư mục bin). Không cần đổi tên DB. Không lưu mật khẩu SQL trong mã nguồn.

## Nội dung bổ sung
- Nhân viên: giữ nghiệp vụ gốc (bán hàng, giỏ, thanh toán, đơn online, quản lý đơn, lịch sử giao dịch, đổi mật khẩu, quản lý tài khoản theo quyền, đăng xuất); đồng bộ màu đỏ #B30000, nền #F4F5F7 và màu chữ theo Quản lý; thêm mục Thông tin cá nhân ở menu tài khoản. Đơn online hiển thị phương thức thanh toán khách chọn và gợi ý phương thức khi thu tiền.
- Khách hàng: đăng ký/đăng nhập, thực đơn có ảnh và tìm kiếm không dấu, lọc danh mục, xem thông tin/chọn món, giỏ và size/topping/số lượng/mã giảm giá, địa chỉ nhận hàng, đặt hàng, chọn phương thức thanh toán, lịch sử và chi tiết đơn, tự làm mới trạng thái, hủy đơn chờ xác nhận, cập nhật hồ sơ/đổi mật khẩu, đánh giá món từ đơn hoàn thành và gửi phản hồi. Giao diện được tạo bằng code WinForms, dùng lại Theme và FormChonMon của Nhân viên; không có Designer kéo thả riêng cho các màn hình mới.
- Khách tạo đơn `ONLINE` ở trạng thái `CHO_XAC_NHAN`. Chỉ Nhân viên xác nhận đã thu tiền mới ghi doanh thu vào bảng gốc. Chuyển khoản chỉ là lựa chọn phương thức; chưa kết nối cổng thanh toán, QR ngân hàng hay giao vận. Đánh giá/phản hồi được lưu trong DB, chưa có màn hình quản lý phản hồi.
- Mật khẩu khách được băm PBKDF2 và khóa tạm thời sau 5 lần nhập sai; truy vấn tham số hóa, kiểm tra chủ đơn; đặt/hủy đơn trong transaction. Đây là kiến trúc desktop nội bộ/đồ án kết nối SQL trực tiếp, không phải kiến trúc triển khai công khai Internet (cần API máy chủ và quyền SQL tối thiểu trước khi triển khai thật).

## Kịch bản kiểm thử đề xuất (chưa thực thi)
1. Tạo 2 tài khoản khách A/B. Đăng nhập sai, đăng nhập đúng, thử tên trùng, cập nhật hồ sơ/đổi mật khẩu.
2. Quản lý thêm/sửa sản phẩm/size/topping/khuyến mãi; khách làm mới thực đơn. Tìm kiếm, chọn danh mục, thêm món, đổi số lượng, sửa size, xóa món. Thử mã đúng/sai/hết hạn và kiểm tra tổng.
3. Khách A đặt đơn; Nhân viên thấy đơn online, đúng món, địa chỉ, phương thức và tổng. Khách B không thấy đơn A.
4. Nhân viên xác nhận; khách thấy trạng thái sau khi làm mới; khách không còn quyền hủy. Nhân viên hoàn thành và thu tiền; Quản lý thấy doanh thu đúng một lần. Khách đánh giá được món đã mua; không đánh giá trùng dòng.
5. Tạo đơn mới, khách hủy khi còn chờ; Nhân viên thấy Đã hủy, không ghi doanh thu. Thử xác nhận/hủy đồng thời, bảo đảm chỉ một thao tác thành công.
6. Thử menu thay đổi giá trong lúc giỏ đang mở: đặt hàng phải báo cập nhật giá. Thử đổi giá khuyến mãi, lỗi mất kết nối, và đăng nhập lại.

## Giới hạn xác minh
Mã nguồn và cấu trúc ZIP/solution được kiểm tra tĩnh. Môi trường tạo bản này không có .NET SDK, Windows WinForms hoặc SQL Server nên chưa xác nhận build, bố cục giao diện khi chạy, migration và kiểm thử tích hợp. Cần thực hiện các kịch bản trên Visual Studio/SQL Server trước khi nộp hoặc dùng dữ liệu thật.

## Sửa lỗi đăng nhập trên CSDL cũ
Bản này bổ sung migration hai cột `sai` và `khoa_den` khi bảng `dbo.tai_khoan_kh` đã tồn tại. Khi chạy project Khách hàng, script nhúng tự bổ sung các cột thiếu nếu tài khoản SQL có quyền ALTER TABLE. Nếu không, quản trị viên chạy `Sua_Loi_Dang_Nhap_KhachHang.sql` trong SSMS trên đúng CSDL (sửa USE nếu tên CSDL khác). Không xóa bảng hoặc tài khoản. Chưa thực thi migration trên SQL Server thực tế.
