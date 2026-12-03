"""Export snapshots of three independently runnable modules (Python 3)."""
from pathlib import Path
import shutil, re
ROOT=Path(__file__).resolve().parent.parent
MODULES={'Highlands-QuanLy':('highlands-winforms','HighlandsWinForms'), 'Highlands-NhanVien':('highlands-banhang','HighlandsBanHang'), 'Highlands-KhachHang':('highlands-khachhang','HighlandsKhachHang')}
IGNORE=shutil.ignore_patterns('bin','obj','.vs','.git','*.user','*.suo','*.bak','*.mdf','*.ldf','.env','.env.*')

def export(dest_root):
    original=(ROOT/'Highlands.sln').read_text(encoding='utf-8')
    for label,(folder,name) in MODULES.items():
        out=dest_root/label
        if out.exists(): raise FileExistsError(f'{out} exists; choose a new output folder.')
        out.mkdir(parents=True)
        for d in (folder,'highlands-common'):
            shutil.copytree(ROOT/d,out/d,ignore=IGNORE)
        for path in (out/folder).glob('*.sln'):path.unlink()
        # Retain only desired projects and their corresponding solution configurations.
        keep={name,'HighlandsCommon'}
        ids=set()
        def project(match):
            if match[1] in keep: ids.add(match[2]);return match[0]
            return ''
        sln=re.sub(r'^Project\("[^"\n]+"\) = "([^"\n]+)", "[^"\n]+", "(\{[^}]+\})"\nEndProject\n', project, original, flags=re.M)
        sln='\n'.join(line for line in sln.splitlines() if not re.match(r'^\s+\{[^}]+\}\.',line) or re.match(r'^\s+(\{[^}]+\})\.',line)[1] in ids)+'\n'
        (out/f'{name}.sln').write_text(sln,encoding='utf-8')
        shutil.copy2(ROOT/'.gitignore',out/'.gitignore')
        shutil.copy2(ROOT/'NuGet.Config',out/'NuGet.Config')
        (out/'README.md').write_text(f'# {label}\n\nMở `{name}.sln` bằng Visual Studio 2022 (.NET 8); chọn `{name}` làm Startup Project, F5. Dùng đúng HighlandsDB; không commit mật khẩu. Project `highlands-common` bắt buộc đi kèm. Xem `{folder}/README.md`.\n',encoding='utf-8')
        print(out)
if __name__=='__main__':
    import argparse
    parser=argparse.ArgumentParser();parser.add_argument('--output',type=Path,default=ROOT/'exports');args=parser.parse_args();export(args.output.resolve())
