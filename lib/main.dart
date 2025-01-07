import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'app.dart';
import 'core/bloc/bloc_observer.dart';
import 'core/data/data_sources/local.dart';
import 'core/locator/locator.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await locatorSetUp();

  await Hive.initFlutter();
  await HiveService.initilized();
  await EasyLocalization.ensureInitialized();
  Bloc.observer = MyBlocObserver();


  runApp(const MyApp());
}



