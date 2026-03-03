import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:get/get.dart';
import 'package:path/path.dart' as p;

class DownLoadAttachmentController extends GetxController {

  Future<void> downloadFile(String url) async {
    try {
      final fileName = p.basename(url);

      await FlutterDownloader.enqueue(
        url: url,
        savedDir: "/storage/emulated/0/Download",
        fileName: fileName,
        showNotification: true,
        openFileFromNotification: true,
        saveInPublicStorage: true, //  Important
      );

      Get.snackbar("Success", "Downloading to Download folder");

    } catch (e) {
      print("Download Error: $e");
      Get.snackbar("Error", "Download Failed");
    }
  }

  Future<void> downloadAll(List<String> list) async {
    for (final url in list) {
      await downloadFile(url);
    }
  }
}