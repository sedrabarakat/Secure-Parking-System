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