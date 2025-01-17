import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:information_security/features/auth/presentation/screens/login.dart';
import 'package:information_security/features/auth/presentation/screens/sign_up_screen.dart';
import '../../features/home/presentation/screen/home.dart';
import '../data/data_sources/local.dart';

class AppRouter {
  static String kLogin = '/login';
  static String kSignUp = '/signup';
  static String kHome = '/home';

  static final router = GoRouter(
      initialLocation:
          (HiveService.Auth_Box!.get('token') != null) ? kHome : kLogin,
      routes: [
        GoRoute(path: kHome, builder: (context, state) => const HomeScreen()),
        GoRoute(path: kSignUp, builder: (context, state) => SignUpScreen()),
        GoRoute(path: kLogin, builder: (context, state) => LoginScreen())
      ]);
}
