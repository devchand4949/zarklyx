import 'package:get/get.dart';
import 'package:jarkly/core/errors/error_handler.dart';
import 'package:jarkly/features/token/model/token_model.dart';
import 'package:jarkly/features/token/token_repository.dart';
import 'package:jarkly/features/token/view/componants/show_token/download_option.dart';
import 'package:jarkly/features/token/view/componants/show_token/manage_token.dart';
import 'package:jarkly/features/token/view/componants/token_dialog_box.dart';
import 'package:jarkly/features/token/viewmodels/show_token/download_attachment_controller.dart';
import 'package:jarkly/features/token/viewmodels/show_token/manage_token_controller.dart';
import 'package:jarkly/features/token/viewmodels/token_controller.dart';
import '../model/new_token_models.dart';

class ShowTokenController extends GetxController {
  ShowTokenController(this._tokenRepository);
  final TokenRepository _tokenRepository;

  final List<String> statusList = [
    'Progress',
    'Review',
    'Processing',
    'Pending',
    'changes',
    'completed',
  ];

  final RxString selectedStatus = ''.obs; //  created ONCE
  final RxBool isLoading = false.obs;
  final RxBool isLoadingDelete = false.obs;
  /// Single ticket details
  final Rxn<TicketDetailsResponse> tokenData = Rxn<TicketDetailsResponse>();
  final Map<String, TicketDetailsResponse> tokenCache = {};

  List<NewTokenChipModel> get oldEmployees {
    final data = tokenData.value;
    if (data == null) return [];

    return data.data.assignments.map((a) {
      return NewTokenChipModel(
        id: a.employee.id,
        firstName: a.employee.user.firstName,
        lastName: a.employee.user.lastName,
        imageUrl: a.employee.profilePhoto,
      );
    }).toList();
  }

  void selectStatus(String value){
    selectedStatus.value = value;
  }

  @override
  void onInit() {
    super.onInit(); //  always first

    final args = Get.arguments as Map<String, dynamic>?;

    if (args == null) {
      throw Exception("No arguments provided");
    }

    selectedStatus.value = statusList.first;

    if (args['tokenId'] != null) {
      callToLoadIndexToken(tokenId: args['tokenId']);
    }
    else if (args['tokenNumber'] != null) {
      callToLoadSearchToken(tokenNumber: args['tokenNumber']);
    }
    else {
      throw Exception("tokenId or tokenNumber is required");
    }

    //  sync selectedStatus AFTER API loads
    ever(tokenData, (response) {
      final apiStatus = response?.data.overallStatus;
      if (apiStatus != null && apiStatus.isNotEmpty) {
        selectedStatus.value = apiStatus;
      }
    });
  }

  void deleteToken() {
    final tokenId = tokenData.value?.data.id;
    if (tokenId == null) return;

    AppDialog.confirm(
      title: "Delete this Token?",
      description:
      "Are you sure you want to remove this token? Once deleted, it cannot be recovered.",
      confirmText: "Confirm & Delete",
      cancelText: "Cancel",
      onConfirm: () async {
        Get.back(); // close dialog
        await callToDeleteToken(tokenId: tokenId);
      },
      dialogWidth: Get.width * 0.75,
    );
  }

  void showGallery() {
    AppDialog.confirm(
      cancelClick: (){
        Get.back();
        Get.delete<DownLoadAttachmentController>();
      },
        child: DownloadOption(imageList: tokenData.value!.data.attachments.map((a) => a.attachmentPath).toList())
    );
  }


  void manageToken() {
    final data = tokenData.value?.data;
    if (data == null) return;

    final DateTime deadline = tokenData.value!.data.expectedDate!.toLocal();

    if(!Get.isRegistered<ManageTokenController>()){
      Get.put(
        ManageTokenController(
          _tokenRepository,
          tokenId: tokenData.value!.data.id,
          deadLine:deadline,
          oldEmployee: oldEmployees,
        ),
      );
    }

    AppDialog.confirm(
      child: ManageToken(),
      cancelClick: () {
        Get.back();
        Get.delete<ManageTokenController>();
      },
    );
  }

  Future<void> callToLoadIndexToken({required String tokenId})async{
    if(isLoading.value) return;
    // if token present in cache does not call api......
    if (tokenCache.containsKey(tokenId)) {
      tokenData.value = tokenCache[tokenId];
      return;
    }

    try{
      isLoading.value = true;

      final result = await _tokenRepository.loadIndexToken(tokenId: tokenId);

      tokenData.value = result;
      tokenCache[tokenId] = result;
    }catch (e){
      final msg = ErrorHandler.getErrorMessage(e);
      Get.snackbar('Error', msg);
    }finally{
      isLoading.value = false;
    }
  }

  Future<void> callToLoadSearchToken({required String tokenNumber})async{
    if(isLoading.value) return;
    try{
      isLoading.value = true;

      final result = await _tokenRepository.searchToken(tokenNumber: tokenNumber);

      tokenData.value = result;
    }catch (e){
      final msg = ErrorHandler.getErrorMessage(e);
      Get.snackbar('Error', msg);
    }finally{
      isLoading.value = false;
    }
  }

  Future<void> callToDeleteToken({required String tokenId})async{
    if(isLoadingDelete.value) return;
    try{
      isLoadingDelete.value = true;

      await _tokenRepository.deleteToken(tokenId: tokenId);

      //  remove token from list controller
      if (Get.isRegistered<TokenController>()) {
        final tokenController = Get.find<TokenController>();
        tokenController.tokenList.removeWhere((t) => t.id == tokenId);
      }

      Get.back(); //  go back from details screen
      Get.snackbar("Success", "Token deleted successfully");
    }catch (e){
      final msg = ErrorHandler.getErrorMessage(e);
      Get.snackbar('Error', msg);
    }finally{
      isLoadingDelete.value = false;
    }
  }



}
