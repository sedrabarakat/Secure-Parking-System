import 'dart:convert';
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:information_security/core/data/data_sources/local.dart';
import 'package:information_security/core/data/models/base_model.dart';
import 'package:information_security/core/helpers/encrypte_helper/aes_encreptor.dart';
import 'package:information_security/core/helpers/encrypte_helper/rsa_encryptor.dart';
import 'package:information_security/features/home/data/model/calc_model.dart';
import '../../../../core/domain/api/api_config.dart';
import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../../../../core/domain/network/services/api_service.dart';
import '../../../../core/domain/network/services/api_services_impl.dart';
import '../../domain/repo/repository.dart';
import '../data_source/remote.dart';
import '../model/park_model.dart';
import '../model/reservation_model.dart';

class HomeRepositoryImpl extends HomeRepository{

  HomeRemoteDataSource remoteDataSource;

  HomeRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<NetworkExceptions,List<ParkModel>>>getAvailableParking()async{
    try{
      List<ParkModel> list= await remoteDataSource.getAvailableParking();
      return right(list);
    }
    catch(error){
      return left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions,ReservationModel>> parkReservation({
    required String encryptedParkNum,
    required String encryptedTime,
  })async{
    try{
      encryptedParkNum=AESEncryptHelper().encrypt(encryptedParkNum);
      encryptedTime=AESEncryptHelper().encrypt(encryptedTime);
      Map<String,dynamic> signatureData={
        "slotNumber":encryptedParkNum,
        "time":encryptedTime
      };
      print(jsonEncode(signatureData));
     BaseModel baseModel=await remoteDataSource.parkReservation(
         encryptedParkNum: encryptedParkNum,
         encryptedTime:    encryptedTime,
         signature:  RSAEncryptor().sign(jsonEncode(signatureData))
     );
     ReservationModel reservationModel=ReservationModel.fromJson(baseModel.data);
     return right(reservationModel);
    }
    catch(error){
      return left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions,String>> keysHandCheck()async{
    try{
      String publicKey=await remoteDataSource.keysHandCheck(
          publicKey: extractPublicKey(HiveService.RSABox!.get('myRSAPair')!.publicKey)
           );
       RSAEncryptor().setRemoteKeyPair(publicKey: publicKey);
       return right("Success Get Public Key");
    }
    catch(error){
      return left(NetworkExceptions.getException(error));
    }
  }


  @override
  Future<Either<NetworkExceptions, String>> updateReservation()async{
    try{
      BaseModel baseModel=await remoteDataSource.updateReservation();
      return right(baseModel.msg);
    }
    catch(error){
      return left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions, CalcModel>> calculatePaid({required spotNumber})async{
    try{
      Map<String,dynamic> map=await remoteDataSource.calculatePaid(spotNumber: spotNumber);
      CalcModel calcModel =CalcModel.fromJson(map);
      return right(calcModel);
    }
    catch(error){
    return left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions, String>> paidReservation({required String amount})
  async{
    try{
      BaseModel baseModel=await remoteDataSource.paidReservation(
          encryptedKey:  await RSAEncryptor().encryptToBytes(AESEncryptHelper().base64Key),
          encryptedIv:   await RSAEncryptor().encryptToBytes(AESEncryptHelper().base64IV),
          encryptedText: AESEncryptHelper().encrypt(amount)
      );

      return right('Payment Has been made');
    }
    catch(error){
      return left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions, String>> addParkingSpot({required String spotNum})
  async{
    try{
      BaseModel baseModel=await remoteDataSource.addParkingSpot(spotNum: spotNum);
      return right(baseModel.msg);
    }
    catch(error){
      return left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions, String>> deleteParkingSpot({required String spotNum})
  async{
    try{
      BaseModel baseModel=await remoteDataSource.deleteParkingSpot(spotNum: spotNum);
      return right(baseModel.msg);
    }
    catch(error){
      return left(NetworkExceptions.getException(error));
    }
  }



  @override
  Future<Either<NetworkExceptions, String>> sendCertificate({required String name}) async {
    try{
      BaseModel baseModel=await remoteDataSource.sendCertificate(common_name: name);
      print(baseModel.msg);
      return right(baseModel.msg);
    }
    catch(error){
      return left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions, String>> downloadCertificate() async {
    try{
      BaseModel baseModel=await remoteDataSource.downloadCertificate();
      print("hi");
      String certificate=baseModel.data.toString();
     // saveToFile(baseModel.data);
      HiveService.certificateBox!.put('certificate', certificate);
      print("done");
      return right(certificate);
    }
    catch(error){
      return left(NetworkExceptions.getException(error));
    }
  }
}
//
// Future<void> saveToFile(String certificate) async {
//   try {
//     print("hello");
//     final tempDir = Directory.systemTemp;
//     final file = File('${tempDir.path}/certificate.txt');
//     await file.writeAsString(certificate);
//     HiveService.certificateBox!.put('certificate', file);
//
//     print("File saved at: ${file.path}");
//   } catch (e) {
//     print("Error saving file: $e");
//   }
// }

