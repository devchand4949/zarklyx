import 'package:get/get.dart';
import 'package:jarkly/features/home/viewmodel/home_controller.dart';

import '../../employee/viewmodel/employee_controller.dart';
import '../../token/token_repository.dart';
import '../../token/token_repository_impl.dart';
import '../../token/viewmodels/token_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(HomeController());
    Get.lazyPut<TokenRepository>(() => TokenRepositoryImpl(Get.find()));

    Get.lazyPut<TokenController>(() => TokenController(Get.find()));

    Get.lazyPut<EmployeeController>(() => EmployeeController());
  }
}
