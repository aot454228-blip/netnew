# Highlands Coffee — demo Git 3 phân hệ

Đồ án C# WinForms (.NET 8), ADO.NET, SQL Server. Không phải ứng dụng chính thức của Highlands Coffee.

## Tải mã nguồn từng phần

| Nhánh demo | Thư mục cần lấy |
|---|---|
| main | highlands-common, highlands-app, Highlands.sln, NuGet.Config, .gitignore, README.md |
| nhan-vien | highlands-banhang |
| quan-ly | highlands-winforms |
| khach-hang | highlands-khachhang |

Mỗi nhánh nghiệp vụ có phần chung để tham chiếu; chỉ chép thư mục nghiệp vụ của mình vào repo chính, không chép đè phần chung hay tạo thêm thư mục lồng. Quản lý phụ thuộc Nhân viên; app chung tham chiếu cả ba. Main demo hiện là bộ khung, chưa đủ project để build toàn solution.

## Đưa lên repo chính

Nhóm trưởng tạo repo mới, mời thành viên có quyền ghi, đưa phần chung từ main demo vào main chính một lần. Mỗi người tải ZIP nhánh demo tương ứng, giải nén riêng, clone repo chính, tạo nhánh từ main chính, chép đúng thư mục nghiệp vụ vào gốc repo clone, commit bằng tên và email Git của chính mình và push nhánh. Không push trực tiếp lịch sử demo sang repo chính nếu muốn ghi nhận việc nhập source riêng. Không tạo lịch sử giả.

Ví dụ nhân viên (trong repo chính đã clone):

```powershell
git switch main
git pull --ff-only origin main
git switch -c nhan-vien
# Chép highlands-banhang từ ZIP đã giải nén vào gốc repo.
git add -- highlands-banhang
git diff --cached --stat
git commit -m "Them phan he nhan vien"
git push -u origin nhan-vien
```

Hai người còn lại thay tên nhánh và thư mục tương ứng. Tạo Pull Request vào main; merge Nhân viên, Quản lý, Khách hàng, giữ commit gốc. Sau khi đủ năm project, main có thể build solution.

## Chạy

Windows, Visual Studio 2022 với .NET desktop development, .NET 8 SDK, SQL Server. Mở Highlands.sln, restore NuGet, đặt HighlandsApp làm Startup Project, Rebuild Solution, F5. Chọn đúng SQL Server và HighlandsDB. Cấu hình mẫu tại highlands-common/ketnoi.config (localhost\\SQLEXPRESS, Windows Authentication); không commit thông tin kết nối cá nhân hay mật khẩu SQL.

Nếu cần tạo/đặt lại tài khoản demo trên CSDL thử nghiệm, chạy:

```powershell
dotnet run --project .\highlands-app\HighlandsApp.csproj -- --setup-demo-accounts
```

Xác nhận đúng server/database; thao tác có thể đổi mật khẩu và vai trò tài khoản mẫu. ql001 / nv001 / kh001, mật khẩu demo chung 12345678. Không dùng cho dữ liệu thật. Không reset DB. Sao lưu DB trước nâng cấp. Script SQL nằm trong thư mục sql của các project. Nếu thiếu quyền DDL, nhờ quản trị viên xem và chạy các script cài đặt phù hợp trên đúng CSDL; menu mẫu chỉ dùng thử nghiệm.

Quản lý dùng lại khung Nhân viên; cả ba dùng chung SQL Server. Kiểm tra đăng nhập, phân quyền, khách đặt đơn, nhân viên thu tiền, quản lý xem doanh thu, trạng thái đơn và đánh giá. Chuyển khoản chỉ là phương thức được chọn, chưa có cổng thanh toán.

Không commit bin, obj, .vs, exports, file backup, bí mật. Kiến trúc kết nối SQL trực tiếp chỉ phù hợp đồ án/mạng tin cậy. Logo dùng cho đồ án, kiểm tra quyền phân phối. Chưa xác nhận build WinForms và SQL Server trên Windows trong môi trường demo.
