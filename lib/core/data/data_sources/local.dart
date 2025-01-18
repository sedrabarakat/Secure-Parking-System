import 'package:hive_flutter/adapters.dart';

import '../models/keyPairModel.dart';


class HiveService{
  static Box? Auth_Box;
  static Box<dynamic>? encryptionBox;
  static Box<RSAKeysPairModel>? RSABox;



  static Future<void>initilized() async {
    Auth_Box = await Hive.openBox('AuthBox');
    encryptionBox= await Hive.openBox('EncryptionBox');

    Hive.registerAdapter(RSAKeysPairModelAdapter());//1
    RSABox=await Hive.openBox('RSABox');
}







}
