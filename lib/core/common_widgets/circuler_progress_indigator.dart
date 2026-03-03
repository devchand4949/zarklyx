import 'package:flutter/material.dart';
import 'package:jarkly/core/constants/app_color.dart';

class AppCircularProgressIndigator extends StatelessWidget {
  final Color? color;
  final double? height;
  final double? width;
  const AppCircularProgressIndigator({super.key, this.color, this.height, this.width});

  @override
  Widget build(BuildContext context) {
    return SizedBox(height:height ?? 20,width: width ?? 20,child: CircularProgressIndicator(color: color ?? AppColors.myWhite,strokeWidth: 3,));
  }
}
