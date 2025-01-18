import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:information_security/core/data/data_sources/local.dart';
import 'package:information_security/core/data/models/base_model.dart';
import 'package:information_security/core/helpers/encrypte_helper/aes_encreptor.dart';
import 'package:information_security/core/helpers/encrypte_helper/rsa_encryptor.dart';
import 'package:information_security/features/home/data/model/calc_model.dart';

import '../../../../core/domain/error_handler/network_exceptions.dart';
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
    required String encryptedTime
  })async{
    try{
      print(AESEncryptHelper().key);
     BaseModel baseModel=await remoteDataSource.parkReservation(
         encryptedParkNum: AESEncryptHelper().encrypt(encryptedParkNum),
         encryptedTime:    AESEncryptHelper().encrypt(encryptedTime));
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
      print("${HiveService.RSABox!.get('myRSAPair')!.publicKey}");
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
          encryptedKey: await RSAEncryptor().encryptText(base64Encode(AESEncryptHelper().key.bytes)),
          encryptedIv:  await RSAEncryptor().encryptText(base64Encode(AESEncryptHelper().iv.bytes)),
          encryptedText: AESEncryptHelper().encrypt(amount));

      return right('Payment Has been made');
    }
    catch(error){
      return left(NetworkExceptions.getException(error));
    }
  }

}
