# Sửa chức năng đánh giá

Bản nền: Highlands_GitHub_1Repo_3PhanHe (giao diện cân đối). Chỉ thay đổi MainForm.cs và KhachDAL.cs của khách hàng; thêm tài liệu kiểm tra. Không sửa dữ liệu SQL hay thay đổi điều kiện nghiệp vụ.

- Nút đánh giá luôn bấm được; kiểm tra dòng đang chọn khi bấm. Tự chọn món đủ điều kiện đầu tiên. Có thể nhấp đúp dòng sản phẩm.
- Dùng hộp chọn 1–5 sao. Lưu trong giao dịch SQL, kiểm tra quyền sở hữu, trạng thái và chống trùng; đọc lại kết quả trước khi commit. Báo mã lỗi SQL nếu lưu không được.
- Kiểm thử: khách đặt món -> đăng xuất -> nhân viên xác nhận và hoàn thành/thu tiền đúng mã đơn -> đăng xuất -> khách đăng nhập lại -> Đánh giá & phản hồi -> Làm mới -> chọn món -> gửi -> kiểm tra số sao và nhận xét. Thử gửi lần hai phải bị từ chối; đơn chờ/hủy cũng không được đánh giá.
- Nếu vẫn lỗi, gửi ảnh thông báo, mã đơn và kết quả KIEM-TRA-DANH-GIA.sql (đổi @login cho đúng). Không sửa trạng thái đơn bằng SQL.
- Chưa chạy build .NET/WinForms hoặc SQL Server trong môi trường tạo bản vá; cần Rebuild Solution và thử trên Windows.
