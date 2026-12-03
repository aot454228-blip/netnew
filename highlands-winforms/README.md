# HighlandsWinForms - giao diện giống bản Java (Windows Forms + SQL Server)

Cùng database HighlandsDB với bản Java. Dữ liệu lấy trực tiếp từ DB qua ADO.NET (thư mục Data/).

## Chạy
1. Visual Studio 2022 (workload ".NET desktop development"), mở HighlandsWinForms.csproj.
2. F5, nhập cấu hình kết nối chung nếu cần; không ghi mật khẩu vào mã nguồn.
3. Đăng nhập bằng tài khoản `QUAN_LY` trong `tai_khoan_nv`. Lần đầu có thể thiết lập tài khoản quản lý tại máy của người phụ trách. Thư viện `../highlands-common` tự cài bảng còn thiếu. Dữ liệu thống kê mẫu: `sql/du-lieu-thong-ke-mau.sql` (chỉ chạy trên CSDL thử nghiệm).

## Giao diện (khớp admin.css / các trang HTML của Java)
- FormChinh: thanh đỏ #a6192e + sidebar (Thống kê / Sản phẩm & Menu / Khuyến mãi) + vùng nội dung.
- Các trang (đều là Form, bấm đúp trong Solution Explorer là hiện khung kéo thả có sẵn bảng):
  - `FormQuanLySanPham`: 3 tab Sản phẩm / Danh mục / Topping, phân trang 10 dòng, nhãn Hot.
  - `FormQuanLyKhuyenMai`: quản lý khuyến mãi.
  - `FormThongKe`: thống kê doanh thu và sản phẩm bán chạy.
  - `FormChinh`: khung chính (thanh đỏ + menu trái), nhúng các trang trên vào vùng nội dung.
- Các hộp thoại thêm/sửa, mỗi chức năng một form:
  - `FormThemSuaSanPham`, `FormThemSuaDanhMuc`, `FormThemSuaTopping`, `FormThemSuaKhuyenMai`.
- Mọi file đều có .Designer.cs => mở Design view, kéo thả/chỉnh bình thường.
- Control tự vẽ (Controls.cs): CardPanel, NutBam, ThanhThongBao, KhungAnh -> Build xong sẽ có trong Toolbox.
- Theme.cs: màu, vẽ badge/icon, kiểu bảng.

## Ảnh
DB lưu "/images/xxx.jpg". Tool tìm: file đầy đủ -> <thư mục exe>\wwwroot\images\... -> http://localhost:8080 (Theme.DiaChiAnh, bản Java đang chạy). Không có thì hiện "Chưa có ảnh".

## Ghi chú độ bền (đã thêm)
- Chuỗi kết nối có `Connect Timeout=5`: SQL Server tắt thì báo lỗi sau 5 giây, không treo 15 giây.
- `sql/tao-bang.sql` có thêm UNIQUE cho: danh_muc.ten, topping.ten, khuyen_mai.ma (chỉ khi có mã), san_pham(ten, danh_muc_id). Chạy lại file này trên DB cũ cũng được; dữ liệu đang trùng thì chỉ in cảnh báo.
- `Database.ThucThi` đổi lỗi UNIQUE (2601/2627) thành thông báo tiếng Việt; `ToppingDAL.Xoa` bắt lỗi khóa ngoại 547 giống `SanPhamDAL.Xoa`.

## Bản quản lý kế thừa chức năng nhân viên

Project tham chiếu thêm `../highlands-banhang/HighlandsBanHang.csproj`; cần giữ project này khi chạy riêng. `FormChinh.TaoKhungKeThua()` tạo khung dùng chung có đầy đủ chức năng quản lý và bán hàng.
