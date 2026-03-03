import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ResponsiveText(
          "Privacy Policy",
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: SafeArea(
        child: Center(child: Text("privercy policy page"),)
      ),
    );
  }
}
