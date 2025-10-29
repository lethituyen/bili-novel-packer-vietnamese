@echo off
chcp 65001 >nul
echo Đang build Light Novel Packer...
echo.

REM Tạo thư mục build nếu chưa có
if not exist "build" mkdir build

REM Xóa file build cũ
if exist "build\*.exe" del "build\*.exe" /q
if exist "build\bili_novel_packer*" del "build\bili_novel_packer*" /q

REM Lấy version từ pubspec.yaml
for /f "tokens=2" %%i in ('findstr "version:" pubspec.yaml') do set VERSION=%%i

echo Phiên bản: %VERSION%
echo.

REM Build executable
echo Đang build executable...
dart compile exe bin/main.dart -o build/bili_novel_packer-%VERSION%-windows.exe

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ✅ Build thành công!
    echo File đã được tạo: build/bili_novel_packer-%VERSION%-windows.exe
    echo.
    echo Để chạy ứng dụng:
    echo   build\bili_novel_packer-%VERSION%-windows.exe
) else (
    echo.
    echo ❌ Build thất bại!
    echo Vui lòng kiểm tra lỗi ở trên.
)

echo.
pause