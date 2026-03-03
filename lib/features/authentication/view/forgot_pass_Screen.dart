import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jarkly/core/common_widgets/form_text_field.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/features/authentication/viewmodel/forgotpass_controller.dart';
import 'package:jarkly/routes.dart';
import '../../../core/constants/app_color.dart';
import 'auth_widget/auth_help_style.dart';
import 'auth_widget/signin_top.dart';
import 'auth_widget/term_condition_auth.dart';

class ForgotPassScreen extends GetView<ForgotPassController> {
  const ForgotPassScreen({super.key});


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
                      ForgotPassTop(),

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
                                hint: "0128238900",
                                controller: controller.forgotPassController,
                              ),

                              const Spacer(), //  keeps buttons at bottom

                              // term and condition section........................
                             TermConditionAuth(),
                              const SizedBox(height: 5),

                              // with otp section..........................
                              SizedBox(
                                width: double.infinity,
                                child: WithoutBg(
                                  onTap: () {
                                    Get.back();
                                  },
                                  text: "Back",
                                  color: AppColors.myTealCyan,
                                ),
                              ),

                              const SizedBox(height: 5),

                              // sign in section..........................
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () {
                                    Get.toNamed(Routes.otp);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    minimumSize:
                                    const Size(double.infinity, 40),
                                  ),
                                  child: ResponsiveText(
                                    "Continue",
                                    fontSize: 14,
                                    color: AppColors.myWhite,
                                  ),
                                ),
                              ),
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
