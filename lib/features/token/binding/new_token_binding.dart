import 'package:get/get.dart';
import 'package:jarkly/core/storage/app_storage.dart';
import 'package:jarkly/features/token/viewmodels/new_token_controller.dart';
import '../token_repository.dart';


class NewTokenBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<NewTokenController>(()=>NewTokenController(
      Get.find<TokenRepository>(),
      Get.find<AppStorage>(),
    ));
  }

}