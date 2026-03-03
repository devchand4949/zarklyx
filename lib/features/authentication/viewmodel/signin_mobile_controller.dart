import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class SignInMobileController extends GetxController {

  final emailController = TextEditingController();
  final isInputValid = false.obs;

  @override
  void onInit() {
    super.onInit();
    emailController.addListener(_validate);
  }

  void _validate() {
    final valid = emailController.text.trim().isNotEmpty;

    if (isInputValid.value != valid) {
      isInputValid.value = valid;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }

}
