import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class CustomButton extends StatelessWidget {
  final String buttonType; // 'elevated', 'outlined', or 'text'
  final String buttonName;
  final Color fontColor;
  final Color outlineColor;
  final Color? backgroundColor;
  final VoidCallback onPressed;

  const CustomButton({
    super.key,
    this.buttonType = 'elevated',
    required this.buttonName,
    this.fontColor = AppColors.burgundy,
    this.outlineColor = AppColors.burgundy,
    this.backgroundColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final String type = buttonType.toLowerCase();
    final EdgeInsets padding = EdgeInsets.symmetric(
      horizontal: 18.w,
      vertical: 9.h,
    );
    final RoundedRectangleBorder shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8.r),
    );
    final Widget label = CustomText(
      text: buttonName,
      fontSize: 13.sp,
      fontWeight: FontWeight.w600,
      color: fontColor,
    );

    if (type == 'outlined') {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: padding,
          shape: shape,
          side: BorderSide(color: outlineColor),
          backgroundColor: backgroundColor ?? AppColors.white,
        ),
        child: label,
      );
    }

    if (type == 'text') {
      return TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          padding: padding,
          shape: shape,
        ),
        child: label,
      );
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: padding,
        shape: shape,
        backgroundColor: backgroundColor ?? AppColors.burgundy,
        foregroundColor: fontColor,
      ),
      child: label,
    );
  }
}