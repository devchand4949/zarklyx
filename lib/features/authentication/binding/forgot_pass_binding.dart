import 'package:get/get.dart';
import 'package:jarkly/features/authentication/viewmodel/forgotpass_controller.dart';

class ForgotPassBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ForgotPassController>(() => ForgotPassController(),
    );
  }
}
