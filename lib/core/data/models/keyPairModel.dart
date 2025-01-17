
import 'package:hive_flutter/adapters.dart';
import 'package:rsa_encrypt/rsa_encrypt.dart';
import 'package:pointycastle/api.dart' as crypto;

part 'keyPairModel.g.dart';

@HiveType(typeId: 1)
class RSAKeysPairModel{
  @HiveField(0)
  String publicKey;
  @HiveField(1)
  String privateKey;

  RSAKeysPairModel({required this.publicKey,required this.privateKey});
}