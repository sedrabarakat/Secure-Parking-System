import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_custom_clippers/flutter_custom_clippers.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:information_security/core/routing/app_router.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/style_manager.dart';
import '../../../../core/utils/toast_helper.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_states.dart';
import '../widget/sign_up_fields_column.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc,AuthStates>(
        listener: (context,state ) {
          if(state is SuccessSignUpState) {
            ToastHelper.notificationToast(msg: "your account created Successfully");
            context.go(AppRouter.kHome);
          }
          if(state is ErrorSignUpState) {
            ToastHelper.notificationToast(msg: state.error);
          }
        },
        builder: (context, states) {
          return Scaffold(
            backgroundColor: ColorsManager.white,
            appBar: AppBar(
              backgroundColor: ColorsManager.primary,
              surfaceTintColor: ColorsManager.primary,
              leading: IconButton(onPressed: (){
                context.pop();
              }, icon: const Icon(Icons.arrow_back_ios,color: ColorsManager.white,))
            ),
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ClipPath(
                    clipper: WaveClipperOne(),
                    child: Container(
                      height: 90.h,
                      color: ColorsManager.primary,
                    ),
                  ),
                  SizedBox(
                    height: 30.h,
                  ),
                  Text(
                    "Sign Up",
                    style: StyleManager.boldPoppinsStyle(
                        color: ColorsManager.primary, fontSize: 28.sp),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Text(
                    "Create your Account",
                    style: StyleManager.lightPoppinsStyle(
                        color: ColorsManager.gray),
                  ),
                  signFieldsColumn(context: context, formKey: formKey)
                ],
              ),
            ),
          );
        });
  }
}
