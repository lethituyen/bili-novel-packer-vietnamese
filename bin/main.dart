import 'dart:io';

import 'package:bili_novel_packer/light_novel/base/light_novel_model.dart';
import 'package:bili_novel_packer/log.dart';
import 'package:bili_novel_packer/novel_packer.dart';
import 'package:bili_novel_packer/pack_argument.dart';
import 'package:console/console.dart';

const String gitUrl = "https://github.com/Montaro2017/bili_novel_packer";
const String version = "0.2.39";

void main(List<String> args) async {
  printWelcome();
  try {
    await start();
  } catch (e, stackTrace) {
    logger.e(e, stackTrace: stackTrace);
    print(e);
    print(stackTrace);
    print("Chương trình gặp lỗi, nhấn Enter để thoát.($version)");
    Console.readLine();
  }
}

void printWelcome() {
  print("Chào mừng bạn sử dụng công cụ đóng gói light novel!");
  print("Tác giả: Spark");
  print("Phiên bản hiện tại: $version");
  print("Nếu gặp lỗi, vui lòng kiểm tra xem có thể truy cập URL đã nhập không");
  print("Nếu không, vui lòng báo cáo lỗi tại địa chỉ mã nguồn: $gitUrl");
}

Future<void> start() async {
  var url = readUrl();
  logger.i("version: $version");
  logger.i("URL: $url");
  var packer = NovelPacker.fromUrl(url);
  print("Đang tải dữ liệu...");
  await packer.init();
  logger.i(packer.novel);
  printNovelDetail(packer.novel);
  var arg = readPackArgument(packer.catalog);
  logger.i(arg);
  await packer.pack(arg);
  // 防止打包完成后直接退出 无法查看到结果
  print("Tất cả tác vụ đã hoàn thành, nhấn Enter để thoát.");
  Console.readLine();
  exit(0);
}

String readUrl() {
  String? url;
  do {
    print("Vui lòng nhập URL (hỗ trợ Bili Light Novel & Wenku8):");
    url = stdin.readLineSync();
  } while (url == null || url.isEmpty);
  url = url.split(" ")[0];
  return url;
}

void printNovelDetail(Novel novel) {
  Console.write("\n");
  Console.write(novel.toString());
}

PackArgument readPackArgument(Catalog catalog) {
  var arg = PackArgument();
  var select = readSelectVolume(catalog);
  arg.packVolumes = select;

  if (arg.packVolumes.length > 1) {
    Console.write("\n");
    arg.combineVolume =
        Chooser(["Có", "Không"], message: "Có muốn gộp các tập đã chọn thành một file không? ").chooseSync() == "Có";
  }

  Console.write("\n");
  arg.addChapterTitle =
      Chooser(["Có", "Không"], message: "Có muốn thêm tiêu đề chương ở đầu mỗi chương không? ").chooseSync() == "Có";
  Console.write("\n");
  return arg;
}

List<Volume> readSelectVolume(Catalog catalog) {
  Console.write("\n");
  for (int i = 0; i < catalog.volumes.length; i++) {
    Console.write("[${i + 1}] ${catalog.volumes[i].volumeName}\n");
  }
  Console.write("---------------\n");
  Console.write("[0] Chọn tất cả\n");
  Console.write(
    "Vui lòng chọn tập cần tải (có thể nhập như 1-9 để chọn phạm vi hoặc 2,5 để chọn riêng lẻ):",
  );
  var input = Console.readLine();
  List<Volume> selectVolumeIndex = [];

  if (input == null || input == "0" || input == "") {
    for (int i = 0; i < catalog.volumes.length; i++) {
      selectVolumeIndex.add(catalog.volumes[i]);
    }
    return selectVolumeIndex;
  }
  input = input.trim();
  input = input.replaceAll("，", ",");
  input = input.replaceAll(" ", ",");
  List<String> parts = input.split(",");
  for (var part in parts) {
    List<String> range = part.split("-");
    if (range.length == 1) {
      int index = int.parse(range[0]) - 1;
      selectVolumeIndex.add(catalog.volumes[index]);
    } else {
      int from = int.parse(range[0]);
      int to = int.parse(range[1]);
      if (from > to) {
        int tmp = from;
        from = to;
        to = tmp;
      }
      for (int i = from; i <= to; i++) {
        int index = i - 1;
        selectVolumeIndex.add(catalog.volumes[index]);
      }
    }
  }
  return selectVolumeIndex;
}
