import 'package:bloc/bloc.dart';
import 'package:encrypt/encrypt.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:information_security/core/helpers/encrypte_helper/aes_encreptor.dart';
import 'package:information_security/core/helpers/encrypte_helper/rsa_encryptor.dart';
import 'app.dart';
import 'core/bloc/bloc_observer.dart';
import 'core/data/data_sources/local.dart';
import 'core/locator/locator.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await locatorSetUp();

  await Hive.initFlutter();
  await HiveService.initilized();

  Bloc.observer = MyBlocObserver();

  await RSAEncryptor().setLocalKeyPair();
  await AESEncryptHelper().initAesEncryptor();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

 /* print('kkkkkkkkkkkkkkkkkkkkk');
  print(RSAEncryptor().sign("hi"));*/


  runApp(const MyApp());

}

