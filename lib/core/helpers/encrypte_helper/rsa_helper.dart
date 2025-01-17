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

