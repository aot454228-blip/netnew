param([switch]$ChonAnh)
$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $PSScriptRoot
$Dest = Join-Path $Root 'highlands-common\wwwroot\branding\logo-official.png'
$Url = 'https://help.highlandscoffee.com.vn/hc/theming_assets/01KPZ78970RCVEW3PTKYQ8X5KH'
$Override = Join-Path $env:LOCALAPPDATA 'HighlandsCoffee\branding\logo-official-v2.png'
$Cache = Join-Path $env:LOCALAPPDATA 'HighlandsCoffee\branding\logo.png'
Add-Type -AssemblyName System.Drawing
function Save-Logo([string]$Source) {
  $Image = [System.Drawing.Image]::FromFile($Source)
  try { $Bitmap = New-Object System.Drawing.Bitmap($Image); try { $Bitmap.Save($Dest, [System.Drawing.Imaging.ImageFormat]::Png) } finally { $Bitmap.Dispose() } } finally { $Image.Dispose() }
}
if (!$ChonAnh) {
  foreach ($Path in @($Override)) {
    if (Test-Path $Path) { try { Save-Logo $Path; Write-Host "Logo: $Dest"; exit 0 } catch { Write-Warning $_ } }
  }
  if (Test-Path $Dest) { try { $Image=[System.Drawing.Image]::FromFile($Dest); $Image.Dispose(); exit 0 } catch { Write-Warning $_ } }
  $Tmp = [System.IO.Path]::GetTempFileName()
  try { Invoke-WebRequest -Uri $Url -OutFile $Tmp -UseBasicParsing -TimeoutSec 15; Save-Logo $Tmp; Write-Host "Logo: $Dest"; exit 0 }
  catch { Write-Warning 'Automatic download failed. Choose the official image manually.' }
  finally { Remove-Item $Tmp -Force -ErrorAction SilentlyContinue }
}
Add-Type -AssemblyName System.Windows.Forms
[System.Windows.Forms.MessageBox]::Show('Save the official logo image from the browser, then select the saved PNG or JPG file.','Highlands Coffee') | Out-Null
try { Start-Process $Url } catch { Write-Warning $Url }
$Dialog = New-Object System.Windows.Forms.OpenFileDialog
try {
  $Dialog.Title = 'Select Highlands Coffee logo (PNG or JPG)'
  $Dialog.Filter = 'Image|*.png;*.jpg;*.jpeg;*.bmp|All files|*.*'
  $Dialog.InitialDirectory = Join-Path $env:USERPROFILE 'Downloads'
  if ($Dialog.ShowDialog() -ne [System.Windows.Forms.DialogResult]::OK) { throw 'Logo selection cancelled. Save the image and run this tool again.' }
  Save-Logo $Dialog.FileName
} finally { $Dialog.Dispose() }
Write-Host "Logo: $Dest"
