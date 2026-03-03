import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/core/constants/app_color.dart';
import 'package:jarkly/features/home/view/componants/outline_button.dart';

class AppDialog {
  AppDialog._();

  static void confirm({
    String? title,
    String? description,
    String? cancelText ,
    String? confirmText,
    VoidCallback? onConfirm,
    VoidCallback? cancelClick,
    VoidCallback? bottomButton,
    bool barrierDismissible = true,
    Widget? child,
    double? dialogWidth
  }) {
    Get.dialog(
      Stack(
        children: [
          ///  BACKGROUND BLUR ONLY
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Container(
              color: Colors.black.withValues(alpha: 0.15), // optional dim
            ),
          ),

          ///  YOUR NORMAL DIALOG (UNCHANGED)
           Center(
            child: Material(
              color: Colors.transparent,
              child: Container(
                width: dialogWidth ?? _dialogWidth(),
                decoration: BoxDecoration(
                  color: AppColors.myWhite,
                  borderRadius: BorderRadius.circular(35),
                ),
                child: SingleChildScrollView(
                  child: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 20, 10, 22),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const SizedBox(height: 30),
                  
                            // title.....
                            if(title != null && title.isNotEmpty)
                              ResponsiveText(
                              title,
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              textAlign: TextAlign.center,
                            ),
                  
                            if(title != null && title.isNotEmpty)
                              const SizedBox(height: 15),
                  
                            // sub title......
                            if(description != null && description.isNotEmpty)
                              ResponsiveText(
                              description,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.myDialogText,
                              textAlign: TextAlign.center,
                            ),
                  
                            if(description != null && description.isNotEmpty)
                              const SizedBox(height: 30),
                  
                            // button 1 .......
                            if(cancelText != null && cancelText.isNotEmpty)
                              MyOutlineButton(
                              height: 43,
                              title: cancelText,
                              onTap: cancelClick ?? (){
                                Get.back();
                            },
                              titleColor: AppColors.myWhite,
                              bgColor: AppColors.myTealCyan,
                              borderColor: AppColors.myTealCyan,
                            ),
                  
                            if(cancelText != null && cancelText.isNotEmpty)
                              const SizedBox(height: 5),
                  
                            // button 2.......
                            if(confirmText != null && confirmText.isNotEmpty)
                              MyOutlineButton(
                              height: 43,
                              title: confirmText,
                              onTap: onConfirm ?? () {
                                Get.back();
                              },
                              bgColor: AppColors.myButtonBorderOutline,
                              borderColor: AppColors.myButtonBorderOutline,
                              titleColor: AppColors.myRed,
                            ),
                  
                            if(child != null) child,
                  
                          ],
                        ),
                      ),
                  
                  
                      /// TOP RIGHT CLOSE
                      Positioned(
                        top: 8,
                        right: 8,
                        child: IconButton(
                          icon: Icon(Icons.close_rounded,fontWeight: FontWeight.w500,color: AppColors.myBlack,size: 26,),
                          onPressed: cancelClick ?? Get.back,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      barrierDismissible: barrierDismissible,
    );
  }

}


double _dialogWidth() {
  final w = Get.width;

  if (w < 600) return w * 0.85; // mobile
  if (w < 1200) return 500;     // tablet
  return 600;                  // desktop / web
}
