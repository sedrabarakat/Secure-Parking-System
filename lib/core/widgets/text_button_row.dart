import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/colors.dart';
import '../utils/style_manager.dart';

Widget textButtonRow({
  required BuildContext context,
  required String text,
  required String buttonText,
  VoidCallback ? press

}) {
  return Row(
    children: [
      Text(text, style: StyleManager.boldPoppinsStyle(
          color: ColorsManager.black, fontSize: 16.sp),),
      SizedBox(width: 190.w,),
      TextButton(onPressed: press ?? (){}, child:
      Text(buttonText,
        style: StyleManager.mediumPoppinsStyle(color: ColorsManager.black,
            fontSize: 15),),)
    ],
  );
}
