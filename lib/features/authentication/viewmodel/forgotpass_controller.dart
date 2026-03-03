import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class ForgotPassController extends GetxController {

  final TextEditingController forgotPassController = TextEditingController();
  final isInputValid = false.obs;

  @override
  void onInit() {
    super.onInit();
    forgotPassController.addListener(_validate);
  }

  void _validate() {
    final valid = forgotPassController.text.trim().isNotEmpty;

    if (isInputValid.value != valid) {
      isInputValid.value = valid;
    }
  }

  @override
  void onClose() {
    forgotPassController.dispose();
    super.onClose();
  }
}
