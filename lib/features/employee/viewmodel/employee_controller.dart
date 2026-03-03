import 'package:get/get.dart';

class EmployeeController extends GetxController {
  final RxSet<int> openIndexes = <int>{}.obs;

  void toggle(int index) {
    if (openIndexes.contains(index)) {
      openIndexes.remove(index);
    } else {
      openIndexes.add(index);
    }
  }

  bool isOpen(int index) => openIndexes.contains(index);
}