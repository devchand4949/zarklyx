import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jarkly/core/common_widgets/image_sources.dart';
import 'package:jarkly/core/constants/sources.dart';
import 'package:jarkly/core/storage/app_storage.dart';
import 'package:jarkly/features/attendance/view/attendance_page.dart';
import 'package:jarkly/features/clients/view/client_page.dart';
import 'package:jarkly/features/cloud/view/cloud_page.dart';
import 'package:jarkly/features/employee/view/employee_page.dart';
import 'package:jarkly/features/home/view/dashboard_page.dart';
import 'package:jarkly/features/influencer/view/influencer_page.dart';
import 'package:jarkly/features/project/view/project_page.dart';
import 'package:jarkly/features/smm/view/smm_page.dart';
import 'package:jarkly/features/token/view/token_page.dart';
import '../model/menu_item_model.dart';

class HomeController extends GetxController {
  /// selected bottom bar index (Home = 0)
  final RxInt selectedBottomIndex = 0.obs;
  final RxString appBarTitle = 'Dashboard'.obs;

  final RxString selectedBottomIndexName = "".obs;

  /// panel open / close
  final RxBool isPanelOpen = false.obs;

  /// edit mode
  final RxBool isEditMode = false.obs;

  /// current page
  final Rx<Widget> currentPage = Rx<Widget>(const Center(child: Text("Home")));

  /// static home item
  final MenuItemModel homeItem =  MenuItemModel(
    icon: AppSources.home,
    label: 'Home',
    page: DashboardPage()
  );

  /// all items
  final List<MenuItemModel> allItems = [
    const MenuItemModel(
      icon: AppSources.calendar_month,
      label: 'Attendance',
      page: AttendancePage(),
    ),
    const MenuItemModel(
      icon: AppSources.kid_star,
      label: 'Influencer',
      page: InfluencerPage(),
    ),
    const MenuItemModel(
      icon: AppSources.cloud,
      label: 'Cloud',
      page: CloudPage(),
    ),
    const MenuItemModel(
      icon: AppSources.group,
      label: 'Employee',
      page: EmployeePage()
    ),
    const MenuItemModel(
      icon: AppSources.group,
      label: 'Client',
      page: ClientPage(),
    ),
    MenuItemModel(
      icon: AppSources.file_present,
      label: 'Tokens',
      page: TokenPage(),
    ),
    const MenuItemModel(
      icon: AppSources.text_snippet,
      label: 'SMM',
      page: SmmPage(),
    ),
    const MenuItemModel(
      icon: AppSources.folder_open,
      label: 'Project',
      page: ProjectPage()
    ),
  ];

  /// bottom bar dynamic items (3)
  late RxList<MenuItemModel> dynamicBarItems;

  /// temp selection in edit mode
  late RxSet<MenuItemModel> editSelection;

  @override
  void onInit() {
    super.onInit();
    dynamicBarItems = RxList<MenuItemModel>([
      allItems[0],
      allItems[1],
      allItems[2],
    ]);
    editSelection = {...dynamicBarItems}.obs;

  }

  /// open / close panel
  void togglePanel() {
    // if edit mode on and press circle button then close edit mode
    if(isEditMode.value == true){
      isEditMode.value = false;
    }
    isPanelOpen.toggle();
  }

  /// page change
  void changePage(
      Widget page, {
        int? bottomIndex,
        String? title,
      }) {
    currentPage.value = page;

    if (bottomIndex != null) {
      selectedBottomIndex.value = bottomIndex;
    }

    if (title != null) {
      appBarTitle.value = title;
    }

    isPanelOpen.value = false;
  }



  /// enter edit mode
  void enterEditMode() {
    isEditMode.value = true;
    editSelection.value = {...dynamicBarItems};
  }

  /// cancel edit
  void cancelEdit() {
    isEditMode.value = false;
    editSelection.clear();
  }

  /// save edit
  void saveEdit() {
    if (editSelection.length != 3) return;
    dynamicBarItems.value = editSelection.toList();
    isEditMode.value = false;
  }

  /// reset edit
  void resetEdit() {
    editSelection.value = {...dynamicBarItems};
  }

  /// bottom bar items
  List<MenuItemModel> get bottomBarItems =>
      [homeItem, ...dynamicBarItems];

  /// grid items
  List<MenuItemModel> get gridItems {
    if (isEditMode.value) return allItems;
    return allItems
        .where((e) => !dynamicBarItems.contains(e))
        .toList();
  }
}

