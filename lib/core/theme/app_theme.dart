
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/app_size.dart';
import '../utils/style_manager.dart';
import 'colors.dart';
import 'fonts.dart';

ThemeData getApplicationTheme() {
  return ThemeData(
    timePickerTheme: TimePickerThemeData(
    dayPeriodColor: ColorsManager.primary.withOpacity(.2),
    backgroundColor: Colors.white, // Background color of the time picker
    hourMinuteTextColor: MaterialStateColor.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return Colors.white; // Text color when selected
      }
      return ColorsManager.primary; // Text color when unselected
    }),
    hourMinuteColor: MaterialStateColor.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return ColorsManager.primary; // Background color when selected
      }
      return ColorsManager.primary.withOpacity(0.1); // Background color when unselected
    }),
    dialHandColor: ColorsManager.primary, // Color of the dial hand
    dialBackgroundColor: ColorsManager.primary.withOpacity(0.1), // Background color of the dial
    entryModeIconColor: ColorsManager.primary, // Icon color for switching modes
    helpTextStyle: TextStyle(
      color: ColorsManager.primary, // Color of the help text
      fontWeight: FontWeight.bold,
    ),
    hourMinuteTextStyle: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: ColorsManager.primary,
    ),
    dialTextColor: MaterialStateColor.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return Colors.white; // Dial text color when selected
      }
      return ColorsManager.primary; // Dial text color when unselected
    }),
  ),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        foregroundColor: MaterialStateProperty.all(ColorsManager.primary), // Button text color
      ),
    )
  );

}