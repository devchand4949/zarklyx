import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/core/constants/app_color.dart';
import 'package:jarkly/features/home/view/componants/outline_button.dart';
import 'package:jarkly/features/token/view/componants/filter_button.dart';
import 'package:jarkly/features/token/viewmodels/filter_controller.dart';
import 'package:jarkly/features/token/viewmodels/token_controller.dart';

class TokenFilterPage extends GetView<FilterController> {
  const TokenFilterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        title: ResponsiveText(
          "Filter",
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1, //
            color: AppColors.myTealCyan,
          ),
        ),
      ),
      body: Row(
        children: [
          // filter button..............
          Flexible(
            flex: 3,
            child: Container(
                color: AppColors.myWhiteLightBg,
                child: Obx(
                      () => Column(
                    children: List.generate(
                      controller.filterLabel.length,
                          (index) {
                        final isSelected =
                            controller.selectedIndex.value == index;

                        return FilterButton(
                          title: controller.filterLabel[index],
                          onTap: () => controller.selectIndex(index),
                          bgColor:
                          isSelected ? AppColors.myTealCyan : Colors.transparent,
                          titleColor:
                          isSelected ? AppColors.myWhite : AppColors.myBlack,
                        );
                      },
                    ),
                  ),
                ),

              ),
            ),
          //filter option...............
          Flexible(
              flex: 5,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 8),
                color: AppColors.myWhite,
                child: Obx(
                      () => Column(
                    children: List.generate(
                      controller.currentOptions.length,
                          (index) {
                            final option = controller.currentOptions[index];
                            final isChecked = controller.selectedOptions.contains(option.title);
                        return CheckboxListTile(
                          value: isChecked,
                          onChanged: (_) => controller.toggleOption(option.title),

                          title: ResponsiveText(option.title, fontSize: 14,fontWeight: FontWeight.w500,),

                          secondary: ResponsiveText(option.count.toString(), fontSize: 12,fontWeight: FontWeight.w600,color: AppColors.myFontColor,),

                          activeColor: AppColors.myTealCyan,//  Box fill color (checked)
                          checkColor:AppColors.myWhite, //  Tick color
                          controlAffinity: ListTileControlAffinity.leading, // box show before
                          dense: true, // extra space remove
                          visualDensity: VisualDensity.compact,
                          side: BorderSide(
                            color: AppColors.myTealCyan,        //  unchecked box color
                            width: 1.8,
                          ),
                        );
                      },
                    ),
                  ),
                )
              )),
        ],
      ),
      bottomNavigationBar: ResponsivePadding(
          horizontal: 20,vertical: 30,
          child: MyElevatedButton(title: "Apply", onTap: ()=>controller.applyFilter(),titleColor: AppColors.myWhite,borderRadius: 45,fontWeight: FontWeight.w500,fontSize: 16,))
    );
  }
}
