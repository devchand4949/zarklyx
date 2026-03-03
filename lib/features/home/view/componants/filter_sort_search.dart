import 'package:flutter/material.dart';
import 'package:jarkly/core/constants/app_color.dart';
import 'package:jarkly/features/home/view/componants/outline_button.dart';

class FilterSortSearch extends StatelessWidget {
  final VoidCallback sortOnTap;
  final VoidCallback filterOnTap;
  final VoidCallback searchOnTap;
  const FilterSortSearch({super.key, required this.sortOnTap, required this.filterOnTap, required this.searchOnTap});

  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: EdgeInsets.symmetric(vertical: 1,horizontal: 25),
      color: AppColors.myWhiteLightBg,
      child: Row(
        children: [
          Expanded(child: MyOutlineButton(title: "Sort",icon: Icons.filter_list,fontWeight: FontWeight.w500, onTap: sortOnTap,)),
          SizedBox(width: 10),
          Expanded(child: MyOutlineButton(title: "Filter",icon: Icons.filter_6_rounded,fontWeight: FontWeight.w500, onTap: filterOnTap,)),
          SizedBox(width: 10),
          MyIconButton(icon: Icons.search,iconSize: 21,height: 33,boxShape: BoxShape.circle, onTap:searchOnTap,)
        ],
      ),
    );
  }
}
