import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:jarkly/core/errors/error_handler.dart';
import 'package:jarkly/core/utils/date_selection.dart';
import 'package:jarkly/features/token/model/token_model.dart';
import 'package:jarkly/features/token/token_repository.dart';
import 'package:jarkly/features/token/viewmodels/employee_controller.dart';

import '../../model/new_token_models.dart';
import '../../model/peeople_seach_model.dart';
import '../new_token/new_token_people_search_controller.dart';

class ManageTokenController extends GetxController{
  final String tokenId;
  final DateTime deadLine;
  final List<NewTokenChipModel> oldEmployee;
  final TokenRepository _tokenRepository;
  ManageTokenController(this._tokenRepository,{required this.tokenId,required this.deadLine,required this.oldEmployee,});

  late final TextEditingController deadlineController;
  late final TextEditingController employeeController;
  final Rxn<DateTime> selectedDate = Rxn<DateTime>();

  final RxList<NewTokenChipModel> chipEmployee = <NewTokenChipModel>[].obs;
  final RxList<EmployeeModel> employeeList = <EmployeeModel>[].obs;

  void cancel(){
    print("delete manage controller cancel");
    Get.back();
    Get.delete<ManageTokenController>();
  }

  void save()async{
    print("save and update data method call...................");
   try{
     final UpdateTokenModel updateTokenModel = UpdateTokenModel(
         id: tokenId,
         scheduleDate: selectedDate.value,
         employeeIds: chipEmployee.map((e)=>e.id).toList()
     );
     await _tokenRepository.updateTokenToken(updateTokenModel: updateTokenModel);

     Get.back();
     Get.delete<ManageTokenController>();
   }catch (e){
     final mess = ErrorHandler.getErrorMessage(e);
     Get.snackbar("Error", mess);
   }
  }

  Future<void> pickDate(BuildContext context) async {
    final picked = await AppDatePicker.pick(
      context: context,
      initialDate: selectedDate.value,
    );

    if (picked != null) {
      selectedDate.value = picked;
      deadlineController.text = "${picked.day}/${picked.month}/${picked.year}";
    }
  }


  @override
  void onInit() {
    super.onInit();
    Get.put(PeopleDropdownController(), tag: "employee");
    deadlineController = TextEditingController(text:deadLine.val.toString());

    ///  1. Deadline prefill
    selectedDate.value = deadLine;
    deadlineController.text = "${deadLine.day}/${deadLine.month}/${deadLine.year}";

    employeeController = TextEditingController();

    ///  2. Employees prefill (chips)
    chipEmployee.assignAll(oldEmployee);
  }

  @override
  void onReady()async {
    final employeeCtrl = Get.find<EmployeeListController>();
    await employeeCtrl.loadEmployees();
    employeeList.assignAll(employeeCtrl.employeeList);
    super.onReady();
  }

  @override
  void onClose() {
    print("dispose manage token controller");
    Get.delete<PeopleDropdownController>(tag: "employee",);
    deadlineController.dispose();
    employeeController.dispose();
    super.onClose();
  }
}

