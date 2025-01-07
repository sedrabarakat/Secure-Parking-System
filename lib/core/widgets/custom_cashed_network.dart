import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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