import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jarkly/core/constants/app_color.dart';
import 'package:jarkly/features/authentication/view/auth_widget/auth_help_style.dart';
import 'package:jarkly/features/token/model/new_token_models.dart';
import 'package:jarkly/features/token/model/peeople_seach_model.dart';
import 'package:jarkly/features/token/view/componants/new_token_input.dart';
import 'package:jarkly/features/token/viewmodels/show_token/manage_token_controller.dart';

import '../new_token_chip.dart';
import '../new_token_people_search_dropdown.dart';


class ManageToken extends GetView<ManageTokenController> {
  const ManageToken({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        NewTokenInput(
          title: "Deadline",
          hint: "DD / MM / YYYY",
          controller: controller.deadlineController,
          isBorderShow: true,
          child: IconButton(
            onPressed: () => controller.pickDate(context),
            icon: Icon(Icons.calendar_today,size: 20,),
          ),
        ),
        const SizedBox(height: 10,),

        /// people.........................
        Obx((){
          return PeopleSearchDropdown(
            tag: "employee",
            title: "People",
            hint: 'Employee',
            items: controller.employeeList.map((e) =>
                ReporterAssigneesModel(id: e.id, firstName: e.firstName, lastName: e.lastName,)).toList(),
            isBorderShow: true,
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
        const SizedBox(height: 10,),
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
        const SizedBox(height: 10,),

        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            MyTextButton(name: 'Cancel', onTap: ()=>controller.cancel(),color: AppColors.myLightGrey,),
            MyTextButton(name: 'Save', onTap: ()=>controller.save()),
          ],
        )

      ],
    );
  }
}
