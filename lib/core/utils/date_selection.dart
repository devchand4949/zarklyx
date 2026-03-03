import 'package:flutter/material.dart';
import '../constants/app_color.dart';

class AppDatePicker {
  AppDatePicker._();

  static Future<DateTime?> pick({
    required BuildContext context,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
  }) {
    return showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: firstDate ?? DateTime(2026),
      lastDate: lastDate ?? DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.myTealCyan,
              onPrimary: AppColors.myWhite,
              surface: AppColors.myWhite,
              onSurface: AppColors.myBlack,
              surfaceTint: Colors.transparent, // Material 3 fix
            ),
            dialogTheme: DialogThemeData(
              backgroundColor: AppColors.myWhite,
            ),
          ),
          child: child!,
        );
      },
    );
  }
}
