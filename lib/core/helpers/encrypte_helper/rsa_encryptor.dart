import 'dart:convert';
import 'dart:typed_data';

import 'package:information_security/core/data/data_sources/local.dart';
import 'package:rsa_encrypt/rsa_encrypt.dart';
import 'package:pointycastle/api.dart' as crypto;
import 'package:pointycastle/export.dart';
import '../../data/models/keyPairModel.dart';

import 'package:crypto/crypto.dart';

import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:pointycastle/asymmetric/api.dart' as pc;

class RSAEncryptor {
  static final RSAEncryptor instance = RSAEncryptor._internal();

  factory RSAEncryptor() {
    return instance;
  }

  RSAEncryptor._internal();

  String? remoteKeyPair;
  crypto.AsymmetricKeyPair<crypto.PublicKey, crypto.PrivateKey>? myKeyPair;

  Future setLocalKeyPair() async {
    myKeyPair = await getKeyPair();
    RSAKeysPairModel rsaKeysPairModel = RSAKeysPairModel(
        publicKey: await getPublicKeyAsString(),
        privateKey: await getPrivateKeyAsString());

    HiveService.RSABox!.put('myRSAPair', rsaKeysPairModel);
    //print(HiveService.RSABox!.get('myRSAPair')!.publicKey);
  }

  Future setRemoteKeyPair({required String publicKey}) async {
    remoteKeyPair =publicKey;
    HiveService.encryptionBox!.put("remoteKeyPair", publicKey);
  }

  String encryptWithRSA(String text) {
    final publicKey = encrypt.RSAKeyParser().parse(remoteKeyPair!);

    // Ensure the parsed key is of type RSAPublicKey
    if (publicKey is! pc.RSAPublicKey) {
      throw Exception("The provided public key is not a valid RSAPublicKey");
    }

    final encrypter = encrypt.Encrypter(encrypt.RSA(publicKey: publicKey));
    final encrypted = encrypter.encrypt(text);

    return base64.encode(encrypted.bytes);
  }

  String decryptWithRSA(String base64EncryptedText, String privateKeyPEM) {
    final privateKey = encrypt.RSAKeyParser().parse(privateKeyPEM);

    // Ensure the parsed key is of type RSAPrivateKey
    if (privateKey is! pc.RSAPrivateKey) {
      throw Exception("The provided private key is not a valid RSAPrivateKey");
    }

    final encrypter = encrypt.Encrypter(encrypt.RSA(privateKey: privateKey));
    final encrypted = encrypt.Encrypted(base64.decode(base64EncryptedText));
    return encrypter.decrypt(encrypted);
  }

  String sign(String data) {
    // Hash the data using SHA256
    final hashedData = sha256.convert(utf8.encode(data)).bytes;

    // Create the signer
    final signer = Signer('SHA-256/RSA');

    // Sign the hashed data
    signer.init(true, PrivateKeyParameter<RSAPrivateKey>(myKeyPair!.privateKey));
    final signature = signer.generateSignature(Uint8List.fromList(hashedData)) as RSASignature;

    // Return Base64 encoded signature
    return base64Encode(signature.bytes);
  }


  Future<crypto.AsymmetricKeyPair<crypto.PublicKey, crypto.PrivateKey>>
  getKeyPair() async {
    var helper = RsaKeyHelper();
    Future<crypto.AsymmetricKeyPair> futureKeyPair =
    helper.computeRSAKeyPair(helper.getSecureRandom());
    return futureKeyPair;
  }

  Future<String> getPublicKeyAsString() async {
    //if (myKeyPair == null) await setLocalKeyPair();
    final publicKey = myKeyPair!.publicKey as RSAPublicKey;
    return RsaKeyHelper().encodePublicKeyToPemPKCS1(publicKey);
  }

  Future<String> getPrivateKeyAsString() async {
    //if (myKeyPair == null) await setLocalKeyPair();
    final privateKey = myKeyPair!.privateKey as RSAPrivateKey;
    return RsaKeyHelper().encodePrivateKeyToPemPKCS1(privateKey);
  }


}

/*String extractPublicKey(String pem) {
  final regex = RegExp(r'-----BEGIN [^-]+-----([\s\S]+?)-----END [^-]+-----');
  final match = regex.firstMatch(pem);
  if (match != null) {
    return match.group(1)!.replaceAll('\n', '').replaceAll('\r', '');
  }
  throw Exception('Invalid PEM format');
}*/

/*Future<RSAPublicKey> fetchPublicKey() async {


  final publicKeyPem = response.body; // The public key in PEM format
  return RsaKeyHelper().parsePublicKeyFromPem(publicKeyPem);
   Future<String> encryptText(String text) async {
    try {
      final publicKey = RsaKeyHelper().parsePublicKeyFromPem(remoteKeyPair);
      final encrypted = encrypt(text, publicKey);

      return encrypted;
    } catch (e) {
      throw Exception("Failed to encrypt : $e");
    }
  }

  Future encryptToBytes(String text) async {
    try {
      print(remoteKeyPair);
      final publicKey = RsaKeyHelper().parsePublicKeyFromPem(remoteKeyPair);

      final encrypted = encrypt(text, publicKey);
      final bytes=utf8.encode(encrypted);
      return base64Encode(bytes);
    } catch (e) {
      throw Exception("Failed to encrypt : $e");
    }
  }

  Future<String> decryptText(String text) async {
    try {
      final privateKey = RsaKeyHelper().parsePrivateKeyFromPem(
          HiveService.RSABox!.get('myRSAPair')!.privateKey);
      final decrypted = decrypt(text, privateKey);

      return decrypted;
    } catch (e) {
      throw Exception("Failed to decrypt : $e");
    }
  }
}*/
