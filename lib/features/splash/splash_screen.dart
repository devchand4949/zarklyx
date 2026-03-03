import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:jarkly/core/common_widgets/image_sources.dart';
import 'package:jarkly/core/constants/sources.dart';
import 'package:jarkly/features/splash/splash_controller.dart';

import '../../core/utils/formatters.dart';


class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});

  final SplashController controller = Get.put(SplashController(), permanent: false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
            child:Image.asset(
              AppSources.splashImage,
              fit: BoxFit.cover,
            ),
          ),
          Center(child: AppImage(path: AppSources.splashLogo, sourceType: ImageSourceType.svg,height: 60,width: 60,))
        ],
      ),
    );
  }
}
