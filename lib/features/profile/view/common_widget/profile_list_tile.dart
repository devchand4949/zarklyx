import 'package:flutter/material.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/core/constants/app_color.dart';


class ProfileListTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final IconData? trailing;
  final VoidCallback? onTap;
  final double? visualDensity;
  final Color? color;
  const ProfileListTile({super.key, required this.icon, required this.title, this.trailing, this.onTap, this.visualDensity, this.color});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 50, // fixed height → true vertical centering
          child: ListTile(
            visualDensity: VisualDensity(vertical: visualDensity ?? 0),// ander ka content up-down ke liye
            titleAlignment: ListTileTitleAlignment.center,
            contentPadding: const EdgeInsets.symmetric(horizontal: 18),
            dense: true,
            minLeadingWidth: 0,
            horizontalTitleGap: 10,

            //  FIXED leading
            leading: SizedBox(
              width: 24,
              child: Icon(icon, size: 18, color: color ?? AppColors.myBlack),
            ),

            title: ResponsiveText(
              title,
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: color ?? AppColors.myBlack,
            ),

            trailing: trailing == null
                ? null
                : CircleAvatar(
                backgroundColor: AppColors.myWhite,radius: 10,
                child: Icon(trailing, size: 16, color: AppColors.myBlack)),
          ),
        ),
      ),
    );
  }
}

