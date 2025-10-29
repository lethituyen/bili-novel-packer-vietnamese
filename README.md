<h1 align="center">Công cụ đóng gói Light Novel</h1>

<p align="center">
    <img alt="GitHub" src="https://img.shields.io/github/license/Montaro2017/bili_novel_packer">
    <img alt="Static Badge" src="https://img.shields.io/badge/language-Dart-britness">
    <a href='https://gitee.com/Montaro2017/bili_novel_packer/'><img src='https://gitee.com/Montaro2017/bili_novel_packer/badge/star.svg?theme=dark' alt='star'></img></a>
    <a target="_blank" href='https://github.com/Montaro2017/bili_novel_packer'>
		<img src="https://img.shields.io/github/stars/Montaro2017/bili_novel_packer?logo=GitHub" alt="github star"/>
	</a>
</p>

<p align="center">
    <a href="https://gitee.com/Montaro2017/bili_novel_packer">Gitee</a> / <a href="https://github.com/Montaro2017/bili_novel_packer">GitHub</a>
</p>

<hr/>

## Giới thiệu

Công cụ đóng gói light novel, có thể đóng gói các tiểu thuyết từ các trang web light novel được hỗ trợ thành định dạng EPUB, bao gồm hình minh họa và mục lục.

### Các trang web light novel hiện được hỗ trợ
 - [Bili Light Novel](https://www.linovelib.com)
 - [Wenku8](https://www.wenku8.net/login.php)

## Tải xuống

[GitHub Release](https://github.com/Montaro2017/bili_novel_packer/releases)

## Sử dụng
Có thể double-click file exe hoặc sử dụng command prompt.

![01](./images/img.png)

![02](./images/img_1.png)


### Đọc trên DuoKan

**Hình minh họa trên DuoKan hỗ trợ chế độ tương tác, click để xem toàn màn hình**

![DuoKan-1](./images/duokan-1.jpg)

![DuoKan-2](./images/duokan-2.jpg)

![DuoKan-3](./images/duokan-3.jpg)

### Koodo Reader

![Koodo-1](./images/koodo-1.png)

## Câu hỏi thường gặp

### Tại sao thường xuyên không sử dụng được

Website sẽ cập nhật chiến lược chống crawler, cần cập nhật mới có thể sử dụng được. Khi sử dụng vui lòng đảm bảo sử dụng phiên bản mới nhất, nếu phiên bản mới nhất cũng không sử dụng được, vui lòng báo cáo Issues.

### Tại sao tốc độ đóng gói chậm

Website có giới hạn tốc độ RateLimit, nếu request quá nhanh sẽ bị hạn chế truy cập.

### Cách thay đổi hình bìa

1. Giải nén file EPUB bằng cách ZIP
2. Chỉnh sửa file `OEBPS/content.opf`

Nếu trong thư mục `OEBPS/images` không có hình bìa

1. Thêm hình ảnh vào thư mục `images`
2. Trong `manifest` của file `OEBPS/content.opf` thêm dòng `<item id="images\000001.jpg" href="images/000001.jpg" media-type="image/jpeg"/>`
3. Thay `000001.jpg` thành tên hình ảnh tương ứng, không sửa dấu gạch chéo

Thay đổi bìa

1. Tìm dòng `<item id="cover-image" href="images/000035.jpg" media-type="image/jpeg"/>`
2. Thay giá trị href thành đường dẫn hình ảnh
3. Nén thành ZIP, đổi đuôi thành EPUB

## Biên dịch

Do Dart hiện chưa hỗ trợ cross-compile, nên chỉ cung cấp sản phẩm biên dịch cho Windows. Nếu cần sử dụng trên hệ điều hành khác, vui lòng tự tải về và biên dịch.

### Windows
Chạy file [**compile.bat**](./compile.bat) trong thư mục.

Hoặc chạy lệnh
```
dart compile exe bin/main.dart -o ./build/bili_novel_packer.exe
```

### Hệ điều hành khác
Tương tự Windows, chỉ cần thay đổi tên file sau khi đóng gói
```
dart compile exe bin/main.dart -o ./build/bili_novel_packer
```

## Star History

[![Star History Chart](https://api.star-history.com/svg?repos=Montaro2017/bili_novel_packer&type=Date)](https://www.star-history.com/#Montaro2017/bili_novel_packer&Date)
