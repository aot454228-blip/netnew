# HighlandsBanHang – Nhân viên bán hàng (WinForms + SQL Server)

Phân hệ **Nhân viên** của Highlands Coffee, chạy độc lập với phân hệ Quản lý, tham chiếu thư viện `../highlands-common`. Dùng chung CSDL `HighlandsDB`.

## Chạy
1. Mở `Highlands.sln`, chọn **highlands-banhang** → *Set as Startup Project* → F5.
2. Lần đầu: nhập máy chủ/CSDL (Windows Authentication mặc định). Chương trình tự tạo bảng còn thiếu.
3. Lần đầu chưa có tài khoản: tạo tài khoản **Quản lý ca** (không có mật khẩu mặc định). Quản lý ca tạo tiếp tài khoản nhân viên ở thẻ nhân viên (góc dưới sidebar) → *Quản lý nhân viên*.

## Mật khẩu – không nằm trong code
- SQL Server: Windows Authentication, hoặc nhập mật khẩu SQL khi chạy / biến môi trường `HIGHLANDS_DB_PASSWORD` / `HIGHLANDS_DB_CONNECTION`. `ketnoi.config` không lưu mật khẩu.
- Tài khoản nhân viên: băm PBKDF2-SHA256 (120.000 vòng, salt riêng), khóa 5 phút sau 5 lần sai.

## Chức năng (sidebar)
- **Bán hàng**: chọn món, size S/M/L, topping, ghi chú, khuyến mãi; thêm/sửa số lượng/xóa; kiểm tra lại giá khi thanh toán; *Lưu đơn tạm*; menu tự cập nhật khi Quản lý đổi sản phẩm/giá/khuyến mãi.
- **Đơn online**: danh sách đơn khách đặt (Chờ xác nhận → Đã xác nhận → Hoàn thành | Đã hủy), thông tin khách, món, tổng tiền; xác nhận, thu tiền & hoàn thành, hủy; huy hiệu số đơn chờ.
- **Quản lý đơn hàng**: tìm theo mã đơn/tên/SĐT, lọc ngày/trạng thái/nguồn, xem chi tiết; chỉ sửa/hủy đơn *chưa thanh toán* (của mình; Quản lý ca: mọi đơn); đơn đã thanh toán chỉ xem/in lại.
- **Lịch sử giao dịch**: đơn đã thu tiền theo ngày thu, phương thức, nguồn; tổng hợp; in lại hóa đơn.
- **Đăng xuất**; tên nhân viên hiển thị ở sidebar; mỗi đơn ghi nhân viên tạo và nhân viên thu tiền.
- Thanh toán: tiền mặt (tiền khách đưa, tiền thừa) và chuyển khoản; phải bấm *Xác nhận đã thu tiền* mới hoàn thành đơn.
- Phím tắt: F9 thanh toán, F3 tìm.

## Phân quyền
`NHAN_VIEN`: bán hàng, xem đơn, sửa/hủy đơn của mình, xử lý đơn online, in hóa đơn. `QUAN_LY` (quản lý ca): thêm quyền sửa/hủy đơn bất kỳ và quản lý tài khoản nhân viên. Kiểm tra ở cả giao diện lẫn lớp dữ liệu.

## Tương thích với Quản lý (doanh thu)
Thống kê của Quản lý cộng thẳng `don_hang`/`chi_tiet_don_hang` (không lọc trạng thái). Vì vậy chương trình này **chỉ ghi các bảng đó đúng một lần, lúc thu tiền**, cùng transaction với việc đổi trạng thái (khóa dòng + chỉ mục duy nhất `UX_don_ban_don_hang`). Đơn chưa thanh toán / online chờ / đã hủy chỉ nằm ở `don_ban*` nên không vào doanh thu. Đối soát: `sql/doi-soat-doanh-thu.sql`.

## Thay đổi CSDL (an toàn, chỉ thêm, chạy lặp được)
Bảng mới: `tai_khoan_nv` (tài khoản nhân viên bán hàng; không dùng lại bảng `nhan_vien` nếu CSDL đã có), `don_ban`, `don_ban_ct`, `don_ban_topping`, `don_ban_nhat_ky` (+ chỉ mục). `../highlands-common/sql/dong-bo-don-cu.sql` chép các đơn đã bán trước đây vào sổ đơn (không sửa/xóa `don_hang`). Không động tới bảng của Quản lý, không có khóa ngoại tới `san_pham`/`topping` (Quản lý xóa món không bị chặn).

## Logo
Đặt logo chính thức vào `../highlands-common/wwwroot/branding/` (xem `README.txt` trong đó). Chưa có thì hiện chữ thương hiệu.

## Tích hợp phân hệ Khách hàng
Xem `TICH-HOP-KHACH-HANG.md`.
