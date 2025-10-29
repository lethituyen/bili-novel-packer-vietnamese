#!/bin/bash

echo "Đang build Light Novel Packer..."
echo

# Tạo thư mục build nếu chưa có
mkdir -p build

# Xóa file build cũ
rm -f build/bili_novel_packer*

# Lấy version từ pubspec.yaml
VERSION=$(grep "version:" pubspec.yaml | awk '{print $2}')

echo "Phiên bản: $VERSION"
echo

# Xác định platform
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    PLATFORM="linux"
elif [[ "$OSTYPE" == "darwin"* ]]; then
    PLATFORM="macos"
else
    PLATFORM="unknown"
fi

# Build executable
echo "Đang build executable cho $PLATFORM..."
dart compile exe bin/main.dart -o build/bili_novel_packer-$VERSION-$PLATFORM

if [ $? -eq 0 ]; then
    echo
    echo "✅ Build thành công!"
    echo "File đã được tạo: build/bili_novel_packer-$VERSION-$PLATFORM"
    echo
    echo "Để chạy ứng dụng:"
    echo "  ./build/bili_novel_packer-$VERSION-$PLATFORM"
    
    # Cấp quyền thực thi
    chmod +x build/bili_novel_packer-$VERSION-$PLATFORM
else
    echo
    echo "❌ Build thất bại!"
    echo "Vui lòng kiểm tra lỗi ở trên."
fi

echo