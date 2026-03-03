import 'package:flutter/material.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/core/constants/app_color.dart';

class NewTokenLabel extends StatelessWidget {
  final String? title;
  const NewTokenLabel({super.key, this.title});

  @override
  Widget build(BuildContext context) {
    return title != null
        ? ResponsiveText(title!, fontSize: 11,fontWeight: FontWeight.w600,color: AppColors.myLightGrey,)
        : SizedBox.shrink();
  }
}
