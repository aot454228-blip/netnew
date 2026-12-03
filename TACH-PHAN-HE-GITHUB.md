# Tách riêng 3 phân hệ để đẩy lên GitHub

Giữ `Highlands.sln` là bản tích hợp chính. Nếu cần 3 repository riêng, chạy từ thư mục gốc:

```powershell
powershell -ExecutionPolicy Bypass -File .\tools\Xuat-3-PhanHe.ps1
```

Script tạo `exports/Highlands-QuanLy`, `exports/Highlands-NhanVien`, `exports/Highlands-KhachHang`. Mỗi thư mục chứa project nghiệp vụ tương ứng, `highlands-common` và solution riêng. Có thể mở solution và chạy F5 độc lập; riêng bản quản lý cần kèm project bán hàng vì dùng chung nghiệp vụ nhân viên. Các thư mục xuất là bản sao tại thời điểm chạy, không tự đồng bộ. Nếu sửa phần common, sửa tại repo tích hợp rồi xuất lại hoặc đồng bộ bằng Git có kiểm soát.

| Repo gợi ý | Project chính | Project kèm theo |
|---|---|---|
| Highlands-QuanLy | highlands-winforms | highlands-common, highlands-banhang |
| Highlands-NhanVien | highlands-banhang | highlands-common |
| Highlands-KhachHang | highlands-khachhang | highlands-common |

Mỗi thành viên mở đúng thư mục repo, kiểm tra `.gitignore`, chạy build và kiểm tra diff trước khi commit. Tạo repo trống trên GitHub rồi chạy tại thư mục đó:

```bash
git init -b main
git add .
git commit -m "Initial module source"
git remote add origin https://github.com/<TEN_NHOM>/<TEN_REPO>.git
git push -u origin main
```

Thay placeholder bằng URL repo của nhóm. Không đưa mật khẩu, file backup DB, `.vs`, `bin`, `obj`, dữ liệu cá nhân hoặc logo không được phép phân phối lên repo. `ketnoi.config` mẫu không chứa mật khẩu; cấu hình thực tế đặt trong output hoặc qua biến môi trường. Dữ liệu SQL thực tế không nằm trong các repo.

Khi nhóm sửa nghiệp vụ riêng, chỉ đưa thay đổi của thư mục phân hệ về bản tích hợp; phần `highlands-common` cần thống nhất phiên bản và tích hợp một lần. Bản sao `highlands-banhang` trong repo quản lý cần cập nhật từ cùng nguồn với repo nhân viên. Nếu sau này muốn tránh bản sao thư viện chung ở 3 repo, dùng repo thư viện riêng làm submodule hoặc package NuGet nội bộ (chưa thiết lập trong bản này).
