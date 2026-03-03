import 'package:flutter/material.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';

import '../../../../core/constants/app_color.dart';

class WithoutBg extends StatelessWidget {
  final VoidCallback onTap;
  final String? icon;
  final String text;
  final Color? color;
  final Color? fontColor;
  final Color? borderColor;
  final double? borderRadius;
  const WithoutBg({super.key, required this.onTap, this.icon, required this.text,this.color,this.fontColor, this.borderColor, this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: onTap,
        child: icon != null
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(icon!,height: 40,width: 20,),
                  ResponsiveSizedBox(width: 10,),
                  ResponsiveText(text, fontSize: 12,color: fontColor ?? AppColors.myBlack,fontWeight: FontWeight.w500,),
                ],
              )
            : ResponsiveText(text, fontSize: 12,color: fontColor ?? AppColors.myTealCyan,fontWeight: FontWeight.w500,),
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 40), //  FIX HEIGHT
        // padding: EdgeInsets.symmetric(vertical: 15,),
        backgroundColor: AppColors.myWhite,
        foregroundColor: AppColors.myBlack,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular( borderRadius ?? 10),
        ),
        side: BorderSide(
          color: borderColor ?? AppColors.myTealCyan, //  border color
          width: 0.5,          //  border width
        ),
      ),
    );
  }
}


/// text button......................
class MyTextButton extends StatelessWidget {
  final String name;
  final VoidCallback onTap;
  final Color? color;
  final Widget? child;
  final FontWeight? fontWeight;
  final double? fontSize;
  final double? paddingHorizontal;
  final double? paddingVertically;
  const MyTextButton({super.key, required this.name, required this.onTap, this.color, this.child, this.fontWeight, this.fontSize, this.paddingHorizontal, this.paddingVertically});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: paddingHorizontal ?? 20,vertical: paddingVertically ?? 3),                 // kills internal padding
        minimumSize: Size.zero,                   // kills min size
        tapTargetSize: MaterialTapTargetSize.shrinkWrap, // kills touch area expansion
      ),
      child: child ?? ResponsiveText(name, fontSize: fontSize ?? 14,color: color ?? AppColors.myTealCyan,fontWeight: fontWeight ?? FontWeight.w600,),
      onPressed: onTap
    );
  }
}

/// icon ith button..............................
class MyTextButtonWithIcon extends StatelessWidget {
  final String name;
  final VoidCallback onTap;
  final Color? color;
  final IconData? icon;
  final double? paddingHoriZontal;
  final double? sizeBoxWithButton;
  const MyTextButtonWithIcon({super.key, required this.name, required this.onTap, this.color, this.icon,this.paddingHoriZontal, this.sizeBoxWithButton});

  @override
  Widget build(BuildContext context) {
    return TextButton(
        style: TextButton.styleFrom(
          padding: EdgeInsets.symmetric(horizontal: paddingHoriZontal ?? 20,vertical: 3),                 // kills internal padding
          minimumSize: Size.zero,                   // kills min size
          tapTargetSize: MaterialTapTargetSize.shrinkWrap, // kills touch area expansion
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,color: color,size: 15,),
            SizedBox(width: sizeBoxWithButton ?? 0),
            ResponsiveText(name, fontSize: 14,color: color ?? AppColors.myTealCyan,fontWeight: FontWeight.w600,),
          ],
        ),
        onPressed: onTap
    );
  }
}
