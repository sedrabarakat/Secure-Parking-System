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
class SuccessReserveParkState extends HomeStates{}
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