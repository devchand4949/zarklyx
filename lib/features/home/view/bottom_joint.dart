import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jarkly/core/common_widgets/image_sources.dart';
import 'package:jarkly/core/constants/app_color.dart';
import '../../../core/common_widgets/my_responsive.dart';
import '../../authentication/view/auth_widget/auth_help_style.dart';
import '../viewmodel/home_controller.dart';
import '../model/menu_item_model.dart';

class BottomJoint extends GetView<HomeController> {
  const BottomJoint({super.key});

  @override
  Widget build(BuildContext context) {

    return Material(
      elevation: 12,
      color: AppColors.myWhite,
      child: SizedBox(
        height: 370,
        child: Column(
          children: [
            /// 🔹 BOTTOM BAR + CENTER BUTTON
            SizedBox(
              height: 80,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  /// Bottom bar
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: SizedBox(
                      height: 80,
                      child: Obx((){
                        final bottomItems = controller.bottomBarItems;
                        return Row(
                          children: List.generate(bottomItems.length + 1, (i) {
                            if (i == 2) {
                              //  CENTER GAP
                              return const SizedBox(width: 40);
                            }

                            final index = i > 2 ? i - 1 : i;
                            final MenuItemModel item = bottomItems[index];
                            final bool isSelected = controller.selectedBottomIndex.value == index;

                            return Expanded(
                              child: GestureDetector(
                                onTap: () => controller.changePage(
                                  item.page,
                                  bottomIndex: index,
                                  title: item.label,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    AppImage(
                                        path: item.icon,
                                        sourceType: ImageSourceType.svg,
                                        color: isSelected ? AppColors.myTealCyan : AppColors.myBlackLight,
                                        height: 20,
                                        width: 20,
                                    ),
                                    SizedBox(height: 5),
                                    ResponsiveText(
                                      item.label,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: isSelected ? AppColors.myTealCyan : AppColors.myCancelButtonColor,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
                        );
                      })
                    ),
                  ),

                  ///  CENTER BUTTON
                  Positioned(
                    top: -30,
                    child: GestureDetector(
                      onTap: controller.togglePanel,
                      child: Obx(
                        () => Container(
                          height: 60,
                          width: 60,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                AppColors.myTealDark,
                                AppColors.myTealCyan,
                              ],
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: AnimatedRotation(
                            turns: controller.isPanelOpen.value ? 0.12 : 0.0,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                            child: Icon(
                              Icons.dashboard_customize_rounded,
                              color: AppColors.myWhite,
                              size: 30,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Divider(thickness: 0.5,),

            ///  GRID ITEMS
            Expanded(
              child: Obx(
                () => Container(
                  margin: EdgeInsets.all(10),
                  padding: EdgeInsets.only(top: 10),
                  child: GridView.count(
                    crossAxisCount: 4,
                    children: controller.gridItems.map((item) {
                      final selected = controller.editSelection.contains(item);

                      return GestureDetector(
                        onTap: () {
                          if (!controller.isEditMode.value) {
                            controller.changePage(item.page,title: item.label);
                          } else {
                            if (!selected && controller.editSelection.length == 3)
                              return;

                            selected
                                ? controller.editSelection.remove(item)
                                : controller.editSelection.add(item);
                          }
                        },
                        child: Center(
                          child: Stack(
                            alignment: Alignment.topRight,
                            children: [
                              BottomAppbarContent(
                                icon: item.icon,
                                title: item.label,
                              ),
                              if (controller.isEditMode.value)
                                 ClipRRect(
                                borderRadius: BorderRadiusGeometry.circular(50),
                                child: Container(
                                  margin: const EdgeInsets.all(8),
                                  height: 16,
                                  width: 16,
                                  decoration: BoxDecoration(
                                    color: selected
                                        ? AppColors.myTealCyan
                                        : AppColors.myLightGrey,
                                    shape: BoxShape.circle,
                                  ),
                                  child: selected
                                      ? const Icon(
                                    CupertinoIcons.check_mark,
                                    size: 12,
                                    color: Colors.white,
                                  )
                                      : null,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),

            const Divider(thickness: 0.5),

            ///  ACTION BUTTONS
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (!controller.isEditMode.value)
                    Align(
                      alignment: Alignment.centerRight,
                      child: MyTextButtonWithIcon(
                        name: 'Edit',
                        onTap: controller.enterEditMode,
                        icon: Icons.edit,
                        color: AppColors.myTealCyan,
                      ),
                    ),
                  if (controller.isEditMode.value) ...[
                    // reset button................
                    Align(
                      alignment: Alignment.centerLeft,
                      child: MyTextButtonWithIcon(
                        name: 'Reset',
                        onTap: controller.resetEdit,
                        icon: controller.isEditMode.value ? null : Icons.edit,
                        color: AppColors.myTealCyan,
                      ),
                    ),

                    if(controller.isEditMode.value)
                      Spacer(),

                    // cancel button...............
                    MyTextButton(
                      name:'Cancel',
                      onTap: controller.cancelEdit,
                      color: AppColors.myCancelButtonColor,
                    ),
                    // save button...................
                    MyTextButton(
                      name:'Save',
                      onTap: controller.saveEdit
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 20,),
            ResponsiveSizedBox(),

            /// bottom drag indicator
            Container(
              height: 5,
              width: 130,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: AppColors.myLightGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class BottomAppbarContent extends StatelessWidget {
  final String icon;
  final String title;
  const BottomAppbarContent({super.key, required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return ResponsivePadding(
      horizontal: 10,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: AppColors.myWhiteLightBg,
                shape: BoxShape.circle
            ),
            child: AppImage(
              path: icon,
              sourceType: ImageSourceType.svg,
              height: 16,
              width: 16,
              color: AppColors.myBlackLight,
            ),
          ),
          ResponsiveSizedBox(height: 10,),
          ResponsiveText(title, fontSize: 9,fontWeight: FontWeight.w700,color: AppColors.myCancelButtonColor,)
        ],
      ),
    );
  }
}
