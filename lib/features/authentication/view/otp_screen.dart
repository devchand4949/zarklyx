import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/features/authentication/viewmodel/otp_screen_controller.dart';
import 'package:jarkly/routes.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../../core/constants/app_color.dart';
import 'auth_widget/auth_help_style.dart';
import 'auth_widget/signin_top.dart';
import 'auth_widget/term_condition_auth.dart';

class OtpScreen extends GetView<OtpScreenController>  {
  const OtpScreen({super.key});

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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 30),

                              ResponsiveText(
                                "Enter the 6-digit Verification code we sent it in your mail or phone.",
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),

                              const SizedBox(height: 40),


                              // otp input field.................
                              Wrap(
                                alignment: WrapAlignment.start,
                                children: [

                                  Obx(()=> PinCodeTextField(
                                    appContext: context,
                                    length: 6,
                                    controller: controller.otpController,
                                    enableActiveFill: false,
                                    keyboardType: TextInputType.number,
                                    animationType: AnimationType.fade,
                                    cursorColor: AppColors.myTealCyan,
                                    errorAnimationController: controller.errorController,
                                    autoDisposeControllers: false,
                                    pinTheme: PinTheme(
                                      borderWidth: 1.0,
                                      shape: PinCodeFieldShape.box,
                                      borderRadius: BorderRadius.circular(10),
                                      fieldHeight: 40,
                                      fieldWidth: 40,
                                      activeColor:
                                      controller.hasError.value ? Colors.red : AppColors.myTealCyan,
                                      selectedColor:
                                      controller.hasError.value ? Colors.red : AppColors.myTealCyan,
                                      inactiveColor:
                                      controller.hasError.value ? Colors.red : AppColors.myLightGrey,
                                    ),
                                    onChanged: (_){},
                                    onCompleted: (_) => controller.callToVerifiedOtp(),
                                  ),),

                                  Obx(() => controller.hasError.value
                                      ? Column(
                                    children: [
                                      const SizedBox(height: 8),
                                      ResponsiveText(
                                        controller.errorText.value,
                                        fontSize: 13,
                                        color: AppColors.myRed,
                                      ),
                                    ],
                                  )
                                      : const SizedBox.shrink(),
                                  )

                                ],
                              ),


                              const SizedBox(height: 25),

                              Wrap(
                                children: [
                                  ResponsiveText("Didn’t received code?  ", fontSize: 12,fontWeight: FontWeight.w500,),
                                  Obx((){
                                    return controller.secondsLeft.value == 0
                                        ? GestureDetector(
                                          onTap: ()=>controller.resendOtp(),
                                          child: ResponsiveText("Resend code", fontSize: 12,fontWeight: FontWeight.w500,color: AppColors.myTealCyan,))
                                        : ResponsiveText('(00:${controller.secondsLeft.value})', fontSize: 12,fontWeight: FontWeight.w700,color: AppColors.myTealCyan,);
                                  })
                                ],
                              ),

                              const SizedBox(height: 20),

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

                              // verify otp section..........................
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () {
                                    controller.isInputValid.value
                                        ? controller.callToVerifiedOtp()
                                        : null;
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
                                    "Verify OTP",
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

