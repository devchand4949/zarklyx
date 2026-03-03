import 'package:get/get.dart';
import 'package:jarkly/features/profile/viewmodel/profile_controller.dart';

class ProfileBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<ProfileController>(()=>ProfileController());
  }

}