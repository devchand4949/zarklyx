import 'package:flutter/material.dart';
import 'package:jarkly/core/common_widgets/form_text_field.dart';
import 'package:jarkly/core/constants/app_color.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/features/profile/viewmodel/manage_profile_controller.dart';
import '../../authentication/view/auth_widget/auth_help_style.dart';
import 'common_widget/extendable_tile_text_field.dart';
import 'package:get/get.dart';

class ManageProfile extends GetView<ManageProfileController> {
  ManageProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0, // scroll ke time bg effect hat jayegi
        backgroundColor: AppColors.myWhite,
        leading: BackButton(),
        title: ResponsiveText(
          "Profile",
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ResponsivePadding(
          horizontal: 30,
          child: SingleChildScrollView(
            child: Column(
              children: [
                // top section...................
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),
                      Stack(
                        children: [
                          Container(
                            height: 110,
                            width: 110,
                            padding: const EdgeInsets.all(
                              3,
                            ), // space between image & border
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.myTealCyan, // border color
                                width: 3,
                              ),
                            ),
                            child: CircleAvatar(
                              radius: 80, // image radius (NOT total radius)
                              backgroundImage: const AssetImage(
                                "assets/images/profile.png",
                              ),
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
                                borderRadius: BorderRadiusGeometry.circular(30),
                              ),
                              child: Icon(
                                Icons.edit,
                                size: 15,
                                color: AppColors.myWhite,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Divider(
                  color: AppColors.myWhiteLightBg,
                  thickness: 2,
                  radius: BorderRadiusGeometry.circular(20),
                ),
                const SizedBox(height: 25),
                /// Company Information......................................
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Container(
                    color: AppColors.myWhiteLightBg,
                    child: Column(
                      children: [
                        ExpandableTile(
                          icon: Icons.person,
                          title: "Company Information",
                          children: [
                            _divider(),
                            ResponsivePadding(
                              horizontal: 20,
                              bottom: 10,
                              child: Column(
                                children: [
                                  CustomInputField(
                                    label: "Company Name",
                                    hint: "Arrow Technology",
                                    controller: controller.companyNameController,
                                    labelColor: AppColors.myCancelButtonColor,
                                  ),
                                  CustomInputField(
                                    label: "Website",
                                    hint: "app.arrowtech.com",
                                    controller: controller.companyNameController,
                                    labelColor: AppColors.myCancelButtonColor,
                                  ),
                                  CustomInputField(
                                    label: "Email Address",
                                    hint: "arrowtechnology@gmail.com",
                                    controller: controller.companyNameController,
                                    labelColor: AppColors.myCancelButtonColor,
                                  ),
                                  ResponsiveSizedBox(height: 10,),
                                  //edit button.......................
                                  Align(
                                    alignment: AlignmentGeometry.centerRight,
                                    child: MyTextButtonWithIcon(name: "Edit", onTap: (){},icon: Icons.edit,color: AppColors.myTealCyan,paddingHoriZontal: 10,),
                                  ),
                                  ResponsiveSizedBox(height: 10,),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                /// Tax & Legal Details.....................................
                ResponsiveSizedBox(height: 10,),
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Container(
                    color: AppColors.myWhiteLightBg,
                    child: Column(
                      children: [
                        ExpandableTile(
                          icon: Icons.request_page_outlined,
                          title: "Tax & Legal Details",
                          children: [
                            _divider(),
                            ResponsivePadding(
                              horizontal: 20,
                              bottom: 10,
                              child: Column(
                                children: [
                                  CustomInputField(
                                    label: "Taxation Type",
                                    hint: "GST",
                                    controller: controller.taxationTypeController,
                                    labelColor: AppColors.myCancelButtonColor,
                                  ),
                                  CustomInputField(
                                    label: "GSTIN",
                                    hint: "01920290192",
                                    controller: controller.gstInController,
                                    labelColor: AppColors.myCancelButtonColor,
                                  ),
                                  CustomInputField(
                                    label: "Service Tax No.",
                                    hint: "Lorem01920",
                                    controller: controller.serviceTaxController,
                                    labelColor: AppColors.myCancelButtonColor,
                                  ),
                                  ResponsiveSizedBox(height: 10,),
                                  //edit button.......................
                                  Align(
                                    alignment: AlignmentGeometry.centerRight,
                                    child: MyTextButtonWithIcon(name: "Edit", onTap: (){},icon: Icons.edit,color: AppColors.myTealCyan,paddingHoriZontal: 10,),
                                  ),
                                  ResponsiveSizedBox(height: 10,),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                /// Business Location.....................................
                ResponsiveSizedBox(height: 10,),
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Container(
                    color: AppColors.myWhiteLightBg,
                    child: Column(
                      children: [
                        ExpandableTile(
                          icon: Icons.location_on_outlined,
                          title: "Business Location",
                          children: [
                            _divider(),
                            ResponsivePadding(
                              horizontal: 20,
                              bottom: 10,
                              child: Column(
                                children: [
                                  CustomInputField(
                                    label: "Country",
                                    hint: "01920290192",
                                    controller: controller.countryController,
                                    labelColor: AppColors.myCancelButtonColor,
                                  ),
                                  CustomInputField(
                                    label: "State",
                                    hint: "Lorem01920",
                                    controller: controller.stateController,
                                    labelColor: AppColors.myCancelButtonColor,
                                  ),
                                  CustomInputField(
                                    label: "City",
                                    hint: "Lorem01920",
                                    controller: controller.cityController,
                                    labelColor: AppColors.myCancelButtonColor,
                                  ),
                                  CustomInputField(
                                    label: "Address",
                                    hint: "Lorem, ipsum ....",
                                    controller: controller.addressController,
                                    labelColor: AppColors.myCancelButtonColor,
                                    maxLines: 3,
                                    minLines: 3,
                                    sizeboxHeight: 80,
                                  ),
                                  CustomInputField(
                                    label: "Currency",
                                    hint: "Lorem01920",
                                    controller: controller.currencyController,
                                    labelColor: AppColors.myCancelButtonColor,
                                  ),
                                  ResponsiveSizedBox(height: 10,),
                                  //edit button.......................
                                  Align(
                                    alignment: AlignmentGeometry.centerRight,
                                    child: MyTextButtonWithIcon(name: "Edit", onTap: (){},icon: Icons.edit,color: AppColors.myTealCyan,paddingHoriZontal: 10,),
                                  ),
                                  ResponsiveSizedBox(height: 10,),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget _divider() {
  return Divider(height: 1, thickness: 2, color: AppColors.myWhite);
}
