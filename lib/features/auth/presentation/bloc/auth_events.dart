import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {}

class LoginEvent extends AuthEvent {
  String phoneNum;
  String password;

  LoginEvent({required this.phoneNum, required this.password});

  @override
  List<Object?> get props => [phoneNum, password];
}

class SignUpEvent extends AuthEvent {
  String firstName;
  String lastName;
  String password;
  String phoneNum;
  String carNum;
  String typeUser;

  SignUpEvent(
      {required this.firstName,
      required this.lastName,
      required this.password,
      required this.phoneNum,
      required this.carNum,
      required this.typeUser});

  @override
  List<Object?> get props =>
      [firstName, lastName, firstName, password, phoneNum, carNum, typeUser];
}

class GetProfileEvent extends AuthEvent {
  @override
  List<Object?> get props => [];
}

class UpdateProfileEvent extends AuthEvent {
  String firstName;

  String lastName;

  String email;

  String gender;

  String phone;

  String birthDate;

  String? currentPassword;

  String? newPassword;

  String? newPasswordConfirmation;

  bool? subscribedNewsLetter;

  UpdateProfileEvent(
      {required this.firstName,
      required this.lastName,
      required this.email,
      required this.gender,
      required this.birthDate,
      required this.phone,
      this.currentPassword,
      this.newPassword,
      this.newPasswordConfirmation,
      this.subscribedNewsLetter});

  @override
  List<Object?> get props => [
        firstName,
        lastName,
        email,
        gender,
        birthDate,
        phone,
        currentPassword,
        newPassword,
        newPasswordConfirmation
      ];
}

class ForgetPasswordEvent extends AuthEvent {
  String email;

  ForgetPasswordEvent({required this.email});

  @override
  List<Object?> get props => [email];
}

class LogoutEvent extends AuthEvent {
  @override
  List<Object?> get props => [];
}

class SwitchReadOnlyEvent extends AuthEvent {
  @override
  List<Object?> get props => [];
}
