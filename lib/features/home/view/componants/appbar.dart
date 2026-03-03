import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/core/constants/app_color.dart';
import 'package:jarkly/features/home/viewmodel/home_controller.dart';
import 'package:jarkly/routes.dart';

class AppAppbar extends StatelessWidget implements PreferredSizeWidget{
  const AppAppbar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.put(HomeController());

    return AppBar(
      toolbarHeight: 60,
      leadingWidth: 10,
      // automaticallyImplyLeading: false, // kills default padding logic
      leading: Align(
        alignment: Alignment.center,
        child: SizedBox(
          width: 15,
          height: 24,
          child: Container(color: AppColors.myTealCyan),
        ),
      ),
      centerTitle: false,
      title: Obx(
            () => ResponsiveText(
          controller.appBarTitle.value,
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
      ),
      actions: [
        IconButton(onPressed: (){}, icon: Icon(Icons.notifications_none_rounded,size: 26,),),
        SizedBox(width: 20,),
        Container(
          padding: const EdgeInsets.all(2), // space between image & border
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.myTealCyan, // border color
              width: 2,
            ),
          ),
          child: GestureDetector(
            onTap: (){
              Get.toNamed(Routes.profileScreen);
            },
            child: CircleAvatar(
              radius: 16, // image radius (NOT total radius)
              backgroundImage: const AssetImage("assets/images/profile.png"),
              backgroundColor: Colors.transparent,
            ),
          ),
        ),
        SizedBox(width: 20,),
      ],
    );
  }
}
