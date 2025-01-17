import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:information_security/core/theme/colors.dart';
import 'package:information_security/core/utils/box_decoration_manager.dart';

Widget customCashedImage({
  required String imageUrl,
  double ? height,
  double ? width,
  BoxFit ? fit
}){
  return CachedNetworkImage(
    height: height ?? 160.h,width:width ?? 180.w,
    imageUrl: imageUrl,
    fit: fit ?? BoxFit.contain,
    placeholder: (context, url) => SizedBox(),
    errorWidget: (context, url, error) =>const Icon(Icons.error),
  );
}

Widget customCircleImage(){
  return Container(
    width: 60.w,height: 60.h,
    decoration: BoxDecorationManager.circleShape(color: ColorsManager.white),
    child: Image.asset('asset/user.png'),
  );
}