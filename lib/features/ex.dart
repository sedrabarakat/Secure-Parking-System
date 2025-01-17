/*
import 'dart:convert';
import 'package:rsa_encrypt/rsa_encrypt.dart';
import 'package:pointycastle/export.dart';

class RSAEncryption {
  // Function to fetch the public key from the server
  Future<RSAPublicKey> fetchPublicKey() async {
    // Replace this with the API URL to retrieve the public key
    final response = await http.get(Uri.parse('https://your-server.com/api/public-key'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load public key');
    }

    final publicKeyPem = response.body; // The public key in PEM format
    return RsaKeyHelper().parsePublicKeyFromPem(publicKeyPem);
  }

  // Function to encrypt the text using the public key
  Future<String> encryptText(String text) async {
    // Fetch the public key
    final publicKey = await fetchPublicKey();

    // Encrypt the text
    final encrypted = encrypt(text, publicKey);

    // Encode the encrypted text in Base64
    return base64Encode(encrypted);
  }
}*/
