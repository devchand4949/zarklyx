import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:jarkly/core/constants/app_color.dart';

class TermConditionAuth extends StatefulWidget {
  const TermConditionAuth({super.key});

  @override
  State<TermConditionAuth> createState() => _TermConditionAuthState();
}

class _TermConditionAuthState extends State<TermConditionAuth> {
  bool isAccepted = false;

  @override
  Widget build(BuildContext context) {
    return  Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 18,
          height: 18,
          child: Transform.scale(
            scale: 0.8,
            child: Theme(
              data: Theme.of(context).copyWith(
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
              ),
              child: Checkbox(
                value: isAccepted,
                onChanged: (v) {
                  setState(() => isAccepted = v ?? false);
                },
                side: BorderSide(color: AppColors.myTealCyan, width: 1),
                fillColor: WidgetStateProperty.all(
                  isAccepted ? AppColors.myTealCyan : Colors.transparent,
                ),
                checkColor: AppColors.myWhite,
              ),
            ),
          ),
        ),

        const SizedBox(width: 4), // control spacing yourself
        Expanded(
          child: RichText(
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            text: TextSpan(
              style: TextStyle(
                color: AppColors.myBlack,
                fontSize: 12,
              ),
              children: [
                const TextSpan(text: "I accept the "),
                TextSpan(
                  text: "Terms & Conditions",
                  style: TextStyle(
                    color: AppColors.myTealCyan,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
                const TextSpan(text: " and "),
                TextSpan(
                  text: "Privacy Policy",
                  style: TextStyle(
                    color: AppColors.myTealCyan,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
