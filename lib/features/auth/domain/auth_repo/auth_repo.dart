import 'package:dartz/dartz.dart';
import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../../data/model/user_model.dart';


abstract class AuthRepo{

  Future<Either<NetworkExceptions,UserModel>>login({
    required String phoneNum,
    required String password,
  });

  Future<Either<NetworkExceptions,UserModel>>signUp({
    required String firstName,
    required String lastName,
    required String phoneNum,
    required String carNum,
    required String password,
    required String typeUser,
  });


  Future<Either<NetworkExceptions,String>>logout();
}