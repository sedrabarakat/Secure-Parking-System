import 'package:hive_flutter/adapters.dart';


class HiveService{
  static Box? Auth_Box;



  static Future<void>initilized() async {
    Auth_Box = await Hive.openBox('AuthBox');
}







}
