import 'package:get/get.dart';
import 'package:jarkly/features/token/token_repository.dart';
import 'package:jarkly/features/token/viewmodels/filter_controller.dart';
import 'package:jarkly/features/token/viewmodels/sort_controller.dart';
import 'package:jarkly/features/token/viewmodels/token_controller.dart';

class TokenBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<TokenController>(() => TokenController(Get.find<TokenRepository>()));
    Get.lazyPut<SortController>(() => SortController());
    Get.put<FilterController>(FilterController(), permanent: true);
  }
}
