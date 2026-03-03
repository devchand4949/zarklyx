import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jarkly/core/errors/error_handler.dart';
import 'package:jarkly/features/token/model/token_model.dart';
import 'package:jarkly/features/token/token_repository.dart';
import 'package:jarkly/features/token/view/sort_page.dart';

import 'package:jarkly/features/token/viewmodels/sort_controller.dart';
import '../../../routes.dart' show Routes;
import 'employee_controller.dart';


class FilterOption {
  final String title;
  final int count;

  FilterOption(this.title, this.count);
}

class TokenController extends GetxController{
  TokenController(this._tokenRepository);

  final TokenRepository _tokenRepository;

  final RxBool isLoading = false.obs;
  final RxList<TokenListModel> tokenList = <TokenListModel>[].obs;

  /// current active filters
  final RxMap<String, dynamic> currentFilters = <String, dynamic>{}.obs;
  late final EmployeeListController employeeCtrl;

  final int limit = 8;
  int currentPage = 1;
  int totalPages = 1;

  final RxBool isFetchingMore = false.obs;
  final ScrollController scrollController = ScrollController();

  void addToken(TokenListModel token) {
    tokenList.insert(0, token); // top pe add
  }

  void openSortSheet() {
    if (!Get.isRegistered<SortController>()) {
      Get.put(SortController());
    }

    Get.bottomSheet(
      TokenSortPage(),
      isScrollControlled: true,
      enterBottomSheetDuration: const Duration(milliseconds: 400),
      exitBottomSheetDuration: const Duration(milliseconds: 400),
    );
  }

  void openNewToken(){
    Get.toNamed(Routes.token_newToken_screen);
  }

  Future<void> callToLoadTokenList({Map<String, dynamic>? filters})async{
    if(isLoading.value) return;
    try{
      isLoading.value = true;
      currentPage = 1;

      if (filters != null) {
        currentFilters.assignAll(filters);
      }

      final result = await _tokenRepository.loadTokenList(
        page: currentPage,
        limit: limit,
        filters: currentFilters.isEmpty ? null : currentFilters,
      );

      tokenList.assignAll(result.data.tickets);
      totalPages = result.data.pagination.totalPages;

    }catch (e){
    final msg = ErrorHandler.getErrorMessage(e);
    Get.snackbar('Error', msg);
    }finally{
      isLoading.value = false;
    }
  }

  Future<void> loadMoreTokens() async {
    if (isFetchingMore.value) return;
    if (currentPage >= totalPages) return;

    try {
      isFetchingMore.value = true;
      currentPage++;

      final response = await _tokenRepository.loadTokenList(
        page: currentPage,
        limit: limit,
        filters: currentFilters.isEmpty ? null : currentFilters,
      );

      tokenList.addAll(response.data.tickets);

    } catch (e) {
      currentPage--; // rollback
    } finally {
      isFetchingMore.value = false;
    }
  }
  
  @override
  void onInit() {
    super.onInit();
    callToLoadTokenList(); // first call

    scrollController.addListener((){
      if(scrollController.position.pixels >= scrollController.position.maxScrollExtent - 200 ){
          loadMoreTokens();
        }
    });
  }

  @override
  void onReady() {
    if(!Get.isRegistered<EmployeeListController>()){
      Get.put<EmployeeListController>(EmployeeListController(Get.find<TokenRepository>()),);
    }
    employeeCtrl = Get.find<EmployeeListController>();
    employeeCtrl.loadEmployees(); // or ensureLoaded()
    super.onReady();
  }

  void clearFilters() {
    currentFilters.clear();
    callToLoadTokenList();
    if (Get.isRegistered<EmployeeListController>()) {
      Get.delete<EmployeeListController>();
    }
  }
}