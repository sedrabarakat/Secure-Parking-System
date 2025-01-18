import 'package:information_security/core/data/data_sources/local.dart';
import 'package:rsa_encrypt/rsa_encrypt.dart';
import 'package:pointycastle/api.dart' as crypto;
import 'package:pointycastle/export.dart';
import '../../data/models/keyPairModel.dart';

class RSAEncryptor {
  static final RSAEncryptor instance = RSAEncryptor._internal();

  factory RSAEncryptor() {
    return instance;
  }

  RSAEncryptor._internal() {
    setLocalKeyPair();
  }

  String? remoteKeyPair;
  crypto.AsymmetricKeyPair<crypto.PublicKey, crypto.PrivateKey>? myKeyPair;

  Future setLocalKeyPair() async {
    myKeyPair = await getKeyPair();
    RSAKeysPairModel rsaKeysPairModel = RSAKeysPairModel(
        publicKey: await getPublicKeyAsString(),
        privateKey: await getPrivateKeyAsString());

    HiveService.RSABox!.put('myRSAPair', rsaKeysPairModel);
  }

  Future setRemoteKeyPair({required String publicKey}) async {
    remoteKeyPair =
        "-----BEGIN PUBLIC KEY-----\n$publicKey\n-----END PUBLIC KEY-----";
    HiveService.encryptionBox!.put("remoteKeyPair", publicKey);
  }

  Future<crypto.AsymmetricKeyPair<crypto.PublicKey, crypto.PrivateKey>>
      getKeyPair() async {
    var helper = RsaKeyHelper();
    Future<crypto.AsymmetricKeyPair> futureKeyPair =
        helper.computeRSAKeyPair(helper.getSecureRandom());
    return futureKeyPair;
  }

  Future<String> getPublicKeyAsString() async {
    if (myKeyPair == null) await setLocalKeyPair();
    final publicKey = myKeyPair!.publicKey as RSAPublicKey;
    return RsaKeyHelper().encodePublicKeyToPemPKCS1(publicKey);
  }

  Future<String> getPrivateKeyAsString() async {
    if (myKeyPair == null) await setLocalKeyPair();
    final privateKey = myKeyPair!.privateKey as RSAPrivateKey;
    return RsaKeyHelper().encodePrivateKeyToPemPKCS1(privateKey);
  }

  Future<String> encryptText(String text) async {
    try {
      final publicKey = RsaKeyHelper().parsePublicKeyFromPem(remoteKeyPair);
      final encrypted = encrypt(text, publicKey);

      return encrypted;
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
}

/*Future<RSAPublicKey> fetchPublicKey() async {


  final publicKeyPem = response.body; // The public key in PEM format
  return RsaKeyHelper().parsePublicKeyFromPem(publicKeyPem);
}*/
