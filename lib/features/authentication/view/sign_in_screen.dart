import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jarkly/core/common_widgets/circuler_progress_indigator.dart';
import 'package:jarkly/core/common_widgets/form_text_field.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/routes.dart';
import '../../../core/constants/app_color.dart';
import '../viewmodel/signin_controller.dart';
import 'auth_widget/auth_help_style.dart';
import 'auth_widget/divider_auth.dart';
import 'auth_widget/google_apple_signin.dart';
import 'auth_widget/signin_top.dart';
import 'auth_widget/term_condition_auth.dart';

class SignInScreen extends GetView<SignInController> {
  const SignInScreen({super.key});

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

                              /// email input............................
                              CustomInputField(
                                label: "Email or Mobile No",
                                hint: "Email or Mobile No",
                                controller: controller.signInController,
                              ),

                              /// password input.........................
                               Obx(() => CustomInputField(
                                label: "Password",
                                hint: "Password",
                                controller: controller.passwordController,
                                suffixIcon: controller.isVisible.value
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                                obscureText: !controller.isVisible.value,
                                maxLines: 1,
                                onSuffixTap: controller.toggleVisibility,
                                labelRowChild: GestureDetector(
                                  onTap: ()=>Get.toNamed(Routes.forgot_pass_screen),
                                  child: ResponsiveText("Forgot Password?", fontSize: 12,fontWeight: FontWeight.w500,color: AppColors.myTealCyan,),
                                ),
                              )),

                              const SizedBox(height: 20),

                              // divider or.................................
                              DividerAuth(),

                              const SizedBox(height: 15),

                              // apple and google button.................
                              GoogleAppleSignIn(),

                              const SizedBox(height: 30),

                              const Spacer(), //  keeps buttons at bottom

                              // term and condition section........................
                              TermConditionAuth(),

                              const SizedBox(height: 5),

                              // with otp section..........................
                              SizedBox(
                                width: double.infinity,
                                child: controller.isLoading.value
                                    ? AppCircularProgressIndigator()
                                    :  WithoutBg(
                                  onTap: () {
                                    controller.callToSendOtp();
                                  },
                                  text: "With OTP",
                                  color: AppColors.myTealCyan,
                                ),
                              ),

                              const SizedBox(height: 5),

                              // sign in section..........................
                              Obx(()=>SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () {
                                    controller.isInputValid.value
                                      ? controller.callToSign()
                                      : null ;
                                  },
                                  style: ElevatedButton.styleFrom(
                                      minimumSize:
                                      const Size(double.infinity, 40),
                                      backgroundColor: controller.isInputValid.value
                                          ? AppColors.myTealCyan
                                          : AppColors.myTealCyanAlpha,
                                      side: BorderSide.none
                                  ),
                                  child: controller.isLoading.value
                                      ? AppCircularProgressIndigator()
                                      : ResponsiveText(
                                        "Sign In",
                                        fontSize: 14,
                                        color: AppColors.myWhite,
                                      ),
                                ),
                              )),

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
