import 'package:flutter/material.dart';
import '../constants/app_color.dart';
import 'my_responsive.dart';


class CustomInputField extends StatelessWidget {
  final String label;
  final String hint;
  final int? maxLength;
  final int? minLines;
  final int? maxLines;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool obscureText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixTap;
  final String? Function(String?)? validator;
  final Color? labelColor;
  final Color? borderOutLineColor;
  final double? sizeboxHeight;
  final Widget? labelRowChild;
  const CustomInputField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixTap,
    this.validator,
    this.maxLength,
    this.minLines, this.maxLines, this.labelColor, this.borderOutLineColor, this.sizeboxHeight,this.labelRowChild
  });

  @override
  Widget build(BuildContext context) {
    return ResponsivePadding(
      top: 18,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          labelRowChild != null
          ? Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ResponsiveText(label, fontSize: 12, minFontSize: 12, maxFontSize: 12,fontWeight: FontWeight.w500, color: labelColor,),
              labelRowChild!
            ],
          )
          : ResponsiveText(label, fontSize: 12, minFontSize: 12, maxFontSize: 12,fontWeight: FontWeight.w500, color: labelColor,),

          ResponsiveSizedBox(height: 2),
          SizedBox(
            height: sizeboxHeight ?? 40,
            child: TextFormField(
              minLines: minLines,
              maxLines: maxLines,
              maxLength: maxLength,
              controller: controller,
              keyboardType: keyboardType,
              obscureText: obscureText,
              validator: validator,
              cursorColor: AppColors.myLightGrey,
              style: const TextStyle(fontSize: 14),
              decoration: InputDecoration(
                counterText: "",
                filled: true,
                fillColor:AppColors.myWhite,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 4, //  controls height/
                  horizontal: 15,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: borderOutLineColor ?? AppColors.myLightGrey,
                    width: 0.5, //  THIS is the border size
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: borderOutLineColor ?? AppColors.myLightGrey,
                    width: 1,
                  ),
                ),
                hintText: hint,
                hintStyle: TextStyle(fontSize: 12,color: AppColors.myLightGrey,fontWeight: FontWeight.w500,fontStyle: FontStyle.normal),
                // border: OutlineInputBorder(
                //   borderRadius: BorderRadius.circular(10),
                //   borderSide: BorderSide(
                //     color: AppColors.myLightGrey,
                //     width: 2,
                //   ),
                // ),
                prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
                suffixIcon: suffixIcon != null
                    ? GestureDetector(onTap: onSuffixTap, child: Icon(suffixIcon,size: 21,))
                    : null,
                suffixIconColor: AppColors.myLightGrey
              ),
            ),
          ),
        ],
      ),
    );
  }
}
