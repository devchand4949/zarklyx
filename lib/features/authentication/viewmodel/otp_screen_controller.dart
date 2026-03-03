

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jarkly/core/errors/error_handler.dart';
import 'package:jarkly/core/storage/app_storage.dart';
import 'package:jarkly/features/authentication/auth_repositories.dart';
import 'package:jarkly/features/authentication/model/sign_in_model.dart';
import 'package:jarkly/routes.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpScreenController extends GetxController {
  OtpScreenController(this._authRepository);

  final AuthRepository _authRepository;

  // Controllers
  late final TextEditingController otpController;
  late final StreamController<ErrorAnimationType> errorController;

  // State
  final RxBool hasError = false.obs;
  final RxString errorText = ''.obs;
  final RxBool isInputValid = false.obs;
  static const int otpLength = 6;

  final RxInt secondsLeft = 60.obs;
  final RxBool canResend = false.obs;
  final RxBool isLoading = false.obs;

  Timer? _timer;
  late final String userId;
  late final String email;

  @override
  void onInit() {
    super.onInit();
    userId = Get.arguments['userId'];
    email = Get.arguments['email'];
    startTimer();
    otpController = TextEditingController();
    errorController = StreamController<ErrorAnimationType>();

    otpController.addListener(_validateOtp);
  }

  void _validateOtp() {
    isInputValid.value = otpController.text.length == otpLength;
    if (hasError.value) clearError();
  }

  void startTimer(){
    secondsLeft.value = 60;
    canResend.value = false;

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer){
      if(secondsLeft.value == 0){
        canResend.value = true;
        timer.cancel();
      }else{
        secondsLeft.value--;
      }
    });
  }

  Future<void> callToVerifiedOtp() async{
    if (isLoading.value) return;
    try{
      isLoading.value = true;


      // call api..............
      final response = await _authRepository.verifiedLogInOtp(signModel: SignInModel(userId: userId,otp: otpController.text));
      // set login flag..
      AppStorage.instance.write('${StorageFlag.isLogin}', true);
      // store token .................
      AppStorage.instance.secureStorageWrite('${SecureStorageKey.fcmToken}', '${response.token}');
      AppStorage.instance.secureStorageWrite('${SecureStorageKey.userId}', '${response.userId}');
      AppStorage.instance.secureStorageWrite('${SecureStorageKey.companyId}', '${response.companyId}');
      Get.offAllNamed(Routes.homeScreen);
    }catch (e){
      final msg = ErrorHandler.getErrorMessage(e);
      showError(msg);
    }finally{
      isLoading.value = false;
    }
  }

  Future<void> resendOtp() async {
    if (!canResend.value) return;

    try {
      await _authRepository.sendLogInOtp(
        signModel: SignInModel(email: email),
      );
      startTimer();
    } catch (e) {
      Get.snackbar('Error', ErrorHandler.getErrorMessage(e));
    }
  }


  void showError(String message) {
    hasError.value = true;
    errorText.value = message;
    errorController.add(ErrorAnimationType.shake);
  }

  void clearError() {
    hasError.value = false;
    errorText.value = '';
  }

  @override
  void onClose() {
    print("dispose all otp controller ........................");
    _timer?.cancel();
    otpController.dispose();
    errorController.close();
    super.onClose();
  }

}
