import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:information_security/core/domain/error_handler/network_exceptions.dart';
import 'package:information_security/features/home/data/model/calc_model.dart';
import 'package:information_security/features/home/data/model/reservation_model.dart';
import '../../data/model/park_model.dart';

abstract class HomeRepository{

  Future<Either<NetworkExceptions,List<ParkModel>>>getAvailableParking();

  Future<Either<NetworkExceptions,ReservationModel>> parkReservation({
    required String encryptedParkNum,
    required String encryptedTime,
  });

  Future<Either<NetworkExceptions,String>> paidReservation({
    required String amount
  });

  Future<Either<NetworkExceptions,String>> keysHandCheck();

  Future<Either<NetworkExceptions,CalcModel>> calculatePaid({
    required spotNumber
  });

  Future<Either<NetworkExceptions,String>> updateReservation();

  Future<Either<NetworkExceptions,String>> deleteParkingSpot({
    required String spotNum
  });

  Future<Either<NetworkExceptions,String>> addParkingSpot({required String spotNum});

  Future<Either<NetworkExceptions,String>> sendCertificate({required String name});
  Future<Either<NetworkExceptions,String>> downloadCertificate();

}