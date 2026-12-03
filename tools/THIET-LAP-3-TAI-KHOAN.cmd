@echo off
setlocal
cd /d "%~dp0.."
where dotnet >nul 2>&1
if errorlevel 1 (
 echo Can cai .NET 8 SDK truoc khi chay.
 pause
 exit /b 1
)
dotnet run --project "highlands-app\HighlandsApp.csproj" -- --setup-demo-accounts
if errorlevel 1 (
 echo Loi build hoac chay. Kiem tra thong bao phia tren.
 pause
 exit /b 1
)
endlocal
