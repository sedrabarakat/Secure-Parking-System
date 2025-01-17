import 'package:information_security/core/data/models/base_model.dart';
import 'package:information_security/core/domain/api/api_config.dart';
import 'package:information_security/core/domain/network/services/api_service.dart';
import 'package:information_security/features/home/data/model/park_model.dart';

abstract class HomeRemoteDataSource{
  Future<List<ParkModel>>getAvailableParking();
  Future<BaseModel> parkReservation({
    required String encryptedParkNum,
    required String encryptedTime
  });

  Future<String> keysHandCheck({
    required String publicKey,
  });

  Future<BaseModel> paidReservation({
    required String key,
    required String iv,
    required String encryptedText
  });
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource{
  
  ApiServices apiServices;

  HomeRemoteDataSourceImpl(this.apiServices);

  @override
  Future<List<ParkModel>> getAvailableParking() async {
    final response = await apiServices.get(ApiConfig.getAvailableParking);
    List<ParkModel> parkList = ParkModel.getParkingList(response['Available']);
    return parkList;
  }

  @override
  Future<BaseModel> parkReservation({
    required String encryptedParkNum,
    required String encryptedTime
}) async {
    final response = await apiServices.post(ApiConfig.reservations,
    body: {
      "encryptedTexts":
      [
        encryptedParkNum,
        encryptedTime
      ]
    });
    return BaseModel(data: response['reservation'],msg: response['message']);
  }

  @override
  Future<String> keysHandCheck({required String publicKey})async{
    final response = await apiServices.post(ApiConfig.handCheck,
        body: {
          "public_key":publicKey
        });

    return response['public_key'];
  }

  @override
  Future<BaseModel> paidReservation({required String key, required String iv, required String encryptedText}) {
    // TODO: implement paidReservation
    throw UnimplementedError();
  }



}