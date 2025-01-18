import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:information_security/core/routing/app_router.dart';

import '../../../../core/utils/style_manager.dart';
import '../../../../core/widgets/custom_cashed_network.dart';

Widget homeTitle (context){
  return Padding(
      padding: EdgeInsets.only(
          top: 40.h, left: 30.w, bottom: 40.h),
      child: Row(
        children: [
          customCircleImage(),
          SizedBox(
            width: 20.w,
          ),
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "user name ",
                  style: StyleManager.smiBoldPoppinsStyle(),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  "Balance ${3000}",
                  style: StyleManager.smiBoldPoppinsStyle(),
                  overflow: TextOverflow.ellipsis,
                )
              ],
            ),
          ),
          Expanded(
              child: IconButton(onPressed: (){
                GoRouter.of(context).go(AppRouter.kLogin);
              },
              icon: Icon(Icons.door_back_door,color: CupertinoColors.white,)))
        ],
      ));
}