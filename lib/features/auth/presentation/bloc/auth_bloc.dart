import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:information_security/core/data/data_sources/local.dart';
import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../../../../core/helpers/encrypte_helper/aes_encreptor.dart';
import '../../data/model/user_model.dart';
import '../../domain/auth_usecase/auth_usecases.dart';
import 'auth_events.dart';
import 'auth_states.dart';

class AuthBloc extends Bloc<AuthEvent, AuthStates> {
  final AuthUseCases authUseCase;

  AuthBloc(this.authUseCase) : super(AuthInitial()) {
    on<LoginEvent>(login);
    on<SignUpEvent>(signup);
    on<LogoutEvent>(logout);
  }

  static AuthBloc get(context) => BlocProvider.of(context);

  UserModel ? userModel;
  Future<void> login(LoginEvent event, Emitter<AuthStates> emit) async {
    emit(LoadingLoginState());
    return await authUseCase
        .login(phoneNum: event.phoneNum, password: event.password,)
        .then((value) {
      value.fold((error) {
        emit(ErrorLoginState(
            NetworkExceptions.getErrorMessage(error)
        ));
      }, (user) {
        userModel=user;
        emit(SuccessLoginState());
      });
    });
  }

  Future<void> signup(SignUpEvent event,
      Emitter<AuthStates> emit) async {
    emit(LoadingSignUpState());
    await authUseCase
        .signUp(
        firstName: event.firstName,
        lastName: event.lastName,
        phoneNum: event.phoneNum,
        carNum: event.carNum,
        password: event.password,
        typeUser: event.typeUser,
    )
        .then((value) {
      value.fold((error) {
        emit(ErrorSignUpState(
          NetworkExceptions.getErrorMessage(error)
        ));
      }, (user) {
        userModel=user;
        emit(SuccessSignUpState());
      });
    });
  }



  Future<void> logout(LogoutEvent event,
      Emitter<AuthStates> emit) async {
    emit(LoadingLogoutState());
    await authUseCase.logout().then((value) {
      value.fold((error) {
        emit(ErrorLogoutState());
      }, (msg) {
        userModel=null;
        print(msg);
        Hive.deleteFromDisk();
        emit(SuccessLogoutState());
      });
    });
  }


}
