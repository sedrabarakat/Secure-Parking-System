
import '../../../../core/data/models/base_model.dart';
import '../../../../core/domain/api/api_config.dart';
import '../../../../core/domain/network/dio_services/dio_helper.dart';
import '../../../../core/domain/network/services/api_service.dart';

abstract class AuthRemoteSource {

  Future<BaseModel> login({
  required String phoneNum,
  required String password,
  required sessionKey,
  required iv
  });

  Future<BaseModel> signUp({
    required String firstName,
    required String lastName,
    required String phoneNum,
    required String carNum,
    required String password,
    required String typeUser,
    required sessionKey,
    required iv
  });

  Future<BaseModel>logout();
}

class AuthRemoteImpl extends AuthRemoteSource {
  ApiServices apiServices;

  AuthRemoteImpl(this.apiServices);

  @override
  Future<BaseModel> login(
      {
        required String phoneNum,
        required String password,
        required sessionKey,
        required iv
      }) async {
    final response = await apiServices
        .post(ApiConfig.login, body: {
          "phone_num": phoneNum,
          "password": password,
          "session_key": sessionKey,
          "iv":iv
    });
    return BaseModel(data: response['data'], msg: response['message']);
  }

  @override
  Future<BaseModel> signUp({
    required String firstName,
    required String lastName,
    required String phoneNum,
    required String carNum,
    required String password,
    required String typeUser,
    required sessionKey,
    required iv
    }) async {
    final response = await apiServices.post(ApiConfig.signup, body:
    {
      "first_name": firstName,
      "last_name": lastName,
      "phone_num": phoneNum,
      "car_num": carNum,
      "password": password,
      "type_user":typeUser,
      "session_key":sessionKey,
      "iv":iv,
    }
    );
    return BaseModel(data: response['data'], msg: response['message']);
  }

  @override
  Future<BaseModel> logout() async{
    final response=await apiServices.post(ApiConfig.logout,);
    return BaseModel(msg: response['msg'],data: null);
  }
}

Map<String,String> userType={
  "visitor":"user",
  "employee":"employee",
};
