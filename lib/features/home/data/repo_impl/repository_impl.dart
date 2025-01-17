import 'package:dartz/dartz.dart';
import 'package:information_security/core/data/data_sources/local.dart';
import 'package:information_security/core/data/models/base_model.dart';
import 'package:information_security/core/helpers/encrypte_helper/aes_encreptor.dart';
import 'package:information_security/core/helpers/encrypte_helper/rsa_encryptor.dart';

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
      String publicKey=await remoteDataSource.keysHandCheck(
          publicKey: HiveService.RSABox!.get('myRSAPair')!.publicKey);
       RSAEncryptor().setRemoteKeyPair(publicKey: publicKey);
      return right("Success Get Public Key");
    }
    catch(error){
      return left(NetworkExceptions.getException(error));
    }
  }

}
