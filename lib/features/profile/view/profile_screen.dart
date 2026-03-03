import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jarkly/core/constants/app_color.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/features/profile/view/common_widget/profile_list_tile.dart';
import 'package:jarkly/features/profile/viewmodel/profile_controller.dart';
import 'package:jarkly/routes.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        title: ResponsiveText("Profile", fontSize: 20,fontWeight: FontWeight.w600,),
      ),
      body: SafeArea(
          child: SingleChildScrollView(
            child: ResponsivePadding(
              horizontal: 30,
                child: Column(
                  children: [
                    // top section...................
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 20,),
                          Stack(
                            children: [
                              Container(
                                height: 110,
                                width: 110,
                                padding: const EdgeInsets.all(3), // space between image & border
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.myTealCyan, // border color
                                    width: 3,
                                  ),
                                ),
                                child: CircleAvatar(
                                  radius: 80, // image radius (NOT total radius)
                                  backgroundImage: const AssetImage("assets/images/profile.png"),
                                  backgroundColor: Colors.transparent,
                                ),
                              ),
                              /// edit button.......................
                              Positioned(
                                bottom: 5,
                                right: 5,
                                child: Container(
                                  height: 28,
                                  width: 28,
                                  decoration: BoxDecoration(
                                    color: AppColors.myTealCyan,
                                    borderRadius: BorderRadiusGeometry.circular(30)
                                  ),
                                  child: Icon(Icons.edit,size: 15,color: AppColors.myWhite,),
                                ),
                              )
                            ],
                          ),
                         const SizedBox(height: 10,),
                         ResponsiveText("Arrow Technology", fontSize: 18,fontWeight: FontWeight.w600,),
                         const SizedBox(height: 10,),
                         ResponsiveText("arrowtechchnology@gmail.com", fontSize: 14,fontWeight: FontWeight.w500,),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20,),
                    Divider(color: AppColors.myWhiteLightBg,thickness: 2,radius: BorderRadiusGeometry.circular(20),),
                    const SizedBox(height: 25,),
                    /// bottom section.....................
                    //section 1.....................
                    ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.myWhiteLightBg,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ProfileListTile(icon: Icons.person, title: "Manage Profile", trailing: Icons.chevron_right,
                                onTap: (){
                                  Get.toNamed(Routes.manage_profile);
                                }),
                            _divider(),
                            ProfileListTile(icon: Icons.payment, title: "Payment and subscriptions",onTap: (){}),
                            _divider(),
                            ProfileListTile(icon: Icons.notifications, title: "Manage Notifications",onTap: (){}),
                            _divider(),
                            ProfileListTile(icon: Icons.dark_mode_outlined, title: "Dark Mode",onTap: (){}),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10,),
                    //section 2.....................
                    ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.myWhiteLightBg,
                          borderRadius: const BorderRadius.all(
                              Radius.circular(30)
                            // bottomRight intentionally not rounded
                          ),
                        ),
                        child: ListView(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            ProfileListTile(icon: Icons.settings_rounded, title: "Settings",trailing: Icons.chevron_right,onTap: (){}),
                            _divider(),
                            ProfileListTile(icon: Icons.newspaper, title:"Terms & Conditions",onTap: (){Get.toNamed(Routes.termConditionScreen);}),
                            _divider(),
                            ProfileListTile(icon: Icons.privacy_tip_outlined, title:"Privacy Policy",onTap: (){Get.toNamed(Routes.privacyPolicyScreen);}),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10,),
                    //section 3.....................
                    ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.myWhiteLightBg,
                          borderRadius: const BorderRadius.all(
                              Radius.circular(30)
                          ),
                        ),
                        child: ListView(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            ProfileListTile(icon: Icons.help_center, title: "Help Center",trailing: Icons.chevron_right,onTap: (){}),
                            _divider(),
                            ProfileListTile(icon: Icons.logout, title:"Log out",color: AppColors.myRed,onTap: (){
                              controller.clearAllStorage();
                            })
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 30,),
                  ],
                )
            ),
          )
      ),
    );
  }
}


Widget _divider() {
  return Divider(
    height: 1,
    thickness: 2,
    color: AppColors.myWhite,
  );
}
