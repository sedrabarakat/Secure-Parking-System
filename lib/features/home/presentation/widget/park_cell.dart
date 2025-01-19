import 'dart:convert';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:information_security/core/helpers/encrypte_helper/aes_encreptor.dart';
import 'package:information_security/core/theme/colors.dart';
import 'package:information_security/core/utils/box_decoration_manager.dart';
import 'package:information_security/core/widgets/custom_elevated_button.dart';
import 'package:information_security/features/home/presentation/bloc/bloc.dart';
import 'package:information_security/features/home/presentation/bloc/states.dart';
import '../../../../core/utils/style_manager.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../data/model/park_model.dart';
import '../bloc/event.dart';

Widget parkCell({required BuildContext context, required ParkModel park}) {
 HomeBloc bloc= HomeBloc.get(context);
  return Container(
    height: 100.h,
    width: 40.w,
    decoration: BoxDecorationManager.roundedBorder20(
        color: ColorsManager.primary.withOpacity(.2)),
    child: Row(
      children: [
        SizedBox(
          width: 20.w,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Park Number : ${park.spotNumber}",
              style: StyleManager.mediumPoppinsStyle(color: ColorsManager.gray),
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              park.status,
              style: StyleManager.mediumPoppinsStyle(color: ColorsManager.gray),
              overflow: TextOverflow.ellipsis,
            )
          ],
        ),
        Expanded(
          child: SizedBox(
          
          ),
        ),
        ConditionalBuilder(
            condition: park.reserveByMe!=null &&  park.reserveByMe==true,
            builder:(context)=> CustomElevatedButton(
              onPressed: (){
                bloc.add(CalcPaidEvent(park.spotNumber));
              },
              label: "Paid",
              borderRadius: 10,
              buttonColor: ColorsManager.red,
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              minimumSize: Size(40.w, 40.h),
            ),
            fallback: (context)=>CustomElevatedButton(
              onPressed: () {
                showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                ).then((time) {
                  if (time != null) {
                    DateTime dateTime = DateTime(
                      DateTime.now().year,
                      DateTime.now().month,
                      DateTime.now().day,
                      time.hour,
                      time.minute,
                    );
                    HomeBloc.get(context).add(ReserveParkEvent(park.id,dateTime.toString(), park.spotNumber));
                  }
                });
              },
              label: "Reserve",
              borderRadius: 10,
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              minimumSize: Size(40.w, 40.h),
            )),
        SizedBox(width: 10.w,),
        if(AuthBloc.get(context).userModel!=null && AuthBloc.get(context).userModel!.typeUser=="employee")
          IconButton(onPressed: (){
            HomeBloc.get(context).add(DeleteParkingSpotEvent(park.spotNumber));
          }, icon: Icon(CupertinoIcons.delete,color: ColorsManager.gray,))
      ],
    ),
  );
}

Future calculatePaidDialog({
  required context
}){
  return  showDialog(
      context: context,
      builder: (context)=>
          Container(
            height: 100.h,width: 50.w,
            decoration: BoxDecorationManager.roundedBorder20(
              color: ColorsManager.white
            ),
            child: Column(),
          )
  );
}

//print(base64Encode(AESEncryptHelper().key.bytes));
//                   print(AESEncryptHelper().iv.bytes);
//                   var ss= AESEncryptHelper().encrypt(dateTime.toString());
//                   var s=AESEncryptHelper().encrypt(park.spotNumber);
//                   print(AESEncryptHelper().encrypt(dateTime.toString()));
//                   print(AESEncryptHelper().encrypt(park.spotNumber));
//                   print(AESEncryptHelper().decrypt(ss));
//                   print(AESEncryptHelper().decrypt(s));