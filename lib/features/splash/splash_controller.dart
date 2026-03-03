import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:jarkly/core/storage/app_storage.dart';

import '../../routes.dart';

class SplashController extends GetxController {

  @override
  void onReady() {
    super.onReady();
    _navigate();
  }

  Future<void> _navigate() async {
    print("call splash controller...................................................");
    await Future.delayed(const Duration(seconds: 3));
    final bool checkIsLogin = AppStorage.instance.read('${StorageFlag.isLogin}') ?? false;
    print("isLogin : $checkIsLogin");

    if(checkIsLogin){
      Get.offAllNamed(Routes.homeScreen);
    }else{
      Get.offAllNamed(Routes.signIn);
    }

  }
}
