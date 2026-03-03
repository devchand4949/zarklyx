import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import '../../model/peeople_seach_model.dart';

class PeopleDropdownController extends GetxController {
  final RxList<ReporterAssigneesModel> items = <ReporterAssigneesModel>[].obs;
  final RxList<ReporterAssigneesModel> filteredItems = <ReporterAssigneesModel>[].obs;

  final RxBool isOpen = false.obs;

  void init(List<ReporterAssigneesModel> data) {
    items.assignAll(data);
    filteredItems.assignAll(data);
  }

  void toggle() => isOpen.value = !isOpen.value;
  void close() => isOpen.value = false;

  void search(String query) {
    if (query.isEmpty) {
      filteredItems.assignAll(items);
    } else {
      filteredItems.assignAll(
        items.where(
              (e){
                final fullName = '${e.firstName} ${e.lastName}';
                return fullName.toLowerCase().contains(query.toLowerCase());
              },
        ),
      );
    }
  }
}
