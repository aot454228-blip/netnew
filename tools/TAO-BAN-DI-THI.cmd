@echo off
setlocal EnableExtensions
cd /d "%~dp0.."
set "LOG=%CD%\build-di-thi.log"
set "APP=highlands-app\HighlandsApp.csproj"
set "OUT=%CD%\BAN-DI-THI"
set "STAGE=%CD%\BAN-DI-THI-TAM"
> "%LOG%" echo Highlands publish - Windows x64
where dotnet >nul 2>&1
if errorlevel 1 goto nosdk
dotnet --list-sdks >> "%LOG%" 2>&1
if exist "%STAGE%" goto exists
if exist "%OUT%" goto exists
if exist "%CD%\BAN-DI-THI.zip" goto exists
if not exist "%APP%" goto failed
echo Using bundled Highlands logo (offline).
if not exist "highlands-common\wwwroot\branding\logo.png" goto failed
if not exist "highlands-common\wwwroot\branding\logo-trang.png" goto failed
if not exist "highlands-common\wwwroot\branding\highlands.ico" goto failed
echo [1/3] Restore all packages for win-x64...
dotnet restore "%APP%" --configfile NuGet.Config --force -r win-x64 -p:Configuration=Release -p:SelfContained=true -p:HighlandsIntegratedBuild=true >> "%LOG%" 2>&1
if errorlevel 1 goto failed
echo [2/3] Publish self-contained application...
dotnet publish "%APP%" -c Release -r win-x64 --self-contained true --no-restore -p:HighlandsIntegratedBuild=true -p:PublishSingleFile=false -p:PublishTrimmed=false -o "%STAGE%" >> "%LOG%" 2>&1
if errorlevel 1 goto failed
for %%F in (HighlandsApp.exe HighlandsApp.dll HighlandsApp.deps.json HighlandsApp.runtimeconfig.json HighlandsCommon.dll HighlandsBanHang.dll HighlandsKhachHang.dll HighlandsWinForms.dll Microsoft.Data.SqlClient.dll coreclr.dll ketnoi.config) do (
  if not exist "%STAGE%\%%F" (
    echo Missing output: %%F >> "%LOG%"
    goto failed
  )
)
if not exist "%STAGE%\wwwroot\branding" mkdir "%STAGE%\wwwroot\branding" >> "%LOG%" 2>&1
copy /y "highlands-common\wwwroot\branding\*.png" "%STAGE%\wwwroot\branding" >> "%LOG%" 2>&1
if errorlevel 1 goto failed
echo [3/3] Copy SQL scripts and instructions...
mkdir "%STAGE%\sql" >> "%LOG%" 2>&1
if errorlevel 1 goto failed
for %%F in (cai-dat.sql dong-bo-don-cu.sql menu-mau.sql) do (
  copy /y "highlands-common\sql\%%F" "%STAGE%\sql\%%F" >> "%LOG%" 2>&1
  if errorlevel 1 goto failed
)
copy /y "highlands-khachhang\sql\khach-hang.sql" "%STAGE%\sql\khach-hang.sql" >> "%LOG%" 2>&1
if errorlevel 1 goto failed
copy /y "tools\HUONG-DAN-MAY-THI.txt" "%STAGE%\HUONG-DAN-MAY-THI.txt" >> "%LOG%" 2>&1
if errorlevel 1 goto failed
move "%STAGE%" "%OUT%" >> "%LOG%" 2>&1
if errorlevel 1 goto failed
powershell -NoProfile -Command "$ErrorActionPreference='Stop'; Compress-Archive -Path '.\BAN-DI-THI' -DestinationPath '.\BAN-DI-THI.zip'" >> "%LOG%" 2>&1
if errorlevel 1 (
  echo ZIP creation failed. The published folder BAN-DI-THI is still available.
  echo See build-di-thi.log.
  pause
  exit /b 2
)
echo PUBLISH SUCCEEDED. Output: BAN-DI-THI.zip

echo Test HighlandsApp.exe with SQL Server before the exam.
explorer "%OUT%"
pause
exit /b 0
:nosdk
echo .NET SDK not found. Install .NET 8 SDK on the BUILD computer only.
goto failed
:exists
echo Existing output found. Rename or move BAN-DI-THI, BAN-DI-THI-TAM and BAN-DI-THI.zip before rebuilding.
pause
exit /b 1
:failed
echo PUBLISH FAILED. No verified portable ZIP was created.
echo Read or send build-di-thi.log. Move any BAN-DI-THI-TAM folder before retrying.
type "%LOG%"
pause
exit /b 1
