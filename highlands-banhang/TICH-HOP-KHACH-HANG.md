# Tích hợp phân hệ Khách hàng ↔ Nhân viên bán hàng

Phân hệ Khách hàng nằm trong `../highlands-khachhang`. Mã nguồn đã triển khai theo hợp đồng dữ liệu dưới đây, chưa chạy kiểm thử tích hợp trên Windows/SQL Server.
Hai phân hệ trao đổi qua SQL Server `HighlandsDB`, không gọi trực tiếp nhau.

## Khách hàng GHI (khi khách đặt hàng) – trong một transaction
1. `don_ban`: `nguon='ONLINE'`, `trang_thai='CHO_XAC_NHAN'`, `ma_ngoai` = mã đơn bên web (duy nhất, chống tạo trùng),
   `khach_hang_id` (tham chiếu mềm), `ten_khach`, `so_dien_thoai`, `dia_chi`, `ghi_chu`, `tam_tinh`, `giam_gia`, `tong_tien`, `ngay_tao`.
2. `don_ban_ct`: mỗi dòng món (`don_ban_id`, `san_pham_id`, `ten_san_pham`, `kich_co`, `so_luong`, `don_gia`, `ghi_chu`).
3. `don_ban_topping`: topping của từng dòng (`ct_id`, `topping_id`, `ten`, `don_gia`).
4. **Không** ghi `don_hang` / `chi_tiet_don_hang` (bảng doanh thu của Quản lý) – nhân viên sẽ ghi khi thu tiền.
Mẫu mô phỏng: `sql/don-online-mau.sql` (chỉ dùng để thử).

## Khách hàng ĐỌC (đồng bộ trạng thái)
`don_ban.trang_thai`: `CHO_XAC_NHAN` → `DA_XAC_NHAN` → `HOAN_THANH`, hoặc `DA_HUY` (kèm `ly_do_huy`). Không có "Đang pha chế".
Lịch sử đổi trạng thái: `don_ban_nhat_ky`. Tra theo `ma_ngoai`.

## Chống trùng
- Unique `(nguon, ma_ngoai)`: gửi lại cùng một đơn không tạo đơn thứ hai.
- Unique `don_ban.don_hang_id`: một đơn chỉ gắn một bản ghi doanh thu.
- Nhân viên chỉ ghi `don_hang` trong cùng transaction với việc chuyển trạng thái (UPDATE có điều kiện + khóa dòng).

## Chưa thể kiểm thử
Cần chạy kiểm thử nhận đơn, đồng bộ trạng thái và ghi doanh thu trên SQL Server. Hai ứng dụng tự làm mới danh sách định kỳ (không dùng thông báo đẩy). Khách chỉ được hủy khi chờ xác nhận. Phương thức thanh toán do khách chọn được ghi vào phuong_thuc; nhân viên xác nhận thực thu khi hoàn thành.
