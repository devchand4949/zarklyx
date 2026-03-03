import 'package:flutter/material.dart';
import 'package:jarkly/features/home/view/componants/outline_button.dart';

class FilterButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final Color bgColor;
  final Color titleColor;
  const FilterButton({super.key, required this.title, required this.onTap, required this.bgColor, required this.titleColor,});

  @override
  Widget build(BuildContext context) {
    return MyElevatedButton(
      title: title,
      onTap: onTap,
      bgColor: bgColor,
      titleColor: titleColor,
      borderRadius: 0,
      borderColor: Colors.transparent,
      fontWeight: FontWeight.w600,
      fontSize: 13,
      isShrinkWrap: true,
    );
  }
}
