import 'package:dartz/dartz.dart';
import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../../data/model/park_model.dart';
import '../../data/model/reservation_model.dart';
import '../repo/repository.dart';

class HomeUseCase{
  HomeRepository repository;
  HomeUseCase(this.repository);

  Future<Either<NetworkExceptions,List<ParkModel>>>getAvailableParking(){
   return repository.getAvailableParking();
  }

  Future<Either<NetworkExceptions,ReservationModel>> parkReservation({
    required String encryptedParkNum,
    required String encryptedTime
  }){
    return repository.parkReservation(encryptedParkNum: encryptedParkNum, encryptedTime: encryptedTime);
  }

  Future<Either<NetworkExceptions,String>> keysHandCheck(){
    return repository.keysHandCheck();
  }
}