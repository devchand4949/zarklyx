import 'package:flutter/material.dart';
import 'package:jarkly/core/constants/app_color.dart';
import 'new_token/new_token_label.dart';

class NewTokenInput extends StatelessWidget {
  final String? title;
  final String hint;
  final Widget? child;
  final TextEditingController controller;
  final int? minLines;
  final int? maxLines;
  final double? fieldHeight;
  final bool? isBorderShow;
  final VoidCallback? onTap;
  final  Function(String value)? onSubmit;
  const NewTokenInput({super.key, this.title, required this.hint, this.child, required this.controller, this.minLines, this.maxLines, this.fieldHeight, this.isBorderShow, this.onTap,this.onSubmit});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        NewTokenLabel(title: title),
        const SizedBox(height: 7),
        InkWell(
          onTap: onTap,
          child: Container(
            height: fieldHeight ?? 38,
            decoration: BoxDecoration(
              color: AppColors.myTokenNotDown,
              borderRadius: BorderRadius.circular(10),
              border: isBorderShow == true ? Border.all(
                  color: AppColors.myLightGrey, // or your AppColors
                  width: 0.6, //  1px border
                ) : null
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    onSubmitted:  onSubmit,
                    cursorColor: AppColors.myLightGrey,
                    minLines: minLines ?? 1,        // optional but safe
                    maxLines: minLines ?? 1,        // optional but safe

                    textAlignVertical: TextAlignVertical.center,

                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),

                    decoration: InputDecoration(
                      isDense: true,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 0,
                      ),
                      hintText: hint,
                      hintStyle: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.myCancelButtonColor,
                      ),
                    ),
                  ),

                ),
                //  only add when not null
                if (child != null) child!,
              ],
            ),
          ),
        ),
      ],
    );
  }
}
