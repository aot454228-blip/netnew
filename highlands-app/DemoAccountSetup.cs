using HighlandsBanHang.Data;
using HighlandsBanHang.Models;
using HighlandsKhachHang;

namespace HighlandsApp;

// Explicit maintenance mode for the coursework database, never executed during normal login.
internal static class DemoAccountSetup
{
    internal static bool Run()
    {
        string server = Convert.ToString(Database.LayGiaTri("SELECT CONVERT(nvarchar(128), SERVERPROPERTY('ServerName'))"));
        string database = Convert.ToString(Database.LayGiaTri("SELECT DB_NAME()"));
        if (!string.Equals(database, "HighlandsDB", StringComparison.OrdinalIgnoreCase))
            throw new InvalidOperationException("Hãy kết nối đúng HighlandsDB trước khi thiết lập tài khoản mẫu.");
        if (MessageBox.Show($"Máy chủ: {server}\nCSDL: {database}\n\nTạo/đặt lại ql001, nv001, kh001 với mật khẩu 12345678 và sửa đúng vai trò. Không xóa đơn hàng hay tài khoản khác.\n\nChỉ dùng trên CSDL bài tập lớn. Bạn có muốn tiếp tục?",
            "Thiết lập 3 tài khoản mẫu", MessageBoxButtons.YesNo, MessageBoxIcon.Warning, MessageBoxDefaultButton.Button2) != DialogResult.Yes)
            return false;

        using var stream = typeof(DemoAccountSetup).Assembly.GetManifestResourceStream("demo-accounts.sql")
            ?? throw new InvalidOperationException("Thiếu script thiết lập tài khoản mẫu.");
        using var reader = new System.IO.StreamReader(stream);
        Database.ThucThi(reader.ReadToEnd());

        // Exercise the actual authentication paths (not an alternative hard-coded login).
        var ql = NhanVienDAL.DangNhap("ql001", "12345678");
        var nv = NhanVienDAL.DangNhap("nv001", "12345678");
        long kh = CustomerModule.Authenticate("kh001", "12345678");
        if (ql.VaiTro != VaiTro.QuanLy || nv.VaiTro != VaiTro.NhanVien || kh <= 0)
            throw new InvalidOperationException("Thiết lập xong nhưng kiểm tra vai trò không thành công.");
        MessageBox.Show("Đã thiết lập và xác thực thành công cả 3 tài khoản.\nMật khẩu chung: 12345678.\nBấm OK để mở màn hình đăng nhập.",
            "Highlands Coffee", MessageBoxButtons.OK, MessageBoxIcon.Information);
        return true;
    }
}
