import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jarkly/core/common_widgets/form_text_field.dart';
import 'package:jarkly/core/constants/app_color.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/features/authentication/viewmodel/signin_mobile_controller.dart';
import 'package:jarkly/routes.dart';
import 'auth_widget/auth_help_style.dart';
import 'auth_widget/divider_auth.dart';
import 'auth_widget/google_apple_signin.dart';
import 'auth_widget/signin_top.dart';

class SignInMobileScreen extends GetView<SignInMobileController> {
  const SignInMobileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// TOP SECTION
                      SigninTop(),

                      /// BOTTOM FULL HEIGHT SECTION
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          decoration: BoxDecoration(
                            color: AppColors.myWhiteLightBg,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(30),
                              topRight: Radius.circular(30),
                            ),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              const SizedBox(height: 20),

                              CustomInputField(
                                label: "Email or Mobile No",
                                hint: "0128238900",
                                controller: controller.emailController,
                              ),

                              const SizedBox(height: 20),

                              // divider.........................................
                              DividerAuth(),

                              const SizedBox(height: 15),

                              // apple and google button..........................
                              GoogleAppleSignIn(),

                              const Spacer(), //  pushes buttons to bottom

                              // with password button.....................
                              SizedBox(
                                width: double.infinity,
                                child: WithoutBg(
                                  onTap: () {},
                                  text: "With Password",
                                  color: AppColors.myTealCyan,
                                ),
                              ),

                              const SizedBox(height: 5),

                              // get otp button..................
                              Obx(()=>SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () {
                                    controller.isInputValid.value
                                        ? Get.toNamed(Routes.homeScreen)
                                        : null ;
                                  },
                                  style: ElevatedButton.styleFrom(
                                      minimumSize:
                                      const Size(double.infinity, 40),

                                      //  disabled bg opacity control
                                      backgroundColor: controller.isInputValid.value
                                          ? AppColors.myTealCyan
                                          : AppColors.myTealCyanAlpha,
                                      side: BorderSide.none
                                  ),
                                  child: ResponsiveText(
                                    "Get OTP",
                                    fontSize: 14,
                                    color: AppColors.myWhite,
                                  ),
                                ),
                              ),),

                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
