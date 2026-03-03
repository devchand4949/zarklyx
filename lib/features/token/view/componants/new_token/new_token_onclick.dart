import 'package:flutter/material.dart';
import 'package:jarkly/core/constants/app_color.dart';

class NewTokenOnclick extends StatelessWidget {
  final VoidCallback onTap;
  final String hint;
  final bool? leadingIcon;
  final IconData? icon;
  final bool? isBorderShow;
  const NewTokenOnclick({
    super.key,
    required this.onTap,
    required this.hint,
    this.leadingIcon, this.icon, this.isBorderShow
  });

  @override
  Widget build(BuildContext context) {
    final icons = Icon(icon ?? Icons.arrow_drop_down, color: AppColors.myLightGrey);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        decoration: BoxDecoration(
          color: AppColors.myTokenNotDown,
          borderRadius: BorderRadius.circular(10),
          border: isBorderShow == true ? Border.all(
            color: AppColors.myLightGrey, // or your AppColors
            width: 0.6,
          ) : null
        ),
        child: Row(
          children: [
            if(leadingIcon == true)
              icons,
            Expanded(
              child: Text(
                hint,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.myCancelButtonColor,
                ),
              ),
            ),
            if(leadingIcon == false)
              icons
          ],
        ),
      ),
    );
  }
}
