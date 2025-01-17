import 'package:dartz/dartz.dart';
import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../../data/model/user_model.dart';
import '../auth_repo/auth_repo.dart';

class AuthUseCases {

  AuthRepo authRepo;

  AuthUseCases(this.authRepo);

  Future<Either<NetworkExceptions, UserModel>> login({
    required String phoneNum,
    required String password,
  }) async {
    return await authRepo.login(phoneNum: phoneNum, password: password);
  }

  Future<Either<NetworkExceptions, UserModel>> signUp({
    required String firstName,
    required String lastName,
    required String phoneNum,
    required String carNum,
    required String password,
    required String typeUser,
  }) async {
    return await authRepo.signUp(
      firstName: firstName,
      lastName: lastName,
      phoneNum:phoneNum,
      carNum:carNum,
      typeUser:typeUser,
      password: password,
    );
  }

  Future<Either<NetworkExceptions,String>>logout()async{
    return await authRepo.logout();
  }

}