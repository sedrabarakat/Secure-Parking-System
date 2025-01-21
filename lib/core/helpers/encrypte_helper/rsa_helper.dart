/*import 'dart:convert';

import "package:pointycastle/export.dart";
import 'dart:typed_data';
import 'package:pointycastle/src/platform_check/platform_check.dart';
import 'dart:math';


class RsaHelper{

  static final RsaHelper instance = RsaHelper._internal();

  factory RsaHelper() {
    return instance;
  }

  RsaHelper._internal();

  static final secureRandom = SecureRandom('Fortuna')..seed(KeyParameter(Platform.instance.platformEntropySource().getBytes(32)));
  final keyGen = RSAKeyGenerator();
  static final rsaParams = RSAKeyGeneratorParameters(BigInt.parse('65537'), 1024, 64);
  final paramsWithRnd = ParametersWithRandom(rsaParams, secureRandom);

  void initRSA()=>keyGen.init(paramsWithRnd);

  RSAKeysPair generatePublicPrivateKeys(){
    final keyPair = keyGen.generateKeyPair();
    final publicKey = keyPair.publicKey as RSAPublicKey;
    final privateKey = keyPair.privateKey as RSAPrivateKey;
    return RSAKeysPair(publicKey: publicKey, privateKey: privateKey);
  }


  Uint8List rsaEncrypt(RSAPublicKey publicKey, String plainText) {
    final cipher = RSAEngine()
      ..init(true, PublicKeyParameter<RSAPublicKey>(publicKey)); // true = encryption

    final plainData = Uint8List.fromList(utf8.encode(plainText));
    return cipher.process(plainData);
  }


  String rsaDecrypt(RSAPrivateKey privateKey, Uint8List encryptedData) {
    final cipher = RSAEngine()
      ..init(false, PrivateKeyParameter<RSAPrivateKey>(privateKey)); // false = decryption

    final decryptedData = cipher.process(encryptedData);
    return utf8.decode(decryptedData);
  }

}



class RSAKeysPair{
  RSAPublicKey publicKey;
  RSAPrivateKey privateKey;
  RSAKeysPair({required this.publicKey,required this.privateKey});
}*/

import 'package:encrypt/encrypt.dart';
import 'package:pointycastle/pointycastle.dart';
import 'package:pointycastle/asymmetric/rsa.dart';
import 'package:pointycastle/asymmetric/api.dart';
import 'dart:convert';
import 'dart:typed_data';

/*
String encryptWithRSA(String plaintext, String publicKeyPem) {
  final parser = RSAKeyParser();
  final publicKey = parser.parse(publicKeyPem) as RSAPublicKey;

  final encryptor = OAEPEncoding(RSAEngine())
    ..init(true, PublicKeyParameter<RSAPublicKey>(publicKey));

  final input = Uint8List.fromList(utf8.encode(plaintext));
  final output = encryptor.process(input);

  return base64.encode(output);
}*/

import 'dart:convert';
import 'dart:typed_data';
import 'package:pointycastle/export.dart';

/*
String encryptWithRSA(String plaintext, String publicKeyPem) {
  // تحويل مفتاح RSA العام إلى كائن
  final parser = RSAKeyParser();
  final RSAPublicKey publicKey = parser.parse(publicKeyPem) as RSAPublicKey;

  // إعداد التشفير باستخدام RSA مع PKCS1
  final rsaEngine = RSAEngine()
    ..init(
      true, // true لتشفير النص
      PublicKeyParameter<RSAPublicKey>(publicKey),
    );

  // تحويل النص إلى بايتات
  final input = Uint8List.fromList(utf8.encode(plaintext));
  final encrypted = rsaEngine.process(input);

  // تحويل النص المشفر إلى Base64
  return base64.encode(encrypted);
}
*/

String sign="sedra";
