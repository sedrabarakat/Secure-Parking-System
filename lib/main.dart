import 'dart:convert';
import 'dart:typed_data';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/adapters.dart';
import 'app.dart';
import 'core/bloc/bloc_observer.dart';
import 'core/data/data_sources/local.dart';
import 'core/locator/locator.dart';
import 'package:pointycastle/asymmetric/api.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await locatorSetUp();

  await Hive.initFlutter();
  await HiveService.initilized();
  //await EasyLocalization.ensureInitialized();
  Bloc.observer = MyBlocObserver();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MyApp());

}

// Function to encode the public key to PEM format
String encodePublicKeyToPem(RSAPublicKey publicKey) {
  var modulusBase64 = base64Encode(bigIntToBytes(publicKey.modulus!));
  var exponentBase64 = base64Encode(bigIntToBytes(publicKey.exponent!));

  return """
-----BEGIN RSA PUBLIC KEY-----
Modulus: $modulusBase64
Exponent: $exponentBase64
-----END RSA PUBLIC KEY-----
""";
}

// Function to encode the private key to PEM format
String encodePrivateKeyToPem(RSAPrivateKey privateKey) {
  var modulusBase64 = base64Encode(bigIntToBytes(privateKey.modulus!));
  var privateExponentBase64 = base64Encode(bigIntToBytes(privateKey.privateExponent!));

  return """
-----BEGIN RSA PRIVATE KEY-----
Modulus: $modulusBase64
Private Exponent: $privateExponentBase64
-----END RSA PRIVATE KEY-----
""";
}

// Helper function to convert BigInt to a byte array
Uint8List bigIntToBytes(BigInt bigInt) {
  var byteList = <int>[];
  var temp = bigInt;

  while (temp > BigInt.zero) {
    byteList.insert(0, (temp & BigInt.from(0xff)).toInt());
    temp = temp >> 8;
  }

  return Uint8List.fromList(byteList);
}



//working
/*
  final secureRandom = SecureRandom('Fortuna')..seed(KeyParameter(Platform.instance.platformEntropySource().getBytes(32)));
  final keyGen = RSAKeyGenerator();
  final rsaParams = RSAKeyGeneratorParameters(BigInt.parse('65537'), 1024, 64);
  final paramsWithRnd = ParametersWithRandom(rsaParams, secureRandom);
  keyGen.init(paramsWithRnd);

  final keyPair = keyGen.generateKeyPair();
  final publicKey = keyPair.publicKey as RSAPublicKey;
  final privateKey = keyPair.privateKey as RSAPrivateKey;*/


/*
  final plainText = 'Lorem ipsum dolor sit amet, consectetur adipiscing elit';
   final key = d.Key.fromUtf8(EncryptHelper.generateSessionKey());
   print(key.base64);
  final iv = IV.fromLength(16);


  final encrypter = Encrypter(AES(key));

  final encrypted = encrypter.encrypt(plainText, iv: iv);
  final decrypted = encrypter.decrypt(encrypted, iv: iv);

  print(decrypted); // Lorem ipsum dolor sit amet, consectetur adipiscing elit
  print(encrypted.base64);

 */

/*final sessionKey = EncryptHelper.generateSessionKey();
  print('Session Key (Base64): $sessionKey');

  // Convert the Base64 key to bytes
  final keyBytes = base64Url.decode(sessionKey);
  print(keyBytes);

  final iv = EncryptHelper.generateIV();
  print("iv is " "${base64Encode(iv)}");
  print(iv);

  // Plain text to encrypt
  final plainText = 'Hello, AES Encryption!';
  print('Plain Text: $plainText');

  // Encrypt
  final encrypted = EncryptHelper().aesEncrypt(plainText, keyBytes,iv);
  print('Encrypted (Base64): ${base64Encode(encrypted)}');

  // Decrypt
  final decrypted = EncryptHelper().aesDecrypt(encrypted, keyBytes,iv);
  print('Decrypted Text: $decrypted');
*/








/////////////////////////////////////////

/*SecureRandom generateSecureRandom() {
  // Use Fortuna random generator
  final secureRandom = SecureRandom("Fortuna");

  return secureRandom;
}

Uint8List _createRandomSeed() {
  final seed = Uint8List(32); // Generate a 32-byte seed
  final random = SecureRandom("Fortuna");

  for (int i = 0; i < seed.length; i++) {
    seed[i] = Random.secure().nextInt(256);
  }
  return seed;
}*/

////2048 is bit length
//keyGen.init(ParametersWithRandom(RSAKeyGeneratorParameters(BigInt.parse('65537'), 2048, 64), secureRandom));

/*
  final keyPair = keyGen.generateKeyPair();
  final publicKey = keyPair.publicKey as RSAPublicKey;
  final privateKey = keyPair.privateKey as RSAPrivateKey;
*/

