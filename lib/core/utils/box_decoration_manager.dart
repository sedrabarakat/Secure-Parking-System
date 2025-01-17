import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/colors.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

class BoxDecorationManager {
  static BoxDecoration opacityCircular = BoxDecoration(
      borderRadius: BorderRadius.circular(10.sp),
      color: ColorsManager.white.withOpacity(.1));

  static BoxDecoration roundedBorder20({Color? color}) {
    return BoxDecoration(
        borderRadius: BorderRadius.circular(20.sp),
        color: color ?? ColorsManager.white);
  }

  static BoxDecoration roundedBorder10({Color? color}) {
    return BoxDecoration(
        borderRadius: BorderRadius.circular(10.sp),
        color: color ?? ColorsManager.white);
  }

static BoxDecoration circleShape({Color? color}){
    return BoxDecoration(
      shape: BoxShape.circle,
      color: color ?? ColorsManager.gray.withOpacity(.25),
   /*   boxShadow:[
        BoxShadow(
          color: color ?? ColorsManager.lightGray.withOpacity(0.3),  // Gray shadow color with transparency
          spreadRadius: 3,
          blurRadius: 3,
          offset: Offset(0, 1),
        ),
      ]*/
    );
}

  static BoxDecoration circleShapeShadow({Color? color}){
    return BoxDecoration(
      shape: BoxShape.circle,
      color: color ?? ColorsManager.gray.withOpacity(.25), boxShadow: [
          BoxShadow(
            color: ColorsManager.gray.withOpacity(0.3),  // Gray shadow color with transparency
            spreadRadius: 8,
            blurRadius: 0,
            offset: Offset(0, 1),
          ),
        ]
    );
  }

  static BoxDecoration rectangleShape({Color? color}){
    return BoxDecoration(
      shape: BoxShape.rectangle,
      color: color ?? ColorsManager.white,
    );
  }

  static List<BoxShadow> shadowList({Color? color,
    double ? spreadRadius,
    double ? blurRadius,
    Offset ? offset
  }){
    return  [
      BoxShadow(
        color: color ?? ColorsManager.gray.withOpacity(0.4),  // Gray shadow color with transparency
        spreadRadius:spreadRadius ?? 5,
        blurRadius: blurRadius ?? 10,
        offset: offset ?? Offset(0, 6),
      ),
    ];
  }

  static BoxDecoration topRoundedLRBorder({Color? color, double? rounded}) {
    return BoxDecoration(
        borderRadius: BorderRadius.only(
            topLeft:  Radius.circular(rounded ?? 50.r),
            topRight: Radius.circular(rounded ?? 50.r)),
            color: color ?? ColorsManager.white
    );
  }

  static BoxDecoration bottomRoundedLRBorder({Color? color, double? rounded}) {
    return BoxDecoration(
        borderRadius: BorderRadius.only(
            bottomLeft:  Radius.circular(rounded ?? 60.r),
            bottomRight: Radius.circular(rounded ?? 60.r),
        ),
            color: color ?? ColorsManager.white);
  }


  static BoxDecoration calenderDecoration({
    Color ? color,
    double ? rounded
}){
    return  BoxDecoration(
        color:color?? ColorsManager.white,
        borderRadius: BorderRadius.circular(rounded ?? 10.sp)
    );
  }

  static NavBarDecoration navBarDecoration(){
    return NavBarDecoration(
      borderRadius: BorderRadius.circular(20.sp)
    );
  }
}
