import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:jarkly/core/constants/app_color.dart';
import '../../../../core/common_widgets/my_responsive.dart';



class DividerAuth extends StatelessWidget {
  const DividerAuth({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(
              color: AppColors.myLightGrey,
              thickness: 0.5
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: ResponsiveText(
            "OR",
            fontSize: 11,
            color: AppColors.myLightGrey,
          ),
        ),
        Expanded(
          child: Divider(
            color: AppColors.myLightGrey,
            thickness: 0.5,
          ),
        ),
      ],
    );
  }
}
