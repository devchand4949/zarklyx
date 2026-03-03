import 'package:flutter/material.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/core/constants/app_color.dart';

class NewTokenChip extends StatelessWidget {
  final String? imageUrl;
  final String userName;
  final VoidCallback onDelete;
  final Color bgColor;
  const NewTokenChip({
    super.key,
    this.imageUrl,
    required this.userName,
    required this.onDelete,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      elevation: 0, // shadow hatao/
      shadowColor: Colors.transparent, //
      surfaceTintColor: Colors.transparent, // MAIN CULPRIT
      side: BorderSide.none,

      backgroundColor: bgColor,
      clipBehavior: Clip.antiAlias, // on delete pe rounded effect
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      avatar: CircleAvatar(
        radius: 30, // outer radius
        backgroundColor: AppColors.myWhite, //  border color
        child: CircleAvatar(
          radius: 9, // inner radius = outer - border(5)
          backgroundImage:  (imageUrl != null && imageUrl!.isNotEmpty)
              ? NetworkImage(imageUrl!)
              : null,
          child: ResponsiveText(userName[0].toUpperCase(), fontSize: 10, fontWeight: FontWeight.w500, color: AppColors.myCancelButtonColor,),
        ),
      ),
      label: ResponsiveText(
        userName,
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: AppColors.myCancelButtonColor,
      ),
      deleteIcon: Icon(
        Icons.close,
        size: 17,
        color: AppColors.myCancelButtonColor,
        fontWeight: FontWeight.w600,
      ),
      onDeleted: onDelete,
    );
  }
}
