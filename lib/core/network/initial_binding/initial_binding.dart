import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:jarkly/core/storage/app_storage.dart';

import '../dio_client.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AppStorage>(AppStorage.instance, permanent: true);
    Get.put<DioClient>(DioClient(Get.find<AppStorage>()), permanent: true);
  }
}
