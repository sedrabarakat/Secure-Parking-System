import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/colors.dart';
import '../theme/fonts.dart';

// ignore: unused_element

class StyleManager {
  static TextStyle _getTextStyle(
      double fontSize, FontWeight fontWeight, Color color) {
    return TextStyle(
      fontFamily: FontManager.fontFamily,
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
    );
  }

// regular style
  static TextStyle getRegularStyle(
      {double fontSize = FontSize.s12, required Color color}) {
    return _getTextStyle(fontSize, FontWeightManager.regular, color);
  }

// light style
  static TextStyle getLightStyle(
      {double fontSize = FontSize.s12, required Color color}) {
    return _getTextStyle(fontSize, FontWeightManager.light, color);
  }

// medium style
  static TextStyle getMediumStyle(
      {double fontSize = FontSize.s12, required Color color}) {
    return _getTextStyle(fontSize, FontWeightManager.medium, color);
  }

// bold style
  static TextStyle getBoldStyle(
      {double fontSize = FontSize.s12, required Color color}) {
    return _getTextStyle(fontSize, FontWeightManager.bold, color);
  }

// semibold style
  static TextStyle getSemiBoldStyle(
      {double fontSize = FontSize.s12, required Color color}) {
    return _getTextStyle(fontSize, FontWeightManager.semiBold, color);
  }

  static TextStyle boldPoppinsStyle(
      {Color color = Colors.white, double ? fontSize }) {
    return TextStyle(
        color: color,
        fontSize: fontSize ?? 17.sp,
        fontWeight: FontWeightManager.bold,
        fontFamily: FontManager.poppinsFont);
  }

  static TextStyle smiBoldPoppinsStyle(
      {Color color = Colors.white, double ? fontSize }) {
    return TextStyle(
        color: color,
        fontSize: fontSize ?? 16.sp,
        fontWeight: FontWeightManager.semiBold,
        fontFamily: FontManager.poppinsFont);
  }

  static TextStyle mediumPoppinsStyle(
      {Color color = Colors.white, double ? fontSize}) {
    return TextStyle(
        color: color,
        fontSize: fontSize ?? 15.sp,
        fontWeight: FontWeightManager.medium,
        fontFamily: FontManager.poppinsFont);
  }

  static TextStyle lightPoppinsStyle(
      {Color  ? color, double ? fontSize}) {
    return TextStyle(
        color: color ?? ColorsManager.gray,
        fontSize: fontSize ?? 14.sp,
        fontWeight: FontWeightManager.light,
        fontFamily: FontManager.poppinsFont);
  }


  //>>>>>>>>>borders<<<<<<<<<<<
  static OutlineInputBorder defaultBorderFields() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      //borderSide: BorderSide(color: ColorsManager.primary.withOpacity(.6))
    );
  }

  static OutlineInputBorder withoutBorderFields() {
    return OutlineInputBorder(

        borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none);
  }






}
