import 'package:information_security/core/domain/error_handler/network_exceptions.dart';

abstract class AuthStates {}

final class AuthInitial extends AuthStates {}

class LoadingLoginState extends AuthStates {}
class SuccessLoginState extends AuthStates {}
class ErrorLoginState extends AuthStates {
  String error;
  ErrorLoginState(this.error);
}

class LoadingSignUpState extends AuthStates {}
class SuccessSignUpState extends AuthStates {}
class ErrorSignUpState extends AuthStates {
  String error;
  ErrorSignUpState(this.error);
}


class LoadingLogoutState extends AuthStates {}
class SuccessLogoutState extends AuthStates {}
class ErrorLogoutState extends AuthStates {}

class LoadingGetProfileState extends AuthStates {}
class SuccessGetProfileState extends AuthStates {}
class ErrorGetProfileState extends AuthStates {}

class LoadingUpdateProfileState extends AuthStates {}
class SuccessUpdateProfileState extends AuthStates {}
class ErrorUpdateProfileState extends AuthStates {}

class LoadingForgetPasswordState extends AuthStates {}
class SuccessForgetPasswordState extends AuthStates {}
class ErrorForgetPasswordState extends AuthStates {}

class SwitchReadOnlyState extends AuthStates {}


