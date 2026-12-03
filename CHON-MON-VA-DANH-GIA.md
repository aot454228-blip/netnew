# Cập nhật ảnh chọn món và nút đánh giá

Bản này dựa trên Highlands_App_AnhGioHang_ThanhToan.zip. Giữ nguyên SQL, nghiệp vụ đặt hàng và bản sửa lưu đánh giá lần 2.

- Form chọn món dùng chung: ảnh sản phẩm nằm bên phải size/topping; khi đổi size, nhãn dưới ảnh thay đổi. Dữ liệu hiện chỉ lưu một ảnh trên mỗi sản phẩm, vì vậy các size dùng cùng ảnh. Ảnh tải qua AnhLoader; nếu không tìm thấy ảnh, hiển thị thông báo thay thế.
- Khách hàng > Đánh giá & phản hồi: mỗi dòng đủ điều kiện có nút Đánh giá, bấm một lần để mở form số sao/nhận xét. Không cần chọn dòng trước hoặc nhấp đúp. Món đã đánh giá, đơn hủy/chưa hoàn thành không có nút. Gửi phản hồi chung vẫn là nút riêng.
- Không sửa KhachDAL hoặc dữ liệu SQL. Phân hệ Nhân viên dùng chung FormChonMon nên cũng có ảnh khi chọn món.

## Kiểm thử trên Windows
1. Mở Highlands.sln, Restore NuGet Packages, Rebuild Solution, chạy HighlandsApp.
2. Khách hàng vào thực đơn, chọn món có ảnh, đổi size, topping, số lượng; kiểm tra ảnh, nhãn size, thành tiền; thêm giỏ, sửa món, kiểm tra ảnh giỏ và thanh toán.
3. Kiểm tra món không có ảnh và món không có size/topping: form vẫn mở, thêm giỏ bình thường.
4. Đặt đơn online gồm ít nhất hai món. Nhân viên hoàn thành/thu tiền. Khách hàng vào Đánh giá & phản hồi, bấm Làm mới. Bấm nút Đánh giá của món thứ hai mà không chọn dòng trước; kiểm tra đúng tên món và mã đơn, gửi số sao và nhận xét. Kiểm tra dòng vừa đánh giá mất nút, dòng còn lại vẫn có nút. Thử sắp xếp bảng và đánh giá đúng món.
5. Kiểm tra đơn đang chờ/đã hủy không có nút đánh giá. Kiểm tra Gửi phản hồi chung.

Chỉ kiểm tra tĩnh và đóng gói ở môi trường hiện tại; chưa build/chạy WinForms hoặc SQL Server trên Windows.
