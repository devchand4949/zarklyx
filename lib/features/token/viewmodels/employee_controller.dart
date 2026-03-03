

import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:jarkly/core/errors/error_handler.dart';

import '../model/peeople_seach_model.dart';
import '../token_repository.dart';

class EmployeeListController extends GetxController {
  final TokenRepository _repo;
  EmployeeListController(this._repo);

  final RxList<EmployeeModel> employeeList = <EmployeeModel>[].obs;
  final RxBool isLoading = false.obs;

  Future<void> loadEmployees({bool force = false}) async {
    if (!force && (employeeList.isNotEmpty || isLoading.value)) return;

    try {
      isLoading.value = true;

      final List<EmployeeModel> result = await _repo.loadEmployeeList();
      employeeList.assignAll(result);
      print("${result.length} employee list...............................................");
    } catch (e){
      final mess = ErrorHandler.getErrorMessage(e);
      Get.snackbar("Error", mess);
    }finally {
      isLoading.value = false;
    }
  }
}