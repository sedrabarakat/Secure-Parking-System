import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/style_manager.dart';
import '../../../../core/widgets/custom_cashed_network.dart';

Widget homeTitle (){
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
        ],
      ));
}