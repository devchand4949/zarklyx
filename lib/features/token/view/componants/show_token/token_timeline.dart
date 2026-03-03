import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:jarkly/core/common_widgets/dotted_border.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/core/constants/app_color.dart';

class TokenTimeLine extends StatelessWidget {
  final String title;
  final String subTitle;
  final String? countTime;
  final Color bgColor;
  final Color iconColor;
  final IconData icon;
  const TokenTimeLine({super.key, required this.title, this.countTime, required this.bgColor, required this.iconColor, required this.icon, required this.subTitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Container(
            padding: EdgeInsets.all(3),
            decoration: BoxDecoration(
                borderRadius: BorderRadiusGeometry.circular(8),
                color: bgColor
            ),
            child: Icon(icon,color: iconColor,),
          ),
          title: ResponsiveText(
            title,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.myDialogText,
          ),
          subtitle: Row(
            children: [
              ResponsiveText(
                subTitle,
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.myFontColor,
              ),
              Spacer(),
              if(countTime != null && countTime!.isNotEmpty)
                ResponsiveText(
                countTime!,
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.myFontColor,
              ),
            ],
          ),
        ),
        DottedLine(),
      ],
    );
  }
}
