import 'package:get/get.dart';
import 'package:jarkly/features/token/viewmodels/token_controller.dart';

class FilterOption {
  final String title;
  final int count;

  FilterOption(this.title, this.count);
}

class FilterController extends GetxController{

  final TokenController tokenController = Get.find();

  final List<String> filterLabel = [
    "Status",
    "Task Group",
    "Reporters",
    "Assignees",
    "Employee"
  ];

  final List<FilterOption> status = [
    FilterOption("Pending", 1),
    FilterOption("Processing", 5),
    FilterOption("Hold", 4),
    FilterOption("Review", 2),
    FilterOption("Changes", 1),
    FilterOption("Completed", 1),
  ];
  final List<FilterOption> taskGroup = [
    FilterOption("Design", 1),
    FilterOption("Development", 5),
    FilterOption("Testing", 4),
    FilterOption("Marketing", 2),
    FilterOption("Project Management", 1),
  ];
  final List<FilterOption> reporters = [
    FilterOption("Nitin Jems", 9),
    FilterOption("Nayan Roy", 5),
    FilterOption("Nayan Foy", 7),
    FilterOption("Nayan Voy", 2),
    FilterOption("Nayan Koy", 1),
  ];
  final List<FilterOption> assignees = [
    FilterOption("David Jems", 9),
    FilterOption("Nayan Roy", 5),
    FilterOption("David Foy", 7),
    FilterOption("Nayan Voy", 2),
    FilterOption("David Koy", 1),
  ];
  final List<FilterOption> employee = [
    FilterOption("David Jems", 9),
    FilterOption("Nayan Roy", 5),
    FilterOption("David Foy", 7),
    FilterOption("Nayan Voy", 2),
    FilterOption("David Koy", 1),
  ];


  final RxInt selectedIndex = 0.obs;

  ///  Right-side dynamic list
  final RxList<FilterOption> currentOptions = <FilterOption>[].obs;
  ///  Selected options (multi-select)
  final RxSet<String> selectedOptions = <String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    loadOptions(0);
  }

  void selectIndex(int index){
    selectedIndex.value = index;
    loadOptions(index);
  }

  void loadOptions(int index) {
    switch (index) {
      case 0:
        currentOptions.assignAll(status);
        break;
      case 1:
        currentOptions.assignAll(taskGroup);
        break;
      case 2:
        currentOptions.assignAll(reporters);
        break;
      case 3:
        currentOptions.assignAll(assignees);
        break;
      case 4:
        currentOptions.assignAll(employee);
        break;
      default:
        currentOptions.assignAll(status);
    }
  }

  void toggleOption(String value) {
    if (selectedOptions.contains(value)) {
      selectedOptions.remove(value);
    } else {
      selectedOptions.add(value);
    }
  }

  void applyFilter() {
    final key = filterLabel[selectedIndex.value]
        .toLowerCase()
        .replaceAll(" ", "_");

    final Map<String, dynamic> query = {
      key: selectedOptions.join(","),
    };

    tokenController.callToLoadTokenList(filters: query);

    Get.back();
  }

  void clearFilter() {
    selectedOptions.clear();
    tokenController.clearFilters();
    Get.back();
  }

}
