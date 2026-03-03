import 'package:get/get.dart';
import 'package:jarkly/features/authentication/viewmodel/signin_mobile_controller.dart';

class SignInMobileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignInMobileController>(() => SignInMobileController(),
    );
  }
}
