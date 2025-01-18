import 'dart:convert';
import 'package:encrypt/encrypt.dart' as encryptor;
import 'package:encrypt/encrypt.dart';
import 'package:information_security/core/data/data_sources/local.dart';

class AESEncryptHelper{

  static final AESEncryptHelper instance = AESEncryptHelper._internal();


  factory AESEncryptHelper(){
    return instance;
  }

  AESEncryptHelper._internal();

  late final key ;
  late final iv;

  initAesEncryptor(){
    key=encryptor.Key.fromSecureRandom(32);
    iv=IV.fromSecureRandom(16);
    HiveService.encryptionBox!.put('sessionKey', base64Encode(key.bytes));
    HiveService.encryptionBox!.put('aesIV',      base64Encode( iv.bytes));
  }


  String encrypt(String originalText) {
    final cipher = AESMode.cbc;

    final encrypter = Encrypter(AES(key, mode: cipher));
    final encryptedText = encrypter.encrypt(originalText, iv: iv);

    final encryptedData = iv.bytes + encryptedText.bytes;

    return base64Encode(encryptedData);
  }



  //{
  //       'key': base64Encode(key.bytes),
  //       'iv': base64Encode(iv.bytes),
  //       'encryptedText': base64Encode(encryptedData),
  //     };

  String decrypt(String base64EncryptedText) {
    final cipher = AESMode.cbc;
    final encryptedBytes = base64Decode(base64EncryptedText);
    final ivBytes = encryptedBytes.sublist(0, 16);
    final actualEncryptedBytes = encryptedBytes.sublist(16);
    final decryptionIv = IV(ivBytes);
    final encrypter = Encrypter(AES(key, mode: cipher));
    final decryptedText = encrypter.decrypt(Encrypted(actualEncryptedBytes), iv: decryptionIv);

    return decryptedText;
  }

}


String extractPublicKey(String pem) {
  final regex = RegExp(r'-----BEGIN [^-]+-----([\s\S]+?)-----END [^-]+-----');
  final match = regex.firstMatch(pem);
  if (match != null) {
    return match.group(1)!.replaceAll('\n', '').replaceAll('\r', '');
  }
  throw Exception('Invalid PEM format');
}

/*import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';
import 'package:pointycastle/export.dart';

class EncryptHelper{

  static final EncryptHelper instance = EncryptHelper._internal();


  factory EncryptHelper(){
    return instance;
  }

  EncryptHelper._internal();

  static String generateSessionKey() {
    final secureRandom = Random.secure();
    final key = List<int>.generate(32, (_) => secureRandom.nextInt(256)); // 32 bytes for AES-256
    return base64Url.encode(key); // Return Base64-encoded key
  }

  // Generate a 16-byte IV for CBC
  static Uint8List generateIV() {
    final secureRandom = Random.secure();
    return Uint8List.fromList(List<int>.generate(16, (_) => secureRandom.nextInt(256))); // 16 bytes IV
  }

  Uint8List pad(Uint8List input, int blockSize) {
    final paddingLength = blockSize - (input.length % blockSize);
    return Uint8List.fromList([...input, ...List.filled(paddingLength, paddingLength)]);
  }

  Uint8List unpad(Uint8List input) {
    final paddingLength = input.last;
    return input.sublist(0, input.length - paddingLength);
  }

  // Encrypt with AES-256-CBC
  Uint8List aesEncrypt(String plainText, Uint8List key, Uint8List iv) {
    final cipher = CBCBlockCipher(AESFastEngine()); // AES in CBC mode
    final params = ParametersWithIV(KeyParameter(key), iv);

    cipher.init(true, params); // true = encryption

    final plainBytes = Uint8List.fromList(utf8.encode(plainText));
    final paddedPlainBytes = pad(plainBytes, cipher.blockSize);

    return processBlocks(cipher, paddedPlainBytes);
  }

  // Decrypt with AES-256-CBC
  String aesDecrypt(Uint8List encryptedBytes, Uint8List key, Uint8List iv) {
    final cipher = CBCBlockCipher(AESFastEngine()); // AES in CBC mode
    final params = ParametersWithIV(KeyParameter(key), iv);

    cipher.init(false, params); // false = decryption

    final decryptedPadded = processBlocks(cipher, encryptedBytes);
    final decryptedBytes = unpad(decryptedPadded);

    return utf8.decode(decryptedBytes);
  }

  Uint8List processBlocks(BlockCipher cipher, Uint8List input) {
    final output = Uint8List(input.length);

    for (var offset = 0; offset < input.length; offset += cipher.blockSize) {
      cipher.processBlock(input, offset, output, offset);
    }

    return output;
  }


}*/


