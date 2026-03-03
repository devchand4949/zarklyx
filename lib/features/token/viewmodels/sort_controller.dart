import 'package:get/get.dart';
import 'package:jarkly/features/token/viewmodels/token_controller.dart';

class FilterOption {
  final String label;
  final String sortBy;
  final String sortOrder;

  FilterOption({
    required this.label,
    required this.sortBy,
    required this.sortOrder,
  });
}

class SortController extends GetxController {

  final RxList<FilterOption> filters = <FilterOption>[
    FilterOption(
      label: "Title (A to Z)",
      sortBy: "title",
      sortOrder: "asc",
    ),
    FilterOption(
      label: "Title (Z to A)",
      sortBy: "title",
      sortOrder: "desc",
    ),
    FilterOption(
      label: "Recently Added",
      sortBy: "createdAt",
      sortOrder: "desc",
    ),
    FilterOption(
      label: "Active Projects",
      sortBy: "status",
      sortOrder: "asc",
    ),
    FilterOption(
      label: "Completed Projects",
      sortBy: "overallStatus",
      sortOrder: "desc",
    ),
  ].obs;

  final TokenController tokenController = Get.find();

  void selectFilter(FilterOption option) {
    final Map<String, dynamic> query = {
      "sortBy": option.sortBy,
      "sortOrder": option.sortOrder,
    };

    tokenController.callToLoadTokenList(filters: query);

    Get.back();
  }

  void clearFilter() {

    tokenController.callToLoadTokenList(
      filters: {
        "sortBy": "title",
        "sortOrder": "asc",
      },
    );

    Get.back();
  }
}