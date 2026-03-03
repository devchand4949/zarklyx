import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:jarkly/core/errors/error_handler.dart';
import 'package:jarkly/core/storage/app_storage.dart';
import 'package:jarkly/features/authentication/auth_repositories.dart';
import 'package:jarkly/features/authentication/model/sign_in_model.dart';
import 'package:jarkly/routes.dart';


class SignInController extends GetxController {
  SignInController(this._authRepository);

  final AuthRepository _authRepository;

  final signInController = TextEditingController();
  final passwordController = TextEditingController();

  // GoogleSignIn instance to handle Google Sign-In.
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
    clientId: '930106307738-da8bio1u9of5o2h4ordqb1c8fahhnb61.apps.googleusercontent.com',
  );

  final isVisible = false.obs;
  final isInputValid = false.obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    signInController.addListener(_validate);
    passwordController.addListener(_validate);
  }

  void _validate() {
    final valid = signInController.text.trim().isNotEmpty && passwordController.text.trim().isNotEmpty;

    if (isInputValid.value != valid) {
      isInputValid.value = valid;
    }
  }


  void toggleVisibility() {
    isVisible.value = !isVisible.value;
  }

  Future<void> callToSign()async {
    if (!isInputValid.value) return;
    try{
      isLoading.value = true;

      final input = signInController.text.trim();
      final password = passwordController.text.trim();

      String? email;
      String? contact;

      if (input.contains("@")) {
        email = input;
      } else {
        contact = input;
      }

      final signInModel = SignInModel(
        email: email,
        contact: contact,
        password: password,
      );
      /// call to api .............
      final response = await _authRepository.login(signModel: signInModel);
      // set isLogin..................
      AppStorage.instance.write('${StorageFlag.isLogin}', true);
      // store token,userId,companyId.................
      AppStorage.instance.secureStorageWrite('${SecureStorageKey.fcmToken}', '${response.token}');
      AppStorage.instance.secureStorageWrite('${SecureStorageKey.userId}', '${response.userId}');
      AppStorage.instance.secureStorageWrite('${SecureStorageKey.companyId}', '${response.companyId}');
      Get.offAllNamed(Routes.homeScreen);

    }catch (e) {
      final msg = ErrorHandler.getErrorMessage(e);
      Get.snackbar('Error', msg);
    }finally{
      isLoading.value = false;
    }
  }

  Future<void> callToSignInWithGoogle() async {
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        throw Exception('Google sign-in cancelled');
      }

      final auth = await googleUser.authentication;
      final idToken = auth.idToken;

      print("ID TOKEN => $idToken");

      if (idToken == null) {
        throw Exception('idToken is null. serverClientId is wrong');
      }

      final response = await _authRepository.googleLogin(
        signModel: SignInModel(credential: idToken),
      );

      if (response.success != true) {
        throw Exception(response.message ?? "Google login failed");
      }

      // set isLogin ..................
      AppStorage.instance.write('${StorageFlag.isLogin}', true);
      // store token .................
      AppStorage.instance.secureStorageWrite('${SecureStorageKey.fcmToken}', '${response.token}');
      Get.offNamed(Routes.homeScreen);

    } catch (e) {
      print(e.toString());
      Get.snackbar('Error', ErrorHandler.getErrorMessage(e));
    }
  }

  Future<void> callToSignInWithApple()async{

  }

  Future<void> callToSendOtp() async{
    if (isLoading.value) return;
    try{
      isLoading.value = true;
      final input = signInController.text.trim();

      String? email;
      String? contact;

      if (input.contains("@")) {
        email = input;
      } else {
        contact = input;
      }

      final signInModel = SignInModel(
        email: email,
        contact: contact,
      );
      // call api..............
       final response = await _authRepository.sendLogInOtp(signModel: signInModel);
      Get.toNamed(Routes.otp,arguments: {'userId' : response.userId,'email': signInController.text});
    }catch (e){
      final msg = ErrorHandler.getErrorMessage(e);
      Get.snackbar("Error", msg);
    }finally{
      isLoading.value = false;
    }
  }


}
