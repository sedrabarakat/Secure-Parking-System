import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:information_security/core/locator/locator.dart';
import 'package:information_security/core/theme/app_theme.dart';
import 'package:information_security/features/auth/presentation/bloc/auth_bloc.dart';
import 'core/domain/network/bloc/network_bloc.dart';
import 'core/routing/app_router.dart';
import 'features/auth/domain/auth_usecase/auth_usecases.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
      BlocProvider(
          create: (context) => getIt<NetworkBloc>()..add(NetworkObserve())),
      BlocProvider(
          create: (context) => AuthBloc(getIt<AuthUseCases>())),
    ],
        child:  ScreenUtilInit(
          designSize: const Size(414, 896),
          minTextAdapt: true,
          splitScreenMode: true,
          child: MaterialApp.router(
              builder:BotToastInit(),
              theme:  getApplicationTheme(),
              debugShowCheckedModeBanner: false,
              title: 'Security Information App Project',
              routerConfig: AppRouter.router,
              ),
        ));
  }
}