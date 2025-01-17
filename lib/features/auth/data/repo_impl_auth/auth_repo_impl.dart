import 'dart:convert';

import 'package:dartz/dartz.dart';
import '../../../../core/data/models/base_model.dart';
import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../../../../core/domain/network/dio_services/dio_helper.dart';
import '../../../../core/helpers/encrypte_helper/aes_encreptor.dart';
import '../../domain/auth_repo/auth_repo.dart';
import '../data_source/remote.dart';
import '../model/user_model.dart';

class AuthRepoImpl extends AuthRepo {
  AuthRemoteSource authRemoteSource;

  AuthRepoImpl(this.authRemoteSource);

  @override
  Future<Either<NetworkExceptions, UserModel>> login({
    required String phoneNum,
    required String password,
  }) async {
    try {
      final BaseModel baseModel = await authRemoteSource.login(
        phoneNum: phoneNum,
        password: password,
        sessionKey: base64Encode(AESEncryptHelper().key.bytes),
        iv: base64Encode(AESEncryptHelper().iv.bytes),
      );
      DioHelper.setToken(baseModel.data['token']);
      UserModel userModel = UserModel.fromJson(baseModel.data['user']);
      return right(userModel);
    } catch (error) {
      return left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions, UserModel>> signUp({
    required String firstName,
    required String lastName,
    required String phoneNum,
    required String carNum,
    required String password,
    required String typeUser,
  }) async {
    try {
      final BaseModel baseModel = await authRemoteSource.signUp(
        firstName: firstName,
        lastName: lastName,
        phoneNum: phoneNum,
        carNum: carNum,
        typeUser: typeUser,
        password: password,
        sessionKey: base64Encode(AESEncryptHelper().key.bytes),
        iv: base64Encode(AESEncryptHelper().iv.bytes),
      );
      DioHelper.setToken(baseModel.data['token']);
      UserModel userModel = UserModel.fromJson(baseModel.data['user']);
      return Right(userModel);
    } catch (error) {

      return left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions, String>> logout() async {
    try {
      BaseModel baseModel = await authRemoteSource.logout();
      return Right(baseModel.msg);
    } catch (error) {
      return left(NetworkExceptions.getException(error));
    }
  }
}
