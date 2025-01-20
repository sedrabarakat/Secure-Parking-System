import 'dart:io';

import 'package:information_security/core/domain/error_handler/network_exceptions.dart';

abstract class HomeStates{}

class InitHomeState extends HomeStates{}

class LoadingGetAvailableParkState extends HomeStates{}
class SuccessGetAvailableParkState extends HomeStates{}
class ErrorGetAvailableParkState extends HomeStates{
  NetworkExceptions networkExceptions;

  ErrorGetAvailableParkState(this.networkExceptions);
}

class LoadingReserveParkState extends HomeStates{}
class SuccessReserveParkState extends HomeStates{
  String parkNum;

  SuccessReserveParkState(this.parkNum);
}
class ErrorReserveParkState extends HomeStates{
  NetworkExceptions networkExceptions;

  ErrorReserveParkState(this.networkExceptions);
}

class LoadingHandCheckState extends HomeStates{}
class SuccessHandCheckState extends HomeStates{}
class ErrorHandCheckState extends HomeStates{
  NetworkExceptions networkExceptions;

  ErrorHandCheckState(this.networkExceptions);
}

class LoadingPaidState extends HomeStates{}
class SuccessPaidState extends HomeStates{}
class ErrorPaidState extends HomeStates{
  NetworkExceptions networkExceptions;
  ErrorPaidState(this.networkExceptions);
}

class LoadingCalcPaidState extends HomeStates{}
class SuccessCalcPaidState extends HomeStates{}
class ErrorCalcPaidState extends HomeStates{
  NetworkExceptions networkExceptions;
  ErrorCalcPaidState(this.networkExceptions);
}

class LoadingUpdateParkingState extends HomeStates{}
class SuccessUpdateParkingState extends HomeStates{}
class ErrorUpdateParkingState extends HomeStates{
  NetworkExceptions networkExceptions;
  ErrorUpdateParkingState(this.networkExceptions);
}


class LoadingAddParkingState extends HomeStates{}
class SuccessAddParkingState extends HomeStates{
  String message;

  SuccessAddParkingState(this.message);
}
class ErrorAddParkingState extends HomeStates{
  NetworkExceptions networkExceptions;
  ErrorAddParkingState(this.networkExceptions);
}


class LoadingDeleteParkingState extends HomeStates{}
class SuccessDeleteParkingState extends HomeStates{
  String message;

  SuccessDeleteParkingState(this.message);
}
class ErrorDeleteParkingState extends HomeStates{
  NetworkExceptions networkExceptions;
  ErrorDeleteParkingState(this.networkExceptions);
}


class LoadingCertificateState extends HomeStates{}
class SuccessCertificateState extends HomeStates{
 final String message;

  SuccessCertificateState(this.message);
}
class ErrorCertificateState extends HomeStates{
  NetworkExceptions networkExceptions;
  ErrorCertificateState(this.networkExceptions);
}


class LoadingDownloadCertificateState extends HomeStates{}
class SuccessDownloadCertificateState extends HomeStates{
  final String certificate;
  SuccessDownloadCertificateState(this.certificate);
}
class ErrorDownloadCertificateState extends HomeStates{
  NetworkExceptions networkExceptions;
  ErrorDownloadCertificateState(this.networkExceptions);
}