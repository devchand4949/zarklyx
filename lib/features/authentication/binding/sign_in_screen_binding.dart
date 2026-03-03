import 'package:get/get.dart';
import 'package:jarkly/core/network/dio_client.dart';
import 'package:jarkly/features/authentication/auth_repositories.dart';
import 'package:jarkly/features/authentication/auth_repository_impl.dart';
import 'package:jarkly/features/authentication/viewmodel/signin_controller.dart';

class SignInScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthRepository>(() => AuthRepositoryImpl(Get.find()));
    Get.lazyPut<SignInController>(() => SignInController(Get.find()),
      // fenix: false
    );
  }
}
