import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_custom_clippers/flutter_custom_clippers.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/style_manager.dart';
import '../../../../core/utils/toast_helper.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_states.dart';
import '../widget/login_fields_column.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context){

    return BlocConsumer<AuthBloc,AuthStates>(
      listener: (context,state){
        if(state is SuccessLoginState) {
          //ToastHelper.notificationToast(msg: "Welcome");
          context.go(AppRouter.kHome);
        }
        if(state is ErrorLoginState) {
          ToastHelper.notificationToast(msg: state.error);
        }
      },
      builder: (context,state){
        return Scaffold(
          backgroundColor: ColorsManager.white,
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipPath(
                  clipper: WaveClipperOne(),
                  child: Container(
                    height: 180.h,
                    color: ColorsManager.primary,
                  ),
                ),
                SizedBox(height: 60.h,),
                Text("Welcome Back",style: StyleManager.boldPoppinsStyle(color: ColorsManager.primary,
                    fontSize: 30.sp),),
                SizedBox(height: 20.h,),
                Text("Login to your Account",style: StyleManager.lightPoppinsStyle(color: ColorsManager.gray),),
                SizedBox(height: 80.h,),
                loginFieldsColumn(context: context, formKey: formKey,),
              ],
            ),
          ),
        );
      },
    );
  }
}