# Ảnh sản phẩm trong giỏ hàng và thanh toán

Bản cập nhật dựa trên Highlands_App_SuaDanhGia_Lan2. Chỉ thay đổi `highlands-khachhang/MainForm.cs` và `highlands-khachhang/Ui.cs`.

- Giỏ hàng: cột Hình ảnh, ảnh thu nhỏ theo từng dòng món; sửa món, tăng giảm số lượng, xóa, áp mã và tính tiền giữ nguyên.
- Đặt hàng: bảng tóm tắt có ảnh, tên món, tùy chọn, số lượng và thành tiền; thông tin giao hàng và phương thức thanh toán ở bên cạnh, tự xếp dọc ở cửa sổ hẹp.
- Tải ảnh từ cùng đường dẫn `SanPham.HinhAnh` như thực đơn qua `AnhLoader`. Ảnh chưa có hoặc không tải được hiển thị biểu tượng cốc và chữ Chưa có ảnh. Không thêm ảnh sản phẩm giả hay QR thanh toán.
- Không đổi SQL, logo, đánh giá, phân quyền hay cấu trúc project.

## Kiểm tra trên Windows
1. Restore NuGet Packages, Rebuild Solution và chạy HighlandsApp.
2. Đăng nhập khách hàng, thêm hai món khác nhau có ảnh (và một món chưa có ảnh nếu có).
3. Kiểm tra ảnh, size/topping, số lượng, giá; tăng giảm, sửa và xóa đúng dòng.
4. Áp mã giảm giá nếu có, bấm Đặt hàng. So sánh ảnh và tổng tiền với giỏ, thu nhỏ cửa sổ, cuộn nếu cần.
5. Quay lại, xác nhận đặt hàng, kiểm tra đơn ở phân hệ Nhân viên.

Ảnh cần tồn tại tại đường dẫn đã cấu hình trong dữ liệu hoặc wwwroot của ứng dụng. Các ảnh đi kèm bản trước được giữ lại. Không cần tạo lại cơ sở dữ liệu. Chưa kiểm thử WinForms thực tế do môi trường không có .NET SDK/Windows.
