import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:information_security/core/helpers/encrypte_helper/aes_encreptor.dart';
import 'package:information_security/core/helpers/encrypte_helper/rsa_encryptor.dart';
import 'app.dart';
import 'core/bloc/bloc_observer.dart';
import 'core/data/data_sources/local.dart';
import 'core/locator/locator.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await locatorSetUp();

  await Hive.initFlutter();
  await HiveService.initilized();

  Bloc.observer = MyBlocObserver();

  await RSAEncryptor().setLocalKeyPair();
  await AESEncryptHelper().initAesEncryptor();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);



  runApp(const MyApp());

}


/*
  final privateKey = '''
-----BEGIN PRIVATE KEY-----
MIICdgIBADANBgkqhkiG9w0BAQEFAASCAmAwggJcAgEAAoGBAO6KwEPzzc3iq97o
cb+bwSBDLP8VrMTv+CHjix1dZqg8EsHThP7qltEKMr7C/96wzxxu251xOty4LVl8
fvBchaW71V/BaRVzIQGZrUp8mvEesoQ9jTZmLjINWPyjISCym1AGoMr2m69zitHm
i0Bv4tz3vKfZ/JKYPPX+DoVCOCdRAgMBAAECgYAsJp5DdYKoEsZA8cDr+AYc1JIl
fHuHz+qbSyRagQkZJlVKbr30+LKFal/OEwWM0CjlWFdpoqWEaMpr/7D3CAjsMoay
CX2crVA3lKsZslxbwEBbkDSHNP9W3qtEuW0Hy1d0IfBFzxj4CFugpztOabHYuRcn
AabkgvsA+0jmnr1IgQJBAPlpjZYyUgEfUt+da+ltfx9DFgjUV/v0Qte/LZ6Mqv44
xYc/KofrNAyoV8Wxo1zWq5eUPJQKb9kq92f9xGU6eIkCQQD017JBK5MNyFfiJYPg
13Zf7HVpcJOWc0Hwixcjm+e0UP401LyvCtQZGZTJWc+ewVjHiAVyephi+se1N+z6
yvaJAkEAsoYpQH8YT5FaQpFtspIb0ga0+PD1YXU/eypuvvQ1WO7OBLbj/JIQmZbN
7MXwBv3pqQAENHscADhPCvKL52Fo8QJAHCG0X3yMNucwAdHhpzHabgcTLnw62OyB
RQwWKoc9RiCQNK3EyC/sUr33tHLXQhxhAPwF9DNV0vmRfKbiWaZ8UQJAOKLm53o1
XULHsvLKkOza474UopG2ZGCe6jtlQ4dcTAuaNxkff5AChwbak4hVVlQmr22cG6hP
l5BpgyY6dEoI8Q==
-----END PRIVATE KEY-----
''';

  final publicKey = '''
-----BEGIN PUBLIC KEY-----
MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDuisBD883N4qve6HG/m8EgQyz/
FazE7/gh44sdXWaoPBLB04T+6pbRCjK+wv/esM8cbtudcTrcuC1ZfH7wXIWlu9Vf
wWkVcyEBma1KfJrxHrKEPY02Zi4yDVj8oyEgsptQBqDK9puvc4rR5otAb+Lc97yn
2fySmDz1/g6FQjgnUQIDAQAB
-----END PUBLIC KEY-----
''';

 var sss=encryptWithRSA("ss",publicKey);
 print(sss);

 var ss=decryptWithRSA(sss,privateKey);
 print(ss);
*/

