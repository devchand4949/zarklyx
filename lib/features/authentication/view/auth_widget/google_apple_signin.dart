import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:jarkly/core/constants/app_color.dart';
import 'package:jarkly/features/authentication/viewmodel/signin_controller.dart';
import 'auth_help_style.dart';

class GoogleAppleSignIn extends GetView<SignInController> {
  const GoogleAppleSignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: WithoutBg(
            onTap: () {
              controller.callToSignInWithApple();
            },
            text: "Use Apple",
            icon: "assets/images/apple-icon.png",
            borderColor: AppColors.myLightGrey,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: WithoutBg(
              onTap: () {
                controller.callToSignInWithGoogle();
              },
              text: "Use Google",
              icon: "assets/images/google-icon.png",
              borderColor: AppColors.myLightGrey
          ),
        ),
      ],
    );
  }
}
