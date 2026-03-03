import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/common_widgets/my_responsive.dart';

class TermCondition extends StatelessWidget {
  const TermCondition({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ResponsiveText(
          "Terms & Conditions",
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ResponsivePadding(
            horizontal: 20,
            child: Text("term and condition page ")
          ),
        ),
      ),
    );
  }
}

