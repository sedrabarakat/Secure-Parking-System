import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/style_manager.dart';
import '../../../../core/utils/validator_manager.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_events.dart';

Widget loginFieldsColumn({
  required BuildContext context,
  required  formKey
}){
  AuthBloc bloc=AuthBloc.get(context);
  TextEditingController phoneNumController = TextEditingController(text: '09');
  TextEditingController passwordController = TextEditingController();
  return  Form(
    key: formKey,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Phone Number',style: StyleManager.lightPoppinsStyle(
              color: ColorsManager.gray
          ),).tr(),
          SizedBox (height: 10.h,),
          CustomTextFormField(
            controller: phoneNumController,
            hintText: "Tap Your Name Here",
            inputBorder: StyleManager.withoutBorderFields(),
            filled: true,
            validator: (value) =>
                ValidatorManager.instance.validatePhone(phoneNumController.text),
          ),

          SizedBox(height: 35.h,),

          Text('Password',style: StyleManager.lightPoppinsStyle(
              color: ColorsManager.gray
          ),).tr(),
          SizedBox (height: 10.h,),
          CustomTextFormField(
            obscureText: true,
            suffixIcon: true,
            controller: passwordController,
            hintText: "Tap Your Password",
            inputBorder: StyleManager.withoutBorderFields(),
            filled: true,
            validator: (value) =>
                ValidatorManager.instance.validatePassword(passwordController.text),
          ),
          Padding(
            padding: EdgeInsets.only(left: 50.w,top: 55.h),
            child: CustomElevatedButton(
              padding: EdgeInsets.symmetric(vertical: 15.h),
              onPressed: () {
                if(formKey.currentState!.validate()){
                  bloc.add(LoginEvent(phoneNum: phoneNumController.text,password: passwordController.text));
                }
            }, label: 'login'.tr(),
            ),
          ),

          Padding(
            padding: EdgeInsets.only(left: 60.w,top: 30.h),
            child: Row(
              children: [
                Text('Don\'t have an account ?'.tr(),style: StyleManager.lightPoppinsStyle(
                    color: ColorsManager.gray
                ),),
                TextButton(onPressed: (){
                  GoRouter.of(context).push(AppRouter.kSignUp);
                }, child: Text("Sign up".tr(),style:StyleManager.mediumPoppinsStyle(
                    color: ColorsManager.primary
                )),)
              ],),
          ),

        ],
      ),
    ),
  );
}