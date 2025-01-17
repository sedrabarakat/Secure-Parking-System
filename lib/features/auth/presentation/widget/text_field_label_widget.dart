import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/style_manager.dart';
import '../../../../core/utils/validator_manager.dart';
import '../../../../core/widgets/custom_dropdown.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../bloc/auth_bloc.dart';

Widget textFieldLabel({
  required BuildContext context,
  required String text,
  required TextEditingController controller,
  IconData ? prefixIcon,
  VoidCallback ? onTap
}){
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 30.w),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(text,style: StyleManager.lightPoppinsStyle(
            fontSize: 14,color: ColorsManager.gray
        ),),
        SizedBox(height: 10.h,),
        CustomTextFormField(
          onTap:onTap,
          controller: controller,
          inputBorder: StyleManager.withoutBorderFields(),
          filled: true,
          prefixIconData: prefixIcon,
          validator:(value)=>
          (text=='Email')?ValidatorManager.instance.validateEmail(controller.text):
          ValidatorManager.instance.validateName(controller.text),
        ),
        SizedBox(height: 20.h,),
      ],
    ),
  );
}



Widget textDropDownLabel({
  required BuildContext context,
  required String text,
  required Map<int,String> items,
  required TextEditingController controller,
  IconData ? prefixIcon
}){
  AuthBloc authBloc = AuthBloc.get(context);
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 30.w),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 10.h,),
        CustomDropdown(
          items: items, label: text,
          onSelected: (value){
          controller.text=value;
          },
          prefixIcon: prefixIcon,
        ),
        SizedBox(height: 20.h,),
      ],
    ),
  );
}

