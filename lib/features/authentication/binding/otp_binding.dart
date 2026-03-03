import 'package:get/get.dart';
import '../viewmodel/otp_screen_controller.dart';

class OtpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OtpScreenController>(() => OtpScreenController(Get.find()),
    );
  }
}
