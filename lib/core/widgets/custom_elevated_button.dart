import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/colors.dart';
import '../utils/style_manager.dart';


class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton(
      {super.key,
        required this.onPressed,
        required this.label,
        this.icon,
        this.buttonColor,
        this.iconColor,
        this.elevation = 2.0,
        this.borderRadius = 30,
        this.padding = const EdgeInsets.all(16.0),
        this.minimumSize,
        this.maximumSize,
        this.textStyle});

  final VoidCallback onPressed;
  final String label;
  final IconData? icon;
  final Color? buttonColor;
  final Color? iconColor;
  final TextStyle? textStyle;
  final double elevation;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final Size ? minimumSize;
  final Size ?maximumSize;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        minimumSize: minimumSize ??  Size(250.w, 20.h),
      //  maximumSize: maximumSize ??  Size(400.w, 20.h),
        backgroundColor: buttonColor ?? ColorsManager.primary,
        elevation: elevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        padding: padding,
      ),
      onPressed: onPressed,
      child: icon != null
          ? Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: iconColor ?? Colors.white),
           SizedBox(width: 8.w),
          Text(
            label,
            style: textStyle?? StyleManager.mediumPoppinsStyle(),
          ),
        ],
      )
          : Text(
        label,
        style: textStyle?? StyleManager.mediumPoppinsStyle(
          fontSize: 16.sp
        )
      ),
    );
  }
}