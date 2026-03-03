import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jarkly/features/home/view/componants/appbar.dart';
import '../viewmodel/home_controller.dart';
import 'bottom_joint.dart';

class HomeScreen extends GetView<HomeController> {
  HomeScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppbar(),
      body: Stack(
        children: [
          /// page
          Obx(() => controller.currentPage.value),

          /// bottom panel
          Obx(
                () => AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              left: 0,
              right: 0,
              bottom: controller.isPanelOpen.value ? 0 : -295,
              child: const BottomJoint(),
            ),
          ),
        ],
      ),
    );
  }
}
