import 'package:dartz/dartz.dart';
import 'package:information_security/core/domain/error_handler/network_exceptions.dart';
import 'package:information_security/features/home/data/model/reservation_model.dart';
import '../../data/model/park_model.dart';

abstract class HomeRepository{

  Future<Either<NetworkExceptions,List<ParkModel>>>getAvailableParking();

  Future<Either<NetworkExceptions,ReservationModel>> parkReservation({
    required String encryptedParkNum,
    required String encryptedTime
  });

  Future<Either<NetworkExceptions,String>> keysHandCheck();
}