/*  RSAEncryptor().setRemoteKeyPair(publicKey:  "-----BEGIN PUBLIC KEY-----\r\nMIIEIjANBgkqhkiG9w0BAQEFAAOCBA8AMIIECgKCBAEA3VnxXd7l0Su8vXZiegHL\r\nWgMTY2hCavrMx9AcdQZV7RytToKrL0he8Pj16p8ahXEo3nnyW/QKo/+aB3kgwJkj\r\nUHdxoFgKGkUc+aSCYL/OAkoBWMNAYSK5SzgqzvrVnP8Z5HNhxDmU4F/BQKFUu8Ut\r\nyjai8qdrST9UCWoCXuWO4MQ6na2rRRQJbnDSMI3WyrEag6MLsUFl60eVxEJCjuvV\r\nmHonz1Av0jTX1b7xhdowYRjORf7OLNdQ3GWpcFdjCppfio3QVyLnnYQs4PThpkh7\r\nUQ59yoQ47glZ3RhA7ff0Wq7trW7fdYBQDhLXQ8nPbYPU2p8DtYYn1Oxw7ZztLO3/\r\nSj4godNXIuTs6B4nTcmk1hpZZOyxDEQvRAA4EbC58S3igRhA+ztWtWMpYerxSnJp\r\n1JgxhE6l1Pn2BKBpGfSCLrtIaLnbp+vT1WbywlNbveqXSxcvU/vGm83UdjN6Yd6S\r\nb3VhfwkPVgvhtxKuJDaAUBQU9Md4EkH6rgFlfQyGKN3MY2qOX3HnEpdVDR3243WF\r\nvkX0Z2EaKyOBOgCzwedOzhlt1sW5jm+sG5Pg2Dyo3vC+3pww/CzYjZVJmEMEVmEH\r\nVrzfJfEC3oXOtqkqn7MnkQQBggMX0FI32NJkgHdBEP7yHkKZGGOPopQc/OH13n4k\r\ngvp3+ncXPVUiK0600+ABr8OAHlb0geHS/PF0hk9SYGKTkSedT0nFTw7G2gqLPyqy\r\n09cpIeTrcTBhW8H7YUeneR4qVDp9m9jp7/AozxjvwpkvXM99hzDSZ4jxYYafVxax\r\nCi0VKPqGBIOGAvpoxLSPUUB5DjucJFlRfwsVlk73bM0T6HYWVohQ490H+xmevz4x\r\n9IZ+0GLD5whS687Nptvn6+RcmwKUp1ovqcZKSp0A55ZZsfV4OU0Y0b2hzVz7rprk\r\nWGehYblU26v9q0LwZQSn7OsxVRdOj0Q2cIbjhsU08jOFt2QBxgvMdz7t4+FnGsEC\r\nIbnP8RlgWRSW7SbZY8YRY9d0RbH8K+bXpyGt9SDbPLJohznUCU1ljRF93R1UsF7r\r\nFWPcrn6j5OoCGvvg7JvfURk87xXV2wxjvCdIODjfLrehrrv9VmgJxrn4fEVJIs82\r\nIrbDcXvQx15ITOoWglIexRkIB4LLyVvdZceqST/+162L+cnVgBvzyx2BK/UF3xFr\r\nhKkiE7HK7mgV9XygWK81imVbuoYKQ1JFm7JqGLevIo4bL0mB1xiphfwqVvzj78J1\r\n/NEVChL1BPuuhncs3NZ+XbNM3ohoJgWbmgSj24Eg6HXR7XeeLIATnk8OKYWIFEW/\r\nj36sjQ4PHnc3Cv++nQ1fN86v4x40Sq2FS/V5juxplrnzyaUQeCHA8RQLizhYUr5V\r\nRQIDAQAB\r\n-----END PUBLIC KEY-----");
  print(await RSAEncryptor().encryptToBytes("here"));*/

/* final publicKey="-----BEGIN PUBLIC KEY-----\r\nMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAyAv0wgsWXljJkiw0C/aq\r\nqjM2j9a1G86ederYN6t4lAjaX+eu3tOt/Dd/YuSqFcfcKwp8Et3pWWl4xOAJGJal\r\nCmTcYQoVCmFYP5RInpIU50TT6++j+63VNhPZ5YAjgeN91IoxmvRGXVVyxiLnb34F\r\nabLqB9/wG6HQ/+aGvFXIG5k2tP3maS0oaoYwyYxI8Ef88Bqd8+v/1E1ZsDk1khgo\r\nHuQFB6NNX/PrSJKHHXApC6LXiH8J40SEjk0mS8k42N1yfyRsOPdc87FFmSekPhVQ\r\nijYl1R48EpaT4PiA5p/ljAhEa7qU/3rf/Pu5MopnNRuyAJtd47/ttdGY8DFsLf6w\r\n/wIDAQAB\r\n-----END PUBLIC KEY-----";

  final key= AESEncryptHelper().base64Key;
  final iv= AESEncryptHelper().base64IV;
  print(key);
  print(iv);*/











