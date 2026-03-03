import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/core/constants/app_color.dart';
import 'package:jarkly/features/token/view/componants/new_token/new_token_label.dart';
import 'package:jarkly/features/token/view/componants/new_token/new_token_onclick.dart';
import 'package:jarkly/features/token/view/componants/new_token/new_token_search.dart';
import 'package:jarkly/features/token/viewmodels/new_token/new_token_search_controller.dart';


class AnchoredSearchDropdown extends GetView<AnchoredDropdownController> {
  final String? title;
  final String hint;
  final List<String> items;
  final ValueChanged<String> onSelected;
  final String? value;

  AnchoredSearchDropdown({
    super.key,
    required this.hint,
    required this.items,
    required this.onSelected,
    this.value, this.title,
  });

  final LayerLink _layerLink = LayerLink();
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AnchoredDropdownController>(tag: hint);

    controller.init(items);
    controller.selectedValue.value = value;

    return CompositedTransformTarget(
      link: _layerLink,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // FIELD (UNCHANGED)
         NewTokenLabel(title: title),
          const SizedBox(height: 7),

          NewTokenOnclick(onTap: controller.toggle, hint: controller.selectedValue.value ?? hint),

          // DROPDOWN (SAME BEHAVIOR)
          Obx(() {
            if (!controller.isOpen.value) {
              return const SizedBox.shrink();
            }

            return NewTokenSearch(layerLink: _layerLink, searchController: _searchController,
                onChange: controller.search,
                child: Obx(() {
                  final items = controller.filteredItems;
                  if(items.isEmpty){
                    return ResponsiveText("Data not Found", fontSize: 13,fontWeight: FontWeight.w500,color: AppColors.myCancelButtonColor,);
                  }
                  return ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: items.length,
                    itemBuilder: (_, index) {
                      final item = items[index];
                      return ListTile(
                        dense: true,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12,vertical: 0),
                        visualDensity: const VisualDensity(
                          vertical: -4, //
                        ),
                        title: ResponsiveText(item, fontSize: 13,fontWeight: FontWeight.w500,color: AppColors.myCancelButtonColor,),
                        onTap: () {
                          controller.select(item);
                          _searchController.clear();
                          onSelected(item);
                        },
                      );
                    },
                  );
                }),
            );
          }),
        ],
      ),
    );
  }
}


