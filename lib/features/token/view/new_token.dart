import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/core/constants/app_color.dart';
import 'package:jarkly/features/token/model/peeople_seach_model.dart';
import 'package:jarkly/features/token/view/componants/new_token/attached_icon_button.dart';
import 'package:jarkly/features/token/view/componants/new_token_chip.dart';
import 'package:jarkly/features/token/view/componants/new_token_input.dart';
import 'package:jarkly/features/token/viewmodels/new_token_controller.dart';
import '../../home/view/componants/outline_button.dart';
import '../model/new_token_models.dart';
import '../viewmodels/employee_controller.dart';
import 'componants/new_token_dropdown.dart';
import 'componants/new_token_people_search_dropdown.dart';

class NewToken extends GetView<NewTokenController> {
    NewToken({super.key});

   final employeeCtl = Get.find<EmployeeListController>();
  @override
  Widget build(BuildContext context) {
    final divider = Divider(color: AppColors.myLightGrey, thickness: 0.5);
    final sizeBox6 = SizedBox(height: 6);
    final sizeBox10 = SizedBox(height: 10);


    return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) async {
          if (didPop) return;

          if (controller.isTokenReady == true) {
            controller.showConfirmDialog();
          } else {
            Get.back();
          }
        },
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: AppColors.myTokenNotUpper,
            title: ResponsiveText(
              "New Token",
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
          body: ResponsivePadding(
            horizontal: 25,
            vertical: 25,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  /// token details..................
                  Obx(() {
                    return AnchoredSearchDropdown(
                      title: "Token Details",
                      hint: "Select Client",
                      items: controller.clientFullNames,
                      value: controller.selectedClient.value == null
                          ? null
                          : "${controller.selectedClient.value!.clientFirstName} ${controller.selectedClient.value!.clientLastName}",
                      onSelected: (val) {
                        final model = controller.clientList.firstWhere(
                              (e) => "${e.clientFirstName} ${e.clientLastName}" == val,
                        );

                        controller.selectClient(model);
                      },
                    );
                  }),
                  sizeBox6,
                  // heading..............
                  NewTokenInput(
                    hint: "Enter Heading",
                    controller: controller.heading,
                  ),
                  sizeBox6,
                  divider,
                  sizeBox10,

                  /// people.........................
                  Obx((){
                    return PeopleSearchDropdown(
                      tag: "employee",
                      title: "People",
                      hint: 'Employee',
                      items: employeeCtl.employeeList.map((e) =>
                          ReporterAssigneesModel(id: e.id, firstName: e.firstName, lastName: e.lastName,)).toList(),
                      onSelected: (user) {
                        print("/////////////////////////////////////////////////");

                        print('Selected user id: ${user.id}'); //  THIS is what you want

                        print("/////////////////////////////////////////////////");
                        final alreadyAdded = controller.chipEmployee.any(
                              (e) => e.id == user.id,
                        );

                        if (alreadyAdded) return;

                        controller.chipEmployee.add(
                            NewTokenChipModel(id: user.id, firstName: user.firstName, lastName: user.lastName,imageUrl: user.imageUrl)
                        );
                      },
                    );
                  }),
                  // people chip......................
                  sizeBox10,
                  Obx(() {
                    return SizedBox(
                      width: double.infinity, //  THIS IS THE FIX without not start left side
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.start,
                        crossAxisAlignment: WrapCrossAlignment.start,
                        children: List.generate(controller.chipEmployee.length, (
                            index,
                            ) {
                          final item = controller.chipEmployee[index];
                          return NewTokenChip(
                            imageUrl: item.imageUrl,
                            userName: item.fullName,
                            bgColor: AppColors.reporterChip,
                            onDelete: () => controller.chipEmployee.removeAt(index),
                          );
                        }),
                      ),
                    );
                  }),
                  sizeBox6,

                  /// description and files................
                  NewTokenInput(
                    title: "Description & Files",
                    hint: "Enter here",
                    controller: controller.description,
                    fieldHeight: 130,
                    maxLines: 5,
                    minLines: 5,
                  ),
                  // doc attachment.........................
                  AttachedIconButton(onTap: () => controller.pickDocuments(),),
                  divider,
                  sizeBox10,

                  ///Schedule & Priority.........................
                  NewTokenInput(
                    title: "Schedule & Priority",
                    hint: "Deadline",
                    controller: controller.deadline,
                    child: IconButton(
                      onPressed: () => controller.pickDate(context),
                      icon: Icon(Icons.calendar_today,size: 20,),
                    ),
                  ),
                  sizeBox6,
                  // Set Priority.........................
                  Obx(() {
                    return AnchoredSearchDropdown(
                      hint: "Set Priority",
                      items: controller.priorityList,
                      value: controller.selectedPriority.value,
                      onSelected: (val) {
                        controller.selectPriority(val);
                      },
                    );
                  }),
                  sizeBox10,
                  sizeBox10,
                  sizeBox10,
                ],
              ),
            ),
          ),
          bottomNavigationBar: ResponsivePadding(
              horizontal: 25,
              bottom: 20,
              child: Obx((){
                return MyElevatedButton(
                  title: "Generate Token",
                  onTap: () => controller.isTokenReady.value ? controller.callToGenerateToken() : null,
                  titleColor: AppColors.myWhite,
                  bgColor: controller.isTokenReady.value ? AppColors.myTealCyan : AppColors.myHighLight,
                  borderColor: controller.isTokenReady.value ? AppColors.myTealCyan : AppColors.myHighLight,
                  borderRadius: 45,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                );
              })
          ),
        )
    );
  }
}
