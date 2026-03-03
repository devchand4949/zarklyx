import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/core/constants/app_color.dart';
import 'package:jarkly/features/token/model/peeople_seach_model.dart';
import 'package:jarkly/features/token/view/componants/new_token/new_token_search.dart';
import 'package:jarkly/features/token/viewmodels/new_token/new_token_people_search_controller.dart';

import 'new_token/new_token_label.dart';
import 'new_token/new_token_onclick.dart';

class PeopleSearchDropdown extends StatefulWidget {
  final String tag;
  final String? title;
  final String hint;
  final List<ReporterAssigneesModel> items;
  final ValueChanged<ReporterAssigneesModel> onSelected;
  final bool? leadingIcon;
  final IconData? icon;
  final bool? isBorderShow;

  const PeopleSearchDropdown({
    super.key,
    required this.items,
    required this.onSelected,
    this.title,
    required this.hint,
    required this.tag,
    this.leadingIcon,
    this.icon,
    this.isBorderShow,
  });

  @override
  State<PeopleSearchDropdown> createState() => _PeopleSearchDropdownState();
}

class _PeopleSearchDropdownState extends State<PeopleSearchDropdown> {
  final LayerLink _layerLink = LayerLink();
  final TextEditingController _searchController = TextEditingController();
  late final PeopleDropdownController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.find<PeopleDropdownController>(tag: widget.tag);
    controller.init(widget.items);
  }

  @override
  void didUpdateWidget(covariant PeopleSearchDropdown oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.items != widget.items) {
      controller.init(widget.items);
    }
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NewTokenLabel(title: widget.title),
          const SizedBox(height: 7),
          NewTokenOnclick(onTap: controller.toggle, hint: widget.hint,leadingIcon: widget.leadingIcon,icon: widget.icon,isBorderShow: widget.isBorderShow,),
          Obx(() {
            if (!controller.isOpen.value) return const SizedBox.shrink();

            return NewTokenSearch(
              layerLink: _layerLink,
              searchController: _searchController,
              onChange: controller.search,
              child: Obx(() {
                if (controller.filteredItems.isEmpty) {
                  return Center(
                    child: ResponsiveText(
                      "Data Not Found",
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.myCancelButtonColor,
                    ),
                  );
                }
                return ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: controller.filteredItems.length,
                  itemBuilder: (_, index) {
                    final user = controller.filteredItems[index];
                    return ListTile(
                      dense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 0,
                      ),
                      visualDensity: const VisualDensity(
                        vertical: -4, //
                      ),
                      leading: CircleAvatar(
                        backgroundImage:  (user.imageUrl != null && user.imageUrl!.isNotEmpty)
                            ? NetworkImage(user.imageUrl!)
                            : null,//
                        child: ResponsiveText(user.firstName[0].toUpperCase(), fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.myCancelButtonColor,),
                      ),
                      title: ResponsiveText(
                        "${user.firstName} ${user.lastName}",
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.myCancelButtonColor,
                      ),
                      onTap: () {
                        controller.close();
                        _searchController.clear();
                        widget.onSelected(user);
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