import 'package:flutter/material.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/core/constants/app_color.dart';


class MyOutlineButton extends StatelessWidget {
  final String title;
  final IconData? icon;
  final Color? iconColor;
  final Color? bgColor;
  final double? height;
  final Color? titleColor;
  final Color? borderColor;
  final double? borderWidth;
  final double? borderRadius;
  final double? fontSize;
  final FontWeight? fontWeight;
  final VoidCallback onTap;
  const MyOutlineButton({super.key, required this.title, this.icon, this.iconColor, this.titleColor, this.borderColor, this.borderWidth, this.fontSize, this.bgColor, this.borderRadius, this.fontWeight, this.height, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: icon != null ? Icon(icon, size: 16) : null,
      label: ResponsiveText(
        title,
        fontSize: fontSize ?? 13,
        color: titleColor ?? AppColors.myBlack,fontWeight: fontWeight,
      ),
      style: OutlinedButton.styleFrom(
        minimumSize: Size.fromHeight(height ?? 30),
        foregroundColor: titleColor ?? AppColors.myBlack,
        side: BorderSide(
          color: borderColor ?? AppColors.myButtonBorderOutline,
          width: borderWidth ?? 1,
        ),
        backgroundColor:bgColor ?? AppColors.myWhite,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 35),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
    );
  }
}

class MyIconButton extends StatelessWidget {
  final Widget? child;
  final IconData? icon;
  final Color? iconColor;
  final Color? bgColor;
  final double? height;
  final Color? borderColor;
  final double? borderWidth;
  final double? borderRadius;
  final double? iconSize;
  final double? paddingAll;
  final double? pHorizontal;
  final double? pVertically;
  final bool? isBorderHide;
  final BoxShape? boxShape;
  final VoidCallback onTap;

  const MyIconButton({
    super.key,
    required this.icon,
    this.iconColor,
    this.bgColor,
    this.borderColor,
    this.borderWidth,
    this.borderRadius,
    this.iconSize,
    this.paddingAll,
    this.isBorderHide = false,
    required this.onTap, this.child, this.height, this.pHorizontal, this.pVertically, this.boxShape,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(borderRadius ?? 35),
        onTap: onTap,
        child: Container(
          height: height ?? null ,
          padding: paddingAll != null ? EdgeInsets.all(paddingAll ?? 5) : EdgeInsets.symmetric(horizontal: pHorizontal ?? 5,vertical:  pVertically ?? 5),
          decoration: BoxDecoration(
            color: bgColor ?? AppColors.myWhite,
            border: isBorderHide == true
                ? null
                : Border.all(
              color: borderColor ?? AppColors.myButtonBorderOutline,
              width: borderWidth ?? 1,
            ),
            shape: boxShape != null ? BoxShape.circle : BoxShape.rectangle,
            borderRadius: boxShape != null ? null : BorderRadius.circular(borderRadius ?? 35),
          ),
          child: child ??  Icon(
            icon ?? Icons.error,
            size: iconSize ?? 18,
            color: iconColor ?? AppColors.myBlack,
            weight: 600,
          ),
        ),
      ),
    );
  }
}

class MyElevatedButton extends StatelessWidget {
  final String title;
  final Color? titleColor;
  final EdgeInsetsGeometry? padding;
  final AlignmentGeometry? alignment;
  final Size? maxSize;
  final Size? minSIze;
  final Color? bgColor;
  final Color? borderColor;
  final double? borderWidth;
  final double? borderRadius;
  final double? fontSize;
  final FontWeight? fontWeight;
  final VoidCallback onTap;
  final Widget? child;
  final bool? isShrinkWrap;
  const MyElevatedButton({super.key, required this.title, this.titleColor, this.borderColor, this.borderWidth, this.fontSize, this.bgColor, this.borderRadius, this.fontWeight, required this.onTap, this.child, this.padding, this.maxSize, this.minSIze, this.isShrinkWrap = false, this.alignment});


  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: onTap,
        child: child ?? ResponsiveText(title, fontSize: fontSize ?? 12,color: titleColor,fontWeight: fontWeight,),
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        padding: padding,
        alignment: alignment,
        maximumSize: maxSize,
        minimumSize: minSIze,
        tapTargetSize: isShrinkWrap == true ? MaterialTapTargetSize.shrinkWrap : null,// remove default button space
        side: BorderSide(color: borderColor ?? AppColors.myTealCyan,width: borderWidth ?? 1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(borderRadius ?? 8))
      ),
    );
  }
}
