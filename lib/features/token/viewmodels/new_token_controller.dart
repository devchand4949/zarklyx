import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jarkly/core/errors/error_handler.dart';
import 'package:jarkly/core/storage/app_storage.dart';
import 'package:jarkly/core/utils/date_selection.dart';
import 'package:jarkly/features/token/model/new_token_models.dart';
import 'package:jarkly/features/token/model/token_model.dart';
import 'package:jarkly/features/token/token_repository.dart';
import 'package:jarkly/features/token/view/componants/token_dialog_box.dart';
import 'package:jarkly/features/token/viewmodels/token_controller.dart';
import '../model/peeople_seach_model.dart';
import 'new_token/new_token_people_search_controller.dart';
import 'new_token/new_token_search_controller.dart';


class NewTokenController extends GetxController {
  final TokenRepository _tokenRepository;
  final AppStorage _appStorage;
  NewTokenController(this._tokenRepository,this._appStorage);

  final heading = TextEditingController();
  final employee = TextEditingController();
  final description = TextEditingController();
  final deadline = TextEditingController();
  final Rxn<DateTime> selectedDate = Rxn<DateTime>();
  final RxBool isTokenReady = false.obs;


  //  nullable defaults
  final RxnString selectedPriority = RxnString();

  final Rxn<ClientModel> selectedClient = Rxn<ClientModel>();

  final RxList<NewTokenChipModel> chipEmployee = <NewTokenChipModel>[].obs;

  RxList<File> selectedDocs = <File>[].obs;


  final List<String> priorityList = [
    "High",
    "Low",
    "Medium",
  ];
  final RxList<ClientModel> clientList = <ClientModel>[].obs;


  List<String> get clientFullNames => clientList
      .map((e) => "${e.clientFirstName} ${e.clientLastName}")
      .toList();

  final RxBool isLoadingClient = false.obs;
  final RxBool isLoadingGenerateToken = false.obs;

  String? _lastClientId;

  void selectPriority(String priority){
    selectedPriority.value = priority;
    validateForm();
  }

  Future<void> pickDate(BuildContext context) async {
    final picked = await AppDatePicker.pick(
      context: context,
      initialDate: selectedDate.value,
    );

    if (picked != null) {
      selectedDate.value = picked;
      deadline.text = "${picked.day}/${picked.month}/${picked.year}";
      validateForm();
    }
  }

  Future<void> pickDocuments() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.any, //  photo, video, pdf, doc, zip sab
    );

    if (result == null) {
      return;
    }

    // Selected files
    for (var file in result.files) {
      if (file.path == null) continue;

      final path = file.path!;

      if (!selectedDocs.any((e) => e.path == path)) {
        selectedDocs.add(File(path));
      }
      print('Name: ${file.name}');
      print('Path: ${file.path}');
      print('Size: ${file.size}');
    }
  }

  void validateForm() {
    final client = selectedClient.value;
    final headingText = heading.text.trim();
    final desc = description.text.trim();
    final deadlineText = deadline.text.trim();
    final priority = selectedPriority.value;

    final hasEmployee = chipEmployee.isNotEmpty;
    // final hasAssignees = chipAssignees.isNotEmpty;

    final isValid =
        client != null && client.id.isNotEmpty &&
            headingText.isNotEmpty &&
            desc.isNotEmpty &&
            deadlineText.isNotEmpty &&
            priority != null && priority.isNotEmpty &&
            hasEmployee
            // && hasAssignees
    ;

    isTokenReady.value = isValid;
  }

  void selectClient(ClientModel client) {
    if (_lastClientId == client.id) return;

    _lastClientId = client.id;
    selectedClient.value = client;

    // employeeList.clear();
    // assigneesList.clear();
    chipEmployee.clear();
    // chipAssignees.clear();

    // callToLoadEmployeeList();
    // callToLoadAssigneesList();

    validateForm();
  }

  void showConfirmDialog() {
    AppDialog.confirm(
      title: "Discard this token?",
      description: "You have unsaved changes.  If you go back now, your entered details will be lost.",
      confirmText: "Stay Here",
      cancelText: "Discard",
      cancelClick: (){
        Get.back(); Get.back();
        },
      dialogWidth: Get.width * 0.75
    );
  }


  Future callToLoadClientList()async{
    if(isLoadingClient.value) return;
    try{
      if(clientList.isNotEmpty) return;

      isLoadingClient.value = true;
      final companyId = await _appStorage.secureStorageRead('${SecureStorageKey.companyId}');
      if(companyId == null || companyId.isEmpty){
        throw Exception("CompanyId not found in storage");
      }
      final List<ClientModel> result = await _tokenRepository.loadClientList(companyId:companyId);

      clientList.assignAll(result);

    }catch (e){
      final mess = ErrorHandler.getErrorMessage(e);
      Get.snackbar("Error", mess);
    }finally{
      isLoadingClient.value = false;
    }
  }


  Future callToGenerateToken()async{
    if(isLoadingGenerateToken.value) return;
    try{
      isLoadingGenerateToken.value = true;

      final companyId = await _appStorage.secureStorageRead('${SecureStorageKey.companyId}');
      if(companyId == null || companyId.isEmpty){
        throw Exception("CompanyId not found in storage");
      }
      final clientId = selectedClient.value?.id;
      if (clientId == null) {
        throw Exception("Client not selected");
      }

      final selectedDateValue = selectedDate.value;
      if (selectedDateValue == null) {
        throw Exception("Date not selected");
      }

      final GenerateTokenModel generateTokenModel = GenerateTokenModel(
          companyId: companyId,
          clientId: _lastClientId!,
          title: heading.text.trim(),
          employeeIds: chipEmployee.map((data)=>data.id).toList(),
          description: description.text.trim(),
          scheduleDate: selectedDateValue,
          priority: selectedPriority.value!,
          attachmentsDocs: selectedDocs
      );

      print(generateTokenModel);

       final token = await _tokenRepository.generateToken(generateTokenModel: generateTokenModel);

       // add token in token list
      final tokenCtrl = Get.find<TokenController>();
      tokenCtrl.addToken(
        TokenListModel.fromGenerateToken(token),
      );
      Get.back();

    }catch (e){
      final mess = ErrorHandler.getErrorMessage(e);
      Get.snackbar("Error", mess);
    }finally{
      isLoadingGenerateToken.value = false;
    }
  }


  @override
  void onInit() {
    super.onInit();
    callToLoadClientList();

    // callToLoadEmployeeList();
    Get.put(PeopleDropdownController(), tag: "employee");
    Get.put(AnchoredDropdownController(), tag: "Select Client");
    Get.put(AnchoredDropdownController(), tag: "Set Priority");

    heading.addListener(validateForm);
    description.addListener(validateForm);
    deadline.addListener(validateForm);
    chipEmployee.listen((_) => validateForm());

    // chipAssignees.listen((_) => validateForm());
  }


  @override
  void onClose() {
    print("dispose all new token controller .....................................");
    heading.dispose();
    employee.dispose();
    description.dispose();
    deadline.dispose();
    super.onClose();
  }
}