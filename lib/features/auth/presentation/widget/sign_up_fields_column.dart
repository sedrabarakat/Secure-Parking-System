import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:information_security/core/widgets/custom_dropdown.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/style_manager.dart';
import '../../../../core/utils/validator_manager.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../../data/data_source/remote.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_events.dart';

Widget signFieldsColumn({
  required BuildContext context,
  required formKey
}){
  AuthBloc bloc=AuthBloc.get(context);
  TextEditingController passwordController = TextEditingController();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController(text: '09');
  TextEditingController carNumberController = TextEditingController();
  TextEditingController userTypeController = TextEditingController();

  return  Form(
    key: formKey,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.w ,vertical: 40.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text('First Name',style: StyleManager.lightPoppinsStyle(
              color: ColorsManager.gray
          ),).tr(),
          SizedBox (height: 10.h,),
          CustomTextFormField(
            controller: firstNameController,
            hintText: "Tap Your First Name",
            inputBorder: StyleManager.withoutBorderFields(),
            filled: true,
            validator: (value) =>
                ValidatorManager.instance.validateName(firstNameController.text),
          ),

          SizedBox (height: 25.h,),

          Text('Last Name',style: StyleManager.lightPoppinsStyle(
              color: ColorsManager.gray
          ),).tr(),
          SizedBox (height: 10.h,),
          CustomTextFormField(
            controller: lastNameController,
            hintText: "Tap Your Last Name",
            inputBorder: StyleManager.withoutBorderFields(),
            filled: true,
            validator: (value) =>
                ValidatorManager.instance.validateName(lastNameController.text),
          ),

          SizedBox(height: 25.h,),

          Text('Phone Number'.tr(),style: StyleManager.lightPoppinsStyle(
              color: ColorsManager.gray
          ),),
          SizedBox(height: 10.h,),
          CustomTextFormField(
            controller: phoneNumberController,
            hintText: 'Tap Your Phone Number Here'.tr(),
            inputBorder: StyleManager.withoutBorderFields(),
            filled: true,
            keyboardType: TextInputType.number,
            validator: (value) =>
                ValidatorManager.instance.validatePhone(phoneNumberController.text),
          ),

          SizedBox(height: 25.h,),

          Text('Car Number'.tr(),style: StyleManager.lightPoppinsStyle(
              color: ColorsManager.gray
          ),),
          SizedBox(height: 10.h,),
          CustomTextFormField(
            controller: carNumberController,
            keyboardType: TextInputType.number,
            hintText: 'Tap Your Car Number Here'.tr(),
            inputBorder: StyleManager.withoutBorderFields(),
            filled: true,
            validator: (value) =>
                ValidatorManager.instance.validateCarNumber(carNumberController.text),
          ),

          SizedBox(height: 25.h,),

          Text('password'.tr(),style: StyleManager.lightPoppinsStyle(
              color: ColorsManager.gray
          ),),
          SizedBox(height: 10.h,),
          CustomTextFormField(
            controller: passwordController,
            hintText: 'Tap Your Password Here'.tr(),
            inputBorder: StyleManager.withoutBorderFields(),
            suffixIcon: true,
            filled: true,
            obscureText: true,
            validator: (value) =>
                ValidatorManager.instance.validatePassword(passwordController.text),
          ),

          SizedBox(height: 25.h,),

          CustomDropdown(items: userType, label: "select user type", onSelected: (type){
            userTypeController.text=type;
          },
          hintText: "Select User Type",),

          Padding(
            padding: EdgeInsets.only(left: 50.w,top: 35.h),
            child: CustomElevatedButton(
              onPressed: () {
                if(formKey.currentState!.validate()) {
                  bloc.add(
                    SignUpEvent(
                        firstName: firstNameController.text,
                        lastName:  lastNameController.text,
                        password: passwordController.text,
                        phoneNum: phoneNumberController.text,
                        carNum: carNumberController.text,
                        typeUser: userTypeController.text)
                     );
                }
              }, label: 'Sign In'.tr(),
              minimumSize: Size(250.w,50.h),
            ),
          ),
        ],
      ),
    ),
  );
}