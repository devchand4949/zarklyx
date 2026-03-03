import 'package:get/get.dart';
import 'package:jarkly/core/storage/app_storage.dart';
import 'package:jarkly/routes.dart';

class ProfileController extends GetxController{

  void clearAllStorage(){
    AppStorage.instance.clear();
    AppStorage.instance.secureStorageClear();
    //  reset navigation
    Get.offAllNamed(Routes.signIn);
  }
}
