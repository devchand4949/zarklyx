import 'dart:math';

import 'package:flutter/material.dart';
import 'package:jarkly/core/constants/app_color.dart';


class AttachedIconButton extends StatelessWidget {
  final VoidCallback onTap;
  const AttachedIconButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        height: 40,
        width: 40,
        margin: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.myTokenAttachment,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Transform.rotate(
          angle: pi / 4, // rotate
          child: IconButton(
            onPressed: onTap,
            icon: Icon(
              Icons.attach_file_rounded,
              color: AppColors.myBlue,
              size: 24,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
