import 'package:get/get.dart';
import 'package:jarkly/features/token/viewmodels/show_token_controller.dart';

class ShowTokenBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<ShowTokenController>(()=>ShowTokenController(Get.find()));
  }

}