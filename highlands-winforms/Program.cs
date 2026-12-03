using HighlandsBanHang;
using HighlandsBanHang.Forms;
using HighlandsBanHang.Services;
using HighlandsBanHang.Models;
using HighlandsWinForms.Forms;
namespace HighlandsWinForms;
internal static class Program
{
    [STAThread] static void Main()
    {
        ApplicationConfiguration.Initialize();
        LogoHelper.ChuanBi();
        if(!Startup.KetNoiVaCaiDat() || !Startup.ThietLapLanDau()) return;
        while(true)
        {
            using var login=new FormDangNhap();
            if(login.ShowDialog()!=DialogResult.OK)return;
            try {
                if(PhienLamViec.HienTai?.VaiTro!=VaiTro.QuanLy){MessageBox.Show("Tài khoản không có quyền quản lý.","Highlands");continue;}
                using var main=FormChinh.TaoKhungKeThua();Application.Run(main);if(!main.YeuCauDangXuat)return;
            } finally { PhienLamViec.DangXuat(); }
        }
    }
}
