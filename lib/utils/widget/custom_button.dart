import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test_task/utils/constant/app_colors.dart';
import 'package:test_task/utils/widget/text_widget.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback ontap;
  final double? height;
  final double? width;

  /// If provided, uses solid color. If null, we use [gradient] (defaults to the blue gradient you asked).
  final Color? buttonColor;

  /// Optional custom gradient (used only when [buttonColor] is null).
  final Gradient? gradient;

  final Color? shadowColor;
  final Color? textColor;
  final double? fontSize;
  final double? borderRadius;
  final Color? borderColor;
  final Widget? centerWidget;
  final bool? paddingWidth;
  final List<BoxShadow>? boxShadow;
  final FontWeight? fontWeight;

  const CustomButton({
    super.key,
    required this.text,
    this.centerWidget,
    required this.ontap,
    this.height,
    this.width,
    this.buttonColor,
    this.gradient,
    this.textColor,
    this.fontSize,
    this.borderRadius,
    this.borderColor,
    this.boxShadow,
    this.paddingWidth,
    this.fontWeight,
    this.shadowColor,
  });

  @override
  Widget build(BuildContext context) {
    final bool fullWidth = (paddingWidth == true);
    final double h = (fullWidth ? 55.h : (height ?? 60.h));
    final double w = width ?? double.infinity;

    final Gradient appliedGradient =
        gradient ??
        const LinearGradient(
          colors: [Color(0xff1879B8), Color(0xff00AEF0)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        );

    final BorderRadius br = BorderRadius.circular(borderRadius ?? 100.r);

    return SizedBox(
      height: h,
      width: w,
      child: Material(
        color: Colors.transparent,
        elevation: 0,
        shadowColor: (shadowColor ?? AppColors.whiteColor).withOpacity(0.2),
        borderRadius: br,
        child: Ink(
          decoration: BoxDecoration(
            // If you pass a solid color, we use it; otherwise we apply gradient
            color: buttonColor,
            gradient: buttonColor == null ? appliedGradient : null,
            borderRadius: br,
            border: Border.all(color: borderColor ?? Colors.transparent),
            boxShadow: boxShadow,
          ),
          child: InkWell(
            onTap: ontap,
            borderRadius: br,
            child: Center(
              child:
                  centerWidget ??
                  TextWidget(
                    text: text,
                    color: textColor ?? AppColors.whiteColor,
                    fontSize: fontSize ?? 17.sp,
                    fontWeight: fontWeight ?? FontWeight.w500,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
