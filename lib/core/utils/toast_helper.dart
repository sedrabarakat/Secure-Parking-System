import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:information_security/core/utils/style_manager.dart';

import '../theme/colors.dart';

class ToastHelper{

   static notificationToast({
     required String msg
}){
    return  BotToast.showNotification(
      backgroundColor: ColorsManager.primary,
      margin: EdgeInsets.symmetric(horizontal: 20.h),
      title: (_) => Text("$msg",
        style: StyleManager.mediumPoppinsStyle(
            color: CupertinoColors.white
        ),),
    );
  }






}