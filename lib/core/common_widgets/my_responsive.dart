
import 'package:flutter/material.dart';
import '../constants/app_color.dart';

/// Extensions for Responsive Scaling
extension ResponsiveExtension on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  /// Scale width but clamp between [min, max]
  double w(double value, {double? min, double? max}) {
    final scaled = (value / 375.0) * screenWidth;
    if (min != null && scaled < min) return min;
    if (max != null && scaled > max) return max;
    return scaled;
  }

  /// Scale height but clamp between [min, max]
  double h(double value, {double? min, double? max}) {
    final scaled = (value / 812.0) * screenHeight;
    if (min != null && scaled < min) return min;
    if (max != null && scaled > max) return max;
    return scaled;
  }

  /// Scale font but clamp between [min, max]
  double sp(double value, {double? min, double? max}) {
    final scaled = (value / 375.0) * screenWidth;
    if (min != null && scaled < min) return min;
    if (max != null && scaled > max) return max;
    return scaled;
  }
}

///  Responsive Padding Widget
class ResponsivePadding extends StatelessWidget {
  final Widget child;
  final double? left;
  final double? right;
  final double? top;
  final double? bottom;
  final double? all;
  final double? horizontal;
  final double? vertical;

  /// Optional min/max values
  final double? min;
  final double? max;

  const ResponsivePadding({
    super.key,
    required this.child,
    this.left,
    this.right,
    this.top,
    this.bottom,
    this.all,
    this.horizontal,
    this.vertical,
    this.min,
    this.max,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: all != null
            ? context.w(all!, min: min, max: max)
            : (horizontal != null
            ? context.w(horizontal!, min: min, max: max)
            : (left != null ? context.w(left!, min: min, max: max) : 0)),
        right: all != null
            ? context.w(all!, min: min, max: max)
            : (horizontal != null
            ? context.w(horizontal!, min: min, max: max)
            : (right != null ? context.w(right!, min: min, max: max) : 0)),
        top: all != null
            ? context.h(all!, min: min, max: max)
            : (vertical != null
            ? context.h(vertical!, min: min, max: max)
            : (top != null ? context.h(top!, min: min, max: max) : 0)),
        bottom: all != null
            ? context.h(all!, min: min, max: max)
            : (vertical != null
            ? context.h(vertical!, min: min, max: max)
            : (bottom != null ? context.h(bottom!, min: min, max: max) : 0)),
      ),
      child: child,
    );
  }
}

/// Responsive SizedBox Widget
class ResponsiveSizedBox extends StatelessWidget {
  final double? width;
  final double? height;

  /// Optional min/max
  final double? minWidth;
  final double? maxWidth;
  final double? minHeight;
  final double? maxHeight;
  final Widget? child;

  const ResponsiveSizedBox({
    super.key,
    this.width,
    this.height,
    this.minWidth,
    this.maxWidth,
    this.minHeight,
    this.maxHeight,
    this.child
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width != null ? context.w(width!, min: minWidth, max: maxWidth) : null,
      height: height != null ? context.h(height!, min: minHeight, max: maxHeight) : null,
      child: child,
    );
  }
}

///  Responsive Text Widget
class ResponsiveText extends StatelessWidget {
  final String text;
  final double fontSize;
  final double? minFontSize;
  final double? maxFontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final int? maxLines;
  final TextDecoration? underline;
  final TextDecoration? lineCheked;

  const ResponsiveText(
      this.text, {
        super.key,
        required this.fontSize,
        this.minFontSize,
        this.maxFontSize,
        this.fontWeight,
        this.color,
        this.textAlign,
        this.overflow,
        this.maxLines,
        this.underline,
        this.lineCheked
      });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: TextStyle(
          fontFamily: 'inter',
          fontSize: context.sp(fontSize, min: minFontSize, max: maxFontSize),
          fontWeight: fontWeight,
          color: color ?? AppColors.myBlack,
          decoration: underline ?? lineCheked ?? TextDecoration.none,
          decorationColor: Colors.grey,
          decorationThickness: 1.5
      ),
    );
  }
}