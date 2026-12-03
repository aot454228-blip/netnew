# Bản vá đánh giá và logo

Không cần xóa HighlandsDB. Dùng bản ZIP trong thư mục mới. Không thay đổi các nghiệp vụ khác.

## Kiểm thử đánh giá
1. Đăng nhập Khách hàng, đặt món online.
2. Đăng xuất, đăng nhập Nhân viên, vào Đơn online, xác nhận và hoàn thành đơn (thu tiền).
3. Đăng nhập lại đúng tài khoản khách, mở Đánh giá & phản hồi, chọn Làm mới.
4. Chọn dòng Có thể đánh giá, bấm Đánh giá món đã mua, chọn 1–5 sao, nhập nhận xét tùy chọn và gửi.
5. Dòng chuyển sang Đã đánh giá, hiển thị số sao và nhận xét. Không cho gửi trùng hoặc đánh giá đơn chưa hoàn thành, đơn hủy hoặc đơn của người khác.
6. Thử Gửi phản hồi độc lập.

## Logo
Nguồn chính thức (ảnh đỏ/trắng): https://help.highlandscoffee.com.vn/hc/theming_assets/01KPZ78970RCVEW3PTKYQ8X5KH

Ảnh chưa được nhúng sẵn vì môi trường tạo bản vá không tải được file. Có hai cách:
- Tải ảnh bằng trình duyệt, chạy CHON-LOGO.cmd để đưa file vào highlands-common/wwwroot/branding/logo.png rồi Rebuild.
- Trong app, tại màn hình đăng nhập chung, bấm Chọn ảnh logo Highlands. Logo được lưu cục bộ trên máy; script đóng gói sẽ lấy ảnh này.

TAO-BAN-DI-THI.cmd sẽ yêu cầu logo hợp lệ trước khi publish, ưu tiên ảnh đã chọn trên máy; nếu không tải tự động được sẽ yêu cầu chọn file. Logo được sao chép vào thư mục publish. Khi chuyển máy, giữ nguyên toàn bộ BAN-DI-THI.zip, không chỉ file EXE. Nếu có logo cũ do người dùng chọn trên máy đích, chọn lại logo đúng trên màn hình đăng nhập.

Không có .NET SDK/SQL Server để build và chạy thử trong môi trường tạo bản vá. Cần chạy thử trên Windows trước khi thi. Ba phân hệ vẫn nằm trong project riêng và dùng chung HighlandsCommon. Logo thuộc Highlands Coffee; sử dụng trong đồ án, kiểm tra quyền khi phân phối công khai.
