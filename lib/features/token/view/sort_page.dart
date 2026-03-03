import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/core/constants/app_color.dart';
import 'package:jarkly/features/home/view/componants/outline_button.dart';
import 'package:jarkly/features/token/viewmodels/sort_controller.dart';


class TokenSortPage extends GetView<SortController> {
  const TokenSortPage({super.key});

  @override
  Widget build(BuildContext context) {
    final sizeBox = Column(
      children: [
        Divider(color: AppColors.myLightGrey,thickness: 0.2,),
      ],
    );
      return Container(
        height: Get.height * 0.55,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.only(top: 8,left: 15,right: 15),
              height: 50,
              width: double.infinity,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  ResponsiveText(
                    "Sort",
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                  Positioned(
                    right: 0,
                    child: IconButton(
                      onPressed: Get.back,
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ),
                ],
              ),
            ),

            Divider(color: AppColors.myLightGrey,thickness: 0.7,),


            Obx(() {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: controller.filters.map((filter) {

                  return ResponsivePadding(
                    horizontal: 15,vertical: 0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyElevatedButton(
                          title: filter.label,
                          fontWeight: FontWeight.w500,
                          titleColor:  AppColors.myBlack,
                          onTap: () => controller.selectFilter(filter),
                          alignment: Alignment.centerLeft,
                          bgColor: Colors.transparent,
                          borderColor: Colors.transparent,
                          padding: EdgeInsets.only(left: 15),
                        ),
                        sizeBox
                      ],
                    )
                  );
                }).toList(),
              );
            })
          ],
        ),
      );
  }
}
