# Bản vá build ứng dụng tích hợp

## Nguyên nhân đã xác định trong mã nguồn
`highlands-khachhang/MainForm.cs` sử dụng `FormChonMon`, nhưng trước đó form chỉ nằm trong `HighlandsBanHang`. Khách hàng chỉ tham chiếu `HighlandsCommon`. Điều này gây lỗi không tìm thấy kiểu và kéo theo lỗi CS0006 ở ứng dụng chính.

## Thay đổi
- Chuyển `FormChonMon.cs` và `FormChonMon.Designer.cs` từ `highlands-banhang/Forms` sang `highlands-common/Forms`.
- Chuyển khai báo Designer sang `HighlandsCommon.csproj`, giữ nguyên namespace `HighlandsBanHang.Forms` và nghiệp vụ.
- Giữ kiến trúc độc lập: mỗi phân hệ chỉ phụ thuộc common. Không sửa SQL hoặc giao diện.

## Chạy trên Windows
1. Giải nén vào thư mục mới (không ghi đè bản cũ).
2. Mở `Highlands.sln` bằng Visual Studio 2022 có workload .NET desktop development và .NET 8 SDK.
3. Chọn `HighlandsApp` làm Startup Project.
4. Chọn Build > Rebuild Solution. Nếu còn lỗi, mở View > Error List, lọc Build Only, gửi lỗi đầu tiên không phải CS0006.
5. Nếu build thành công, nhấn F5. Dùng lại HighlandsDB hiện có.

Đã kiểm tra tĩnh đường dẫn tham chiếu project, khai báo Designer và tính toàn vẹn các ZIP. Chưa build bằng .NET SDK do môi trường không có SDK và không kết nối được NuGet.
