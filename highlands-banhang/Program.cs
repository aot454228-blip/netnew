using System;
using System.Windows.Forms;
using HighlandsBanHang.Data;
using HighlandsBanHang.Forms;
using HighlandsBanHang.Services;

namespace HighlandsBanHang
{
    internal static class Program
    {
        [STAThread]
        static void Main()
        {
            ApplicationConfiguration.Initialize();
            Application.SetUnhandledExceptionMode(UnhandledExceptionMode.CatchException);
            Application.ThreadException += (s, e) =>
                MessageBox.Show("Có lỗi không mong muốn:\n" + e.Exception.Message, "Highlands - Bán hàng",
                    MessageBoxButtons.OK, MessageBoxIcon.Error);

            LogoHelper.ChuanBi();
            if (!Startup.KetNoiVaCaiDat()) return;
            if (!Startup.ThietLapLanDau()) return;

            // Vòng đăng nhập: đăng xuất thì quay lại màn hình đăng nhập, đóng cửa sổ chính thì thoát chương trình
            while (true)
            {
                using (FormDangNhap dn = new FormDangNhap())
                {
                    if (dn.ShowDialog() != DialogResult.OK) return;
                }
                bool dangXuat;
                using (FormKhung khung = new FormKhung())
                {
                    Application.Run(khung);
                    dangXuat = khung.YeuCauDangXuat;
                }
                PhienLamViec.DangXuat();
                if (!dangXuat) return;
            }
        }

    }
}
