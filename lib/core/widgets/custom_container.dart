import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/colors.dart';
import '../utils/box_decoration_manager.dart';

class CustomContainer extends StatelessWidget{
  Widget ? child;
  double ? topPad;
  double ? leftPad;
  double ? rightPad;
  Decoration ? decoration;
  double ? height;
  double ? width;

  CustomContainer({super.key,this.child,this.leftPad,this.rightPad,this.topPad,this.decoration,
    this.height,this.width});

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: height,
      width: width ?? 414.w,
      padding: EdgeInsets.only(
        top:   topPad ??50.h,
        left:  leftPad ??20.w,
        right: rightPad ??20.w,
      ),
      decoration:decoration ?? BoxDecorationManager.topRoundedLRBorder(
          color: ColorsManager.white
      ),
      child: child,
    );
  }
}