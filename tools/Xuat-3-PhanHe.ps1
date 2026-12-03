param([string]$OutputDir = '')
$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $PSScriptRoot
if (!$OutputDir) { $OutputDir = Join-Path $Root 'exports' }
$Modules = @(
 @{ Repo='Highlands-QuanLy'; Folder='highlands-winforms'; Name='HighlandsWinForms' },
 @{ Repo='Highlands-NhanVien'; Folder='highlands-banhang'; Name='HighlandsBanHang' },
 @{ Repo='Highlands-KhachHang'; Folder='highlands-khachhang'; Name='HighlandsKhachHang' }
)
$Solution = Get-Content (Join-Path $Root 'Highlands.sln')
foreach ($M in $Modules) {
 $Dest = Join-Path $OutputDir $M.Repo
 if (Test-Path $Dest) { throw "Output already exists: $Dest. Choose a new -OutputDir." }
}
foreach ($M in $Modules) {
 $Dest = Join-Path $OutputDir $M.Repo
 New-Item -ItemType Directory -Path $Dest -Force | Out-Null
 $Folders = @($M.Folder,'highlands-common')
 $ProjectNames = @($M.Name,'HighlandsCommon')
 if ($M.Name -eq 'HighlandsWinForms') {
   $Folders += 'highlands-banhang'
   $ProjectNames += 'HighlandsBanHang'
 }
 foreach ($Folder in $Folders) {
   $From = Join-Path $Root $Folder
   $To = Join-Path $Dest $Folder
   & robocopy $From $To /E /XD bin obj .vs .git /XF *.user *.suo *.bak *.mdf *.ldf .env .env.* /NFL /NDL /NJH /NJS /NP | Out-Null
   if ($LASTEXITCODE -ge 8) { throw "Copy failed: $Folder" }
 }
 Get-ChildItem (Join-Path $Dest $M.Folder) -Filter '*.sln' -File | Remove-Item
 $Ids = @(); $Lines = @(); $Skip = $false
 foreach ($Line in $Solution) {
   if ($Line -match '^Project\("[^"\n]+"\) = "([^"\n]+)", "[^"\n]+", "(\{[^}]+\})"') {
      $Skip = $Matches[1] -notin $ProjectNames
      if (!$Skip) { $Ids += $Matches[2]; $Lines += $Line }
   } elseif ($Line -eq 'EndProject') {
      if (!$Skip) { $Lines += $Line }; $Skip = $false
   } elseif (!$Skip) {
      if ($Line -match '^\s+(\{[^}]+\})\.' -and $Matches[1] -notin $Ids) { continue }
      $Lines += $Line
   }
 }
 $Lines | Set-Content (Join-Path $Dest ($M.Name + '.sln')) -Encoding UTF8
 Copy-Item (Join-Path $Root '.gitignore') $Dest
 Copy-Item (Join-Path $Root 'NuGet.Config') $Dest
 @("# $($M.Repo)", '', "Open $($M.Name).sln in Visual Studio 2022 (.NET 8), set $($M.Name) as Startup Project and press F5.", 'Use the same HighlandsDB. Do not commit credentials. Keep highlands-common beside the module.', "See $($M.Folder)/README.md.") | Set-Content (Join-Path $Dest 'README.md') -Encoding UTF8
 Write-Host $Dest
}
