import 'package:get/get.dart';

class AnchoredDropdownController extends GetxController {
  final RxList<String> items = <String>[].obs;
  final RxList<String> filteredItems = <String>[].obs;

  final RxnString selectedValue = RxnString();
  final RxBool isOpen = false.obs;

  void init(List<String> data) {
    items.assignAll(data);
    filteredItems.assignAll(data);
  }

  void open() => isOpen.value = true;
  void close() => isOpen.value = false;

  void toggle() => isOpen.value = !isOpen.value;

  void search(String query) {
    if (query.isEmpty) {
      filteredItems.assignAll(items);
    } else {
      filteredItems.assignAll(
        items
            .where((e) =>
            e.toLowerCase().contains(query.toLowerCase()))
            .toList(),
      );
    }
  }

  void select(String value) {
    selectedValue.value = value;
    close();
  }
}
