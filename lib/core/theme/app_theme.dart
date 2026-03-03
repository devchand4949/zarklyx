import 'package:flutter/material.dart';
import '../constants/app_color.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme = ThemeData(
      useMaterial3: true,
      fontFamily: 'inter',

      scaffoldBackgroundColor: AppColors.myWhite,

      appBarTheme: AppBarTheme(
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: AppColors.myWhite,
        centerTitle: true,
        iconTheme: IconThemeData(
          color: AppColors.myBlack,
        ),
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.myBlack,
        ),
      ),

      textTheme: ThemeData.light()
          .textTheme.copyWith(
        displayLarge: const TextStyle(letterSpacing: 0),
        displayMedium: const TextStyle(letterSpacing: 0),
        displaySmall: const TextStyle(letterSpacing: 0),

        headlineLarge: const TextStyle(letterSpacing: 0),
        headlineMedium: const TextStyle(letterSpacing: 0),
        headlineSmall: const TextStyle(letterSpacing: 0),

        titleLarge: const TextStyle(letterSpacing: 0),
        titleMedium: const TextStyle(letterSpacing: 0),
        titleSmall: const TextStyle(letterSpacing: 0),

        bodyLarge: const TextStyle(letterSpacing: 0),
        bodyMedium: const TextStyle(letterSpacing: 0),
        bodySmall: const TextStyle(letterSpacing: 0),

        labelLarge: const TextStyle(letterSpacing: 0),
        labelMedium: const TextStyle(letterSpacing: 0),
        labelSmall: const TextStyle(letterSpacing: 0),
      ).apply(
        bodyColor: AppColors.myBlack,
        displayColor: AppColors.myBlack,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          // 🎨 Background color
          backgroundColor: WidgetStateProperty.resolveWith<Color>(
                (states) => AppColors.myTealCyan,
          ),


          // 🅰 Text color
          foregroundColor: WidgetStateProperty.all(AppColors.myWhite),

          // 📏 FIXED HEIGHT = 50px
          minimumSize: WidgetStateProperty.all(const Size.fromHeight(40)),
          maximumSize: WidgetStateProperty.all(const Size.fromHeight(40)),

          // 🚫 REMOVE SHADOW
          elevation: WidgetStateProperty.all(0),
          shadowColor: WidgetStateProperty.all(Colors.transparent),

          // 📐 Border radius
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
              side: BorderSide(
                color: AppColors.myTealCyan, //  border color
                width: 0.5,                //  border width
              ),
            ),
          ),

          // 📦 Padding
          padding: WidgetStateProperty.all(
            const EdgeInsets.symmetric(vertical: 10),
          ),

          // 🅰 Font style
          textStyle: WidgetStateProperty.all(
            const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: 0
            ),
          ),
        ),
      )


  );
}
