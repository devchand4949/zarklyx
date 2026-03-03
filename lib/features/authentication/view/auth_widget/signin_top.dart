import 'package:flutter/material.dart';
import 'package:jarkly/core/constants/app_color.dart';
import 'package:jarkly/core/constants/sources.dart';
import '../../../../core/common_widgets/my_responsive.dart';



// sign in top section......................
class SigninTop extends StatelessWidget {
  const SigninTop({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 5),
          //right side icon..............................
          BrandLogo(),
          const SizedBox(height: 15),
          ResponsiveText("Sign In", fontSize: 22,fontWeight: FontWeight.w500),
          const SizedBox(height:5),
          // visit website ............................
          Wrap(
            children: [
              ResponsiveText(
                "Need an Account?  ",
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
              GestureDetector(
                onTap: () {},
                child: ResponsiveText(
                  "Visit Website",
                  fontSize: 12,
                  color: AppColors.myTealCyan,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }
}

// forgot pass top section......................
class ForgotPassTop extends StatelessWidget {
  const ForgotPassTop({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 5),
          //right side icon..............................
          BrandLogo(),
          const SizedBox(height: 15),
          ResponsiveText("Forgot Password", fontSize: 22,fontWeight: FontWeight.w500,),
          const SizedBox(height: 5),
          // visit website ............................
          Wrap(
            children: [
              ResponsiveText(
                "Enter your email or Mobile no to reset password",
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ],
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }
}

// sign in top logo section......................
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return
      SizedBox(
        height: 90,
      child: Row(
        children: [
          Expanded(
              flex: 1,
              child: SizedBox()
          ),
          Expanded(
              flex: 1,
              child: Image.asset(AppSources.brandLogo)
          ),
        ],
      ));
  }
}